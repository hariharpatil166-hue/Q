package com.lagradost.quicknovel.providers;

import android.util.Base64;
import android.util.Log;
import androidx.constraintlayout.solver.widgets.Optimizer;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import androidx.core.location.LocationRequestCompat;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.LoadResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.ReleaseStatus;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.UserReview;
import com.lagradost.quicknovel.common.R;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import javax.crypto.Cipher;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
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
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.Jsoup;
import org.jsoup.helper.HttpConnection;
import org.jsoup.nodes.Element;

/* JADX INFO: compiled from: WtrLabProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u001f\u0018\u00002\u00020\u0001:\u0011NOPQRSTUVWXYZ[\\]^B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\u00042\u0006\u0010$\u001a\u00020\u0004H\u0002J$\u0010%\u001a\b\u0012\u0004\u0012\u00020'0&2\u0006\u0010(\u001a\u00020\r2\u0006\u0010)\u001a\u00020\u0004H\u0082@¢\u0006\u0002\u0010*J\u000e\u0010+\u001a\u00020\u0004H\u0082@¢\u0006\u0002\u0010,J\u0018\u0010-\u001a\u0004\u0018\u00010\u00042\u0006\u0010.\u001a\u00020/H\u0082@¢\u0006\u0002\u00100J\u001c\u00101\u001a\b\u0012\u0004\u0012\u0002020&2\u0006\u00103\u001a\u00020\u0004H\u0086@¢\u0006\u0002\u00104J\u0018\u00105\u001a\u0004\u0018\u0001062\u0006\u00103\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u00104J\u0018\u00107\u001a\u0004\u0018\u00010\u00042\u0006\u00103\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u00104J4\u00108\u001a\u0002092\u0006\u0010:\u001a\u00020\r2\b\u0010;\u001a\u0004\u0018\u00010\u00042\b\u0010<\u001a\u0004\u0018\u00010\u00042\b\u0010=\u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u0010>J,\u0010?\u001a\b\u0012\u0004\u0012\u00020@0&2\u0006\u00103\u001a\u00020\u00042\u0006\u0010:\u001a\u00020\r2\u0006\u0010A\u001a\u00020\u0007H\u0096@¢\u0006\u0002\u0010BJ\u0014\u0010C\u001a\u0004\u0018\u00010\u00042\b\u00103\u001a\u0004\u0018\u00010\u0004H\u0002J\u001e\u0010D\u001a\u00020\u00042\u0006\u0010E\u001a\u00020\u00042\f\u0010F\u001a\b\u0012\u0004\u0012\u00020\u00040&H\u0002J\u001c\u0010G\u001a\b\u0012\u0004\u0012\u0002020&2\u0006\u0010H\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u00104J\"\u0010I\u001a\b\u0012\u0004\u0012\u00020\u00040&2\f\u0010J\u001a\b\u0012\u0004\u0012\u00020\u00040&H\u0082@¢\u0006\u0002\u0010KJ\u001c\u0010L\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010&*\u00020\u00042\u0006\u0010M\u001a\u00020\u0004H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0014\u0010\n\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0014\u0010\f\u001a\u00020\rX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0014\u0010\u0010\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R#\u0010\u0013\u001a\n \u0015*\u0004\u0018\u00010\u00140\u00148BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0018\u0010\u0019\u001a\u0004\b\u0016\u0010\u0017R\u0014\u0010\u001a\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0012R\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001dX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u0014\u0010\u001f\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b \u0010\t¨\u0006_"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "TAG", "", "cachedBuildId", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "novelIdRequired", "Ljava/util/concurrent/ConcurrentHashMap;", "sourceLang", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "decrypt", "", "encrypted", "encKey", "fetchAllChapters", "", "Lcom/lagradost/quicknovel/ChapterData;", "rawId", "slug", "(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getBuildId", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getEncryptionKey", "document", "Lorg/jsoup/nodes/Document;", "(Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "proxyImageUrl", "replaceGlossary", "text", "dictionary", "search", "query", "translateToEnglish", "data", "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "match", "regex", "WtrApiChapter", "WtrChapterResponse", "WtrContentBody", "WtrContentDataWrapper", "WtrContentResponse", "WtrFinderResponse", "WtrGlossaryData", "WtrPageProps", "WtrRecentItem", "WtrRecentResponse", "WtrRelatedInnerData", "WtrRelatedItem", "WtrRelatedResponse", "WtrReviewItem", "WtrReviewResponse", "WtrSerieData", "WtrSerieWrapper", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class WtrLabProvider extends MainAPI {
    private String cachedBuildId;
    private final String name = "WTR-LAB";
    private final String mainUrl = "https://wtr-lab.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_wtrlab;
    private final boolean usesCloudFlareKiller = true;
    private final boolean hasReviews = true;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.WtrLabProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final String sourceLang = "en/";
    private final String TAG = "WtrLabProvider";
    private final ConcurrentHashMap<String, String> novelIdRequired = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$fetchAllChapters$1, reason: invalid class name */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0, 0, 0, 0, 0, 0}, l = {Optimizer.OPTIMIZATION_STANDARD}, m = "fetchAllChapters", n = {"this", "slug", "allChapters", "rawId", "batchSize", "start"}, s = {"L$0", "L$1", "L$2", "I$0", "I$1", "I$2"})
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        int I$1;
        int I$2;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.fetchAllChapters(0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$getBuildId$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0}, l = {LocationRequestCompat.QUALITY_LOW_POWER}, m = "getBuildId", n = {"this"}, s = {"L$0"})
    static final class C02271 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02271(Continuation<? super C02271> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.getBuildId(this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$getEncryptionKey$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0}, l = {367}, m = "getEncryptionKey", n = {"this"}, s = {"L$0"})
    static final class C02281 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02281(Continuation<? super C02281> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.getEncryptionKey(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$getRelated$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0}, l = {HttpStatusCodesKt.HTTP_PARTIAL_CONTENT}, m = "getRelated", n = {"this"}, s = {"L$0"})
    static final class C02291 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02291(Continuation<? super C02291> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.getRelated(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0, 0, 1, 1, 1, 1}, l = {169, 180, 182}, m = "load", n = {"this", "url", "this", "url", "serieNode", "name"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3"})
    static final class C02301 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C02301(Continuation<? super C02301> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0, 0, 0, 0, 0, 0, 1, 1, 1, 2, 2, 2, 3, 3}, l = {296, 331, 333, 337}, m = "loadHtml", n = {"this", "fixedUrl", "data", "lastError", "rawId", "chapterNo", "this", "body", "dictionary", "this", "body", "dictionary", "this", "dictionary"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "I$1", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$0", "L$1"})
    static final class C02311 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C02311(Continuation<? super C02311> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0, 1, 1, 1, 2, 2}, l = {119, 136, 138}, m = "loadMainPage", n = {"this", "this", "orderBy", "page", "this", "link"}, s = {"L$0", "L$0", "L$1", "I$0", "L$0", "L$1"})
    static final class C02331 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02331(Continuation<? super C02331> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0}, l = {234}, m = "loadReviews", n = {"this"}, s = {"L$0"})
    static final class C02341 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02341(Continuation<? super C02341> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0, 0, 1}, l = {152, 154}, m = "search", n = {"this", "query", "this"}, s = {"L$0", "L$1", "L$0"})
    static final class C02361 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02361(Continuation<? super C02361> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.search(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$translateToEnglish$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider", f = "WtrLabProvider.kt", i = {0, 0}, l = {HttpStatusCodesKt.HTTP_GONE}, m = "translateToEnglish", n = {"this", "data"}, s = {"L$0", "L$1"})
    static final class C02371 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02371(Continuation<? super C02371> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WtrLabProvider.this.translateToEnglish(null, this);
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

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasReviews() {
        return this.hasReviews;
    }

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String proxyImageUrl(String url) throws UnsupportedEncodingException {
        String str = url;
        if (str == null || str.length() == 0) {
            return null;
        }
        String strRemovePrefix = StringsKt.removePrefix(url, (CharSequence) "https://img.wtr-lab.com/cdn/");
        if (Intrinsics.areEqual(strRemovePrefix, url)) {
            return url;
        }
        return getMainUrl() + "/api/v2/img?src=" + URLEncoder.encode(strRemovePrefix, "UTF-8");
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;", "", "data", "", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;", "(Ljava/util/List;)V", "getData", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrRecentResponse {
        private final List<WtrRecentItem> data;

        /* JADX WARN: Multi-variable type inference failed */
        public WtrRecentResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WtrRecentResponse copy$default(WtrRecentResponse wtrRecentResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wtrRecentResponse.data;
            }
            return wtrRecentResponse.copy(list);
        }

        public final List<WtrRecentItem> component1() {
            return this.data;
        }

        public final WtrRecentResponse copy(@JsonProperty("data") List<WtrRecentItem> data) {
            return new WtrRecentResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WtrRecentResponse) && Intrinsics.areEqual(this.data, ((WtrRecentResponse) other).data);
        }

        public int hashCode() {
            List<WtrRecentItem> list = this.data;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "WtrRecentResponse(data=" + this.data + ")";
        }

        public WtrRecentResponse(@JsonProperty("data") List<WtrRecentItem> list) {
            this.data = list;
        }

        public /* synthetic */ WtrRecentResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        public final List<WtrRecentItem> getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\b\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;", "", "serie", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;", "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)V", "getSerie", "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrRecentItem {
        private final WtrSerieWrapper serie;

        public static /* synthetic */ WtrRecentItem copy$default(WtrRecentItem wtrRecentItem, WtrSerieWrapper wtrSerieWrapper, int i, Object obj) {
            if ((i & 1) != 0) {
                wtrSerieWrapper = wtrRecentItem.serie;
            }
            return wtrRecentItem.copy(wtrSerieWrapper);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final WtrSerieWrapper getSerie() {
            return this.serie;
        }

        public final WtrRecentItem copy(@JsonProperty("serie") WtrSerieWrapper serie) {
            Intrinsics.checkNotNullParameter(serie, "serie");
            return new WtrRecentItem(serie);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WtrRecentItem) && Intrinsics.areEqual(this.serie, ((WtrRecentItem) other).serie);
        }

        public int hashCode() {
            return this.serie.hashCode();
        }

        public String toString() {
            return "WtrRecentItem(serie=" + this.serie + ")";
        }

        public WtrRecentItem(@JsonProperty("serie") WtrSerieWrapper serie) {
            Intrinsics.checkNotNullParameter(serie, "serie");
            this.serie = serie;
        }

        public final WtrSerieWrapper getSerie() {
            return this.serie;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001B'\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0002\u0010\bJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0007HÆ\u0003¢\u0006\u0002\u0010\fJ0\u0010\u0013\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÆ\u0001¢\u0006\u0002\u0010\u0014J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0007HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\n\n\u0002\u0010\r\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001a"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;", "", "data", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;", "slug", "", "rawId", "", "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/Integer;)V", "getData", "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;", "getRawId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getSlug", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrSerieWrapper {
        private final WtrSerieData data;
        private final Integer rawId;
        private final String slug;

        public static /* synthetic */ WtrSerieWrapper copy$default(WtrSerieWrapper wtrSerieWrapper, WtrSerieData wtrSerieData, String str, Integer num, int i, Object obj) {
            if ((i & 1) != 0) {
                wtrSerieData = wtrSerieWrapper.data;
            }
            if ((i & 2) != 0) {
                str = wtrSerieWrapper.slug;
            }
            if ((i & 4) != 0) {
                num = wtrSerieWrapper.rawId;
            }
            return wtrSerieWrapper.copy(wtrSerieData, str, num);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final WtrSerieData getData() {
            return this.data;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Integer getRawId() {
            return this.rawId;
        }

        public final WtrSerieWrapper copy(@JsonProperty("data") WtrSerieData data, @JsonProperty("slug") String slug, @JsonProperty("raw_id") Integer rawId) {
            Intrinsics.checkNotNullParameter(data, "data");
            return new WtrSerieWrapper(data, slug, rawId);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrSerieWrapper)) {
                return false;
            }
            WtrSerieWrapper wtrSerieWrapper = (WtrSerieWrapper) other;
            return Intrinsics.areEqual(this.data, wtrSerieWrapper.data) && Intrinsics.areEqual(this.slug, wtrSerieWrapper.slug) && Intrinsics.areEqual(this.rawId, wtrSerieWrapper.rawId);
        }

        public int hashCode() {
            int iHashCode = this.data.hashCode() * 31;
            String str = this.slug;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            Integer num = this.rawId;
            return iHashCode2 + (num != null ? num.hashCode() : 0);
        }

        public String toString() {
            return "WtrSerieWrapper(data=" + this.data + ", slug=" + this.slug + ", rawId=" + this.rawId + ")";
        }

        public WtrSerieWrapper(@JsonProperty("data") WtrSerieData data, @JsonProperty("slug") String str, @JsonProperty("raw_id") Integer num) {
            Intrinsics.checkNotNullParameter(data, "data");
            this.data = data;
            this.slug = str;
            this.rawId = num;
        }

        public final WtrSerieData getData() {
            return this.data;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final Integer getRawId() {
            return this.rawId;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B5\u0012\n\b\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0007J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J9\u0010\u0011\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\t¨\u0006\u0018"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;", "", "title", "", "image", "description", "author", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getAuthor", "()Ljava/lang/String;", "getDescription", "getImage", "getTitle", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrSerieData {
        private final String author;
        private final String description;
        private final String image;
        private final String title;

        public static /* synthetic */ WtrSerieData copy$default(WtrSerieData wtrSerieData, String str, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wtrSerieData.title;
            }
            if ((i & 2) != 0) {
                str2 = wtrSerieData.image;
            }
            if ((i & 4) != 0) {
                str3 = wtrSerieData.description;
            }
            if ((i & 8) != 0) {
                str4 = wtrSerieData.author;
            }
            return wtrSerieData.copy(str, str2, str3, str4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getImage() {
            return this.image;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getAuthor() {
            return this.author;
        }

        public final WtrSerieData copy(@JsonProperty("title") String title, @JsonProperty("image") String image, @JsonProperty("description") String description, @JsonProperty("author") String author) {
            return new WtrSerieData(title, image, description, author);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrSerieData)) {
                return false;
            }
            WtrSerieData wtrSerieData = (WtrSerieData) other;
            return Intrinsics.areEqual(this.title, wtrSerieData.title) && Intrinsics.areEqual(this.image, wtrSerieData.image) && Intrinsics.areEqual(this.description, wtrSerieData.description) && Intrinsics.areEqual(this.author, wtrSerieData.author);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.image;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.description;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.author;
            return iHashCode3 + (str4 != null ? str4.hashCode() : 0);
        }

        public String toString() {
            return "WtrSerieData(title=" + this.title + ", image=" + this.image + ", description=" + this.description + ", author=" + this.author + ")";
        }

        public WtrSerieData(@JsonProperty("title") String str, @JsonProperty("image") String str2, @JsonProperty("description") String str3, @JsonProperty("author") String str4) {
            this.title = str;
            this.image = str2;
            this.description = str3;
            this.author = str4;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getImage() {
            return this.image;
        }

        public final String getDescription() {
            return this.description;
        }

        public final String getAuthor() {
            return this.author;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\b\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;", "", "pageProps", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;", "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;)V", "getPageProps", "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrFinderResponse {
        private final WtrPageProps pageProps;

        public static /* synthetic */ WtrFinderResponse copy$default(WtrFinderResponse wtrFinderResponse, WtrPageProps wtrPageProps, int i, Object obj) {
            if ((i & 1) != 0) {
                wtrPageProps = wtrFinderResponse.pageProps;
            }
            return wtrFinderResponse.copy(wtrPageProps);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final WtrPageProps getPageProps() {
            return this.pageProps;
        }

        public final WtrFinderResponse copy(@JsonProperty("pageProps") WtrPageProps pageProps) {
            Intrinsics.checkNotNullParameter(pageProps, "pageProps");
            return new WtrFinderResponse(pageProps);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WtrFinderResponse) && Intrinsics.areEqual(this.pageProps, ((WtrFinderResponse) other).pageProps);
        }

        public int hashCode() {
            return this.pageProps.hashCode();
        }

        public String toString() {
            return "WtrFinderResponse(pageProps=" + this.pageProps + ")";
        }

        public WtrFinderResponse(@JsonProperty("pageProps") WtrPageProps pageProps) {
            Intrinsics.checkNotNullParameter(pageProps, "pageProps");
            this.pageProps = pageProps;
        }

        public final WtrPageProps getPageProps() {
            return this.pageProps;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\b\u0001\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0002\u0010\u0005J\u000f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\b\u0003\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;", "", "series", "", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;", "(Ljava/util/List;)V", "getSeries", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrPageProps {
        private final List<WtrSerieWrapper> series;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WtrPageProps copy$default(WtrPageProps wtrPageProps, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wtrPageProps.series;
            }
            return wtrPageProps.copy(list);
        }

        public final List<WtrSerieWrapper> component1() {
            return this.series;
        }

        public final WtrPageProps copy(@JsonProperty("series") List<WtrSerieWrapper> series) {
            Intrinsics.checkNotNullParameter(series, "series");
            return new WtrPageProps(series);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WtrPageProps) && Intrinsics.areEqual(this.series, ((WtrPageProps) other).series);
        }

        public int hashCode() {
            return this.series.hashCode();
        }

        public String toString() {
            return "WtrPageProps(series=" + this.series + ")";
        }

        public WtrPageProps(@JsonProperty("series") List<WtrSerieWrapper> series) {
            Intrinsics.checkNotNullParameter(series, "series");
            this.series = series;
        }

        public final List<WtrSerieWrapper> getSeries() {
            return this.series;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0001\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;", "", "chapters", "", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;", "(Ljava/util/List;)V", "getChapters", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrChapterResponse {
        private final List<WtrApiChapter> chapters;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WtrChapterResponse copy$default(WtrChapterResponse wtrChapterResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wtrChapterResponse.chapters;
            }
            return wtrChapterResponse.copy(list);
        }

        public final List<WtrApiChapter> component1() {
            return this.chapters;
        }

        public final WtrChapterResponse copy(@JsonProperty("chapters") List<WtrApiChapter> chapters) {
            return new WtrChapterResponse(chapters);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WtrChapterResponse) && Intrinsics.areEqual(this.chapters, ((WtrChapterResponse) other).chapters);
        }

        public int hashCode() {
            List<WtrApiChapter> list = this.chapters;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "WtrChapterResponse(chapters=" + this.chapters + ")";
        }

        public WtrChapterResponse(@JsonProperty("chapters") List<WtrApiChapter> list) {
            this.chapters = list;
        }

        public final List<WtrApiChapter> getChapters() {
            return this.chapters;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001B1\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0005\u0012\n\b\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\bJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\fJ:\u0010\u0015\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00052\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\u0016J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u0005HÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\r\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000f¨\u0006\u001c"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;", "", "title", "", "order", "", "updated_at", "rawId", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;)V", "getOrder", "()I", "getRawId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getTitle", "()Ljava/lang/String;", "getUpdated_at", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrApiChapter {
        private final int order;
        private final Integer rawId;
        private final String title;
        private final String updated_at;

        public static /* synthetic */ WtrApiChapter copy$default(WtrApiChapter wtrApiChapter, String str, int i, String str2, Integer num, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = wtrApiChapter.title;
            }
            if ((i2 & 2) != 0) {
                i = wtrApiChapter.order;
            }
            if ((i2 & 4) != 0) {
                str2 = wtrApiChapter.updated_at;
            }
            if ((i2 & 8) != 0) {
                num = wtrApiChapter.rawId;
            }
            return wtrApiChapter.copy(str, i, str2, num);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getOrder() {
            return this.order;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getUpdated_at() {
            return this.updated_at;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Integer getRawId() {
            return this.rawId;
        }

        public final WtrApiChapter copy(@JsonProperty("title") String title, @JsonProperty("order") int order, @JsonProperty("updated_at") String updated_at, @JsonProperty("raw_id") Integer rawId) {
            Intrinsics.checkNotNullParameter(title, "title");
            return new WtrApiChapter(title, order, updated_at, rawId);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrApiChapter)) {
                return false;
            }
            WtrApiChapter wtrApiChapter = (WtrApiChapter) other;
            return Intrinsics.areEqual(this.title, wtrApiChapter.title) && this.order == wtrApiChapter.order && Intrinsics.areEqual(this.updated_at, wtrApiChapter.updated_at) && Intrinsics.areEqual(this.rawId, wtrApiChapter.rawId);
        }

        public int hashCode() {
            int iHashCode = ((this.title.hashCode() * 31) + Integer.hashCode(this.order)) * 31;
            String str = this.updated_at;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            Integer num = this.rawId;
            return iHashCode2 + (num != null ? num.hashCode() : 0);
        }

        public String toString() {
            return "WtrApiChapter(title=" + this.title + ", order=" + this.order + ", updated_at=" + this.updated_at + ", rawId=" + this.rawId + ")";
        }

        public WtrApiChapter(@JsonProperty("title") String title, @JsonProperty("order") int i, @JsonProperty("updated_at") String str, @JsonProperty("raw_id") Integer num) {
            Intrinsics.checkNotNullParameter(title, "title");
            this.title = title;
            this.order = i;
            this.updated_at = str;
            this.rawId = num;
        }

        public final String getTitle() {
            return this.title;
        }

        public final int getOrder() {
            return this.order;
        }

        public final String getUpdated_at() {
            return this.updated_at;
        }

        public final Integer getRawId() {
            return this.rawId;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B'\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0002\u0010\bJ\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0007HÆ\u0003J+\u0010\u0012\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00032\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0005HÖ\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000e¨\u0006\u0018"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;", "", "success", "", "message", "", "data", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;", "(ZLjava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;)V", "getData", "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;", "getMessage", "()Ljava/lang/String;", "getSuccess", "()Z", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrContentResponse {
        private final WtrContentDataWrapper data;
        private final String message;
        private final boolean success;

        public static /* synthetic */ WtrContentResponse copy$default(WtrContentResponse wtrContentResponse, boolean z, String str, WtrContentDataWrapper wtrContentDataWrapper, int i, Object obj) {
            if ((i & 1) != 0) {
                z = wtrContentResponse.success;
            }
            if ((i & 2) != 0) {
                str = wtrContentResponse.message;
            }
            if ((i & 4) != 0) {
                wtrContentDataWrapper = wtrContentResponse.data;
            }
            return wtrContentResponse.copy(z, str, wtrContentDataWrapper);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final boolean getSuccess() {
            return this.success;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getMessage() {
            return this.message;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final WtrContentDataWrapper getData() {
            return this.data;
        }

        public final WtrContentResponse copy(@JsonProperty("success") boolean success, @JsonProperty("message") String message, @JsonProperty("data") WtrContentDataWrapper data) {
            return new WtrContentResponse(success, message, data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrContentResponse)) {
                return false;
            }
            WtrContentResponse wtrContentResponse = (WtrContentResponse) other;
            return this.success == wtrContentResponse.success && Intrinsics.areEqual(this.message, wtrContentResponse.message) && Intrinsics.areEqual(this.data, wtrContentResponse.data);
        }

        public int hashCode() {
            int iHashCode = Boolean.hashCode(this.success) * 31;
            String str = this.message;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            WtrContentDataWrapper wtrContentDataWrapper = this.data;
            return iHashCode2 + (wtrContentDataWrapper != null ? wtrContentDataWrapper.hashCode() : 0);
        }

        public String toString() {
            return "WtrContentResponse(success=" + this.success + ", message=" + this.message + ", data=" + this.data + ")";
        }

        public WtrContentResponse(@JsonProperty("success") boolean z, @JsonProperty("message") String str, @JsonProperty("data") WtrContentDataWrapper wtrContentDataWrapper) {
            this.success = z;
            this.message = str;
            this.data = wtrContentDataWrapper;
        }

        public final boolean getSuccess() {
            return this.success;
        }

        public final String getMessage() {
            return this.message;
        }

        public final WtrContentDataWrapper getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\b\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;", "", "data", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;", "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;)V", "getData", "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrContentDataWrapper {
        private final WtrContentBody data;

        public static /* synthetic */ WtrContentDataWrapper copy$default(WtrContentDataWrapper wtrContentDataWrapper, WtrContentBody wtrContentBody, int i, Object obj) {
            if ((i & 1) != 0) {
                wtrContentBody = wtrContentDataWrapper.data;
            }
            return wtrContentDataWrapper.copy(wtrContentBody);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final WtrContentBody getData() {
            return this.data;
        }

        public final WtrContentDataWrapper copy(@JsonProperty("data") WtrContentBody data) {
            Intrinsics.checkNotNullParameter(data, "data");
            return new WtrContentDataWrapper(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WtrContentDataWrapper) && Intrinsics.areEqual(this.data, ((WtrContentDataWrapper) other).data);
        }

        public int hashCode() {
            return this.data.hashCode();
        }

        public String toString() {
            return "WtrContentDataWrapper(data=" + this.data + ")";
        }

        public WtrContentDataWrapper(@JsonProperty("data") WtrContentBody data) {
            Intrinsics.checkNotNullParameter(data, "data");
            this.data = data;
        }

        public final WtrContentBody getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u001b\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0001\u0012\n\b\u0001\u0010\u0003\u001a\u0004\u0018\u00010\u0004¢\u0006\u0002\u0010\u0005J\t\u0010\n\u001a\u00020\u0001HÆ\u0003J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0004HÆ\u0003J\u001f\u0010\f\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00012\n\b\u0003\u0010\u0003\u001a\u0004\u0018\u00010\u0004HÆ\u0001J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0001¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0013\u0010\u0003\u001a\u0004\u0018\u00010\u0004¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\t¨\u0006\u0014"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;", "", "body", "glossaryData", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;", "(Ljava/lang/Object;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;)V", "getBody", "()Ljava/lang/Object;", "getGlossaryData", "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrContentBody {
        private final Object body;
        private final WtrGlossaryData glossaryData;

        public static /* synthetic */ WtrContentBody copy$default(WtrContentBody wtrContentBody, Object obj, WtrGlossaryData wtrGlossaryData, int i, Object obj2) {
            if ((i & 1) != 0) {
                obj = wtrContentBody.body;
            }
            if ((i & 2) != 0) {
                wtrGlossaryData = wtrContentBody.glossaryData;
            }
            return wtrContentBody.copy(obj, wtrGlossaryData);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Object getBody() {
            return this.body;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final WtrGlossaryData getGlossaryData() {
            return this.glossaryData;
        }

        public final WtrContentBody copy(@JsonProperty("body") Object body, @JsonProperty("glossary_data") WtrGlossaryData glossaryData) {
            Intrinsics.checkNotNullParameter(body, "body");
            return new WtrContentBody(body, glossaryData);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrContentBody)) {
                return false;
            }
            WtrContentBody wtrContentBody = (WtrContentBody) other;
            return Intrinsics.areEqual(this.body, wtrContentBody.body) && Intrinsics.areEqual(this.glossaryData, wtrContentBody.glossaryData);
        }

        public int hashCode() {
            int iHashCode = this.body.hashCode() * 31;
            WtrGlossaryData wtrGlossaryData = this.glossaryData;
            return iHashCode + (wtrGlossaryData == null ? 0 : wtrGlossaryData.hashCode());
        }

        public String toString() {
            return "WtrContentBody(body=" + this.body + ", glossaryData=" + this.glossaryData + ")";
        }

        public WtrContentBody(@JsonProperty("body") Object body, @JsonProperty("glossary_data") WtrGlossaryData wtrGlossaryData) {
            Intrinsics.checkNotNullParameter(body, "body");
            this.body = body;
            this.glossaryData = wtrGlossaryData;
        }

        public final Object getBody() {
            return this.body;
        }

        public final WtrGlossaryData getGlossaryData() {
            return this.glossaryData;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0016\b\u0001\u0010\u0002\u001a\u0010\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0017\u0010\b\u001a\u0010\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003HÆ\u0003J!\u0010\t\u001a\u00020\u00002\u0016\b\u0003\u0010\u0002\u001a\u0010\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0004HÖ\u0001R\u001f\u0010\u0002\u001a\u0010\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;", "", "terms", "", "", "(Ljava/util/List;)V", "getTerms", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WtrGlossaryData {
        private final List<List<String>> terms;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WtrGlossaryData copy$default(WtrGlossaryData wtrGlossaryData, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wtrGlossaryData.terms;
            }
            return wtrGlossaryData.copy(list);
        }

        public final List<List<String>> component1() {
            return this.terms;
        }

        public final WtrGlossaryData copy(@JsonProperty("terms") List<? extends List<String>> terms) {
            return new WtrGlossaryData(terms);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WtrGlossaryData) && Intrinsics.areEqual(this.terms, ((WtrGlossaryData) other).terms);
        }

        public int hashCode() {
            List<List<String>> list = this.terms;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "WtrGlossaryData(terms=" + this.terms + ")";
        }

        /* JADX WARN: Multi-variable type inference failed */
        public WtrGlossaryData(@JsonProperty("terms") List<? extends List<String>> list) {
            this.terms = list;
        }

        public final List<List<String>> getTerms() {
            return this.terms;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object getBuildId(Continuation<? super String> continuation) throws Throwable {
        C02271 c02271;
        WtrLabProvider wtrLabProvider;
        if (continuation instanceof C02271) {
            c02271 = (C02271) continuation;
            if ((c02271.label & Integer.MIN_VALUE) != 0) {
                c02271.label -= Integer.MIN_VALUE;
            } else {
                c02271 = new C02271(continuation);
            }
        } else {
            c02271 = new C02271(continuation);
        }
        Object obj = c02271.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02271.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str = this.cachedBuildId;
            if (str != null) {
                return str;
            }
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = getMainUrl() + "/en/novel-finder";
            c02271.L$0 = this;
            c02271.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c02271, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            wtrLabProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            wtrLabProvider = (WtrLabProvider) c02271.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Element elementSelectFirst = Jsoup.parse(((NiceResponse) obj).getText()).selectFirst("#__NEXT_DATA__");
        String strHtml = elementSelectFirst != null ? elementSelectFirst.html() : null;
        if (strHtml == null) {
            return "";
        }
        String strAsText = wtrLabProvider.getMapper().readTree(strHtml).get("buildId").asText();
        wtrLabProvider.cachedBuildId = strAsText;
        Intrinsics.checkNotNull(strAsText);
        return strAsText;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0102  */
    /* JADX WARN: Code duplicated, block: B:29:0x011b  */
    /* JADX WARN: Code duplicated, block: B:36:0x0187  */
    /* JADX WARN: Code duplicated, block: B:45:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:48:0x022c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:49:0x022d  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C02331 c02331;
        Object buildId;
        WtrLabProvider wtrLabProvider;
        String str4;
        int i2;
        Object obj;
        final WtrLabProvider wtrLabProvider2;
        List<WtrRecentItem> data;
        ArrayList arrayListEmptyList;
        ArrayList arrayList;
        String title;
        String str5;
        WtrLabProvider wtrLabProvider3;
        Object obj2;
        final WtrLabProvider wtrLabProvider4;
        if (continuation instanceof C02331) {
            c02331 = (C02331) continuation;
            if ((c02331.label & Integer.MIN_VALUE) != 0) {
                c02331.label -= Integer.MIN_VALUE;
            } else {
                c02331 = new C02331(continuation);
            }
        } else {
            c02331 = new C02331(continuation);
        }
        Object obj3 = c02331.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c02331.label;
        String str6 = "/";
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj3);
            if (Intrinsics.areEqual(str2, "latest")) {
                Requests app = MainActivity.INSTANCE.getApp();
                String str7 = getMainUrl() + "/api/home/recent";
                Map mapMapOf = MapsKt.mapOf(TuplesKt.to(HttpConnection.CONTENT_TYPE, "application/json"));
                Map mapMapOf2 = MapsKt.mapOf(TuplesKt.to("page", Boxing.boxInt(i)));
                c02331.L$0 = this;
                c02331.label = 1;
                Object objPost$default = Requests.post$default(app, str7, mapMapOf, null, null, null, null, null, mapMapOf2, null, false, 0, null, 0L, null, false, null, c02331, 65404, null);
                if (objPost$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = objPost$default;
                wtrLabProvider2 = this;
                data = ((WtrRecentResponse) wtrLabProvider2.getMapper().readValue(((NiceResponse) obj).getText(), WtrRecentResponse.class)).getData();
                if (data != null) {
                    arrayListEmptyList = CollectionsKt.emptyList();
                } else {
                    List<WtrRecentItem> list = data;
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
                    for (final WtrRecentItem wtrRecentItem : list) {
                        WtrLabProvider wtrLabProvider5 = wtrLabProvider2;
                        title = wtrRecentItem.getSerie().getData().getTitle();
                        if (title != null) {
                        }
                        arrayList.add(MainAPIKt.newSearchResponse$default(wtrLabProvider5, title, wtrLabProvider2.sourceLang + "serie-" + wtrRecentItem.getSerie().getRawId() + "/" + wtrRecentItem.getSerie().getSlug(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WtrLabProvider$loadMainPage$novels$1$1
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
                                newSearchResponse.setPosterUrl(this.this$0.proxyImageUrl(wtrRecentItem.getSerie().getData().getImage()));
                            }
                        }, 4, null));
                    }
                    arrayListEmptyList = arrayList;
                }
                return new HeadMainPageResponse(wtrLabProvider2.getMainUrl() + "/api/home/recent", arrayListEmptyList);
            }
            c02331.L$0 = this;
            c02331.L$1 = str2;
            c02331.I$0 = i;
            c02331.label = 2;
            buildId = getBuildId(c02331);
            if (buildId == coroutine_suspended) {
                return coroutine_suspended;
            }
            wtrLabProvider = this;
            str4 = str2;
            i2 = i;
            String str8 = (String) buildId;
            String mainUrl = wtrLabProvider.getMainUrl();
            if (str4 == null) {
                str4 = "update";
            }
            str5 = mainUrl + "/_next/data/" + str8 + "/en/novel-finder.json?orderBy=" + str4 + "&page=" + i2;
            Requests app2 = MainActivity.INSTANCE.getApp();
            c02331.L$0 = wtrLabProvider;
            c02331.L$1 = str5;
            c02331.label = 3;
            wtrLabProvider3 = wtrLabProvider;
            obj2 = Requests.get$default(app2, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c02331, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            wtrLabProvider4 = wtrLabProvider3;
        } else {
            if (i3 == 1) {
                wtrLabProvider2 = (WtrLabProvider) c02331.L$0;
                ResultKt.throwOnFailure(obj3);
                obj = obj3;
                data = ((WtrRecentResponse) wtrLabProvider2.getMapper().readValue(((NiceResponse) obj).getText(), WtrRecentResponse.class)).getData();
                if (data != null) {
                    arrayListEmptyList = CollectionsKt.emptyList();
                } else {
                    List<WtrRecentItem> list2 = data;
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                    while (r3.hasNext()) {
                        WtrLabProvider wtrLabProvider6 = wtrLabProvider2;
                        title = wtrRecentItem.getSerie().getData().getTitle();
                        if (title != null && (title = wtrRecentItem.getSerie().getSlug()) == null) {
                            title = "";
                        }
                        arrayList.add(MainAPIKt.newSearchResponse$default(wtrLabProvider6, title, wtrLabProvider2.sourceLang + "serie-" + wtrRecentItem.getSerie().getRawId() + "/" + wtrRecentItem.getSerie().getSlug(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WtrLabProvider$loadMainPage$novels$1$1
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
                                newSearchResponse.setPosterUrl(this.this$0.proxyImageUrl(wtrRecentItem.getSerie().getData().getImage()));
                            }
                        }, 4, null));
                    }
                    arrayListEmptyList = arrayList;
                }
                return new HeadMainPageResponse(wtrLabProvider2.getMainUrl() + "/api/home/recent", arrayListEmptyList);
            }
            if (i3 == 2) {
                i2 = c02331.I$0;
                str4 = (String) c02331.L$1;
                WtrLabProvider wtrLabProvider7 = (WtrLabProvider) c02331.L$0;
                ResultKt.throwOnFailure(obj3);
                wtrLabProvider = wtrLabProvider7;
                buildId = obj3;
                String str9 = (String) buildId;
                String mainUrl2 = wtrLabProvider.getMainUrl();
                if (str4 == null) {
                    str4 = "update";
                }
                str5 = mainUrl2 + "/_next/data/" + str9 + "/en/novel-finder.json?orderBy=" + str4 + "&page=" + i2;
                Requests app3 = MainActivity.INSTANCE.getApp();
                c02331.L$0 = wtrLabProvider;
                c02331.L$1 = str5;
                c02331.label = 3;
                wtrLabProvider3 = wtrLabProvider;
                obj2 = Requests.get$default(app3, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c02331, 4094, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                wtrLabProvider4 = wtrLabProvider3;
            } else {
                if (i3 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str5 = (String) c02331.L$1;
                WtrLabProvider wtrLabProvider8 = (WtrLabProvider) c02331.L$0;
                ResultKt.throwOnFailure(obj3);
                wtrLabProvider4 = wtrLabProvider8;
                obj2 = obj3;
                str6 = "/";
            }
        }
        List<WtrSerieWrapper> series = ((WtrFinderResponse) wtrLabProvider4.getMapper().readValue(((NiceResponse) obj2).getText(), WtrFinderResponse.class)).getPageProps().getSeries();
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(series, 10));
        for (final WtrSerieWrapper wtrSerieWrapper : series) {
            WtrLabProvider wtrLabProvider9 = wtrLabProvider4;
            String title2 = wtrSerieWrapper.getData().getTitle();
            if (title2 == null) {
                title2 = "";
            }
            arrayList2.add(MainAPIKt.newSearchResponse$default(wtrLabProvider9, title2, wtrLabProvider4.sourceLang + "serie-" + wtrSerieWrapper.getRawId() + str6 + wtrSerieWrapper.getSlug(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WtrLabProvider$loadMainPage$novels$2$1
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
                    newSearchResponse.setPosterUrl(this.this$0.proxyImageUrl(wtrSerieWrapper.getData().getImage()));
                }
            }, 4, null));
        }
        return new HeadMainPageResponse(str5, arrayList2);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:29:0x0100  */
    /* JADX WARN: Code duplicated, block: B:35:0x0102 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C02361 c02361;
        String str2;
        Object buildId;
        WtrLabProvider wtrLabProvider;
        final WtrLabProvider wtrLabProvider2;
        ArrayList arrayList;
        String title;
        if (continuation instanceof C02361) {
            c02361 = (C02361) continuation;
            if ((c02361.label & Integer.MIN_VALUE) != 0) {
                c02361.label -= Integer.MIN_VALUE;
            } else {
                c02361 = new C02361(continuation);
            }
        } else {
            c02361 = new C02361(continuation);
        }
        Object obj = c02361.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02361.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            c02361.L$0 = this;
            str2 = str;
            c02361.L$1 = str2;
            c02361.label = 1;
            buildId = getBuildId(c02361);
            if (buildId == coroutine_suspended) {
                return coroutine_suspended;
            }
            wtrLabProvider = this;
        } else {
            if (i == 1) {
                String str3 = (String) c02361.L$1;
                WtrLabProvider wtrLabProvider3 = (WtrLabProvider) c02361.L$0;
                ResultKt.throwOnFailure(obj);
                wtrLabProvider = wtrLabProvider3;
                buildId = obj;
                str2 = str3;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                wtrLabProvider2 = (WtrLabProvider) c02361.L$0;
                ResultKt.throwOnFailure(obj);
            }
            List<WtrSerieWrapper> series = ((WtrFinderResponse) wtrLabProvider2.getMapper().readValue(((NiceResponse) obj).getText(), WtrFinderResponse.class)).getPageProps().getSeries();
            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(series, 10));
            for (final WtrSerieWrapper wtrSerieWrapper : series) {
                WtrLabProvider wtrLabProvider4 = wtrLabProvider2;
                title = wtrSerieWrapper.getData().getTitle();
                if (title == null) {
                    title = "";
                }
                arrayList.add(MainAPIKt.newSearchResponse$default(wtrLabProvider4, title, wtrLabProvider2.sourceLang + "serie-" + wtrSerieWrapper.getRawId() + "/" + wtrSerieWrapper.getSlug(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WtrLabProvider$search$2$1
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
                        newSearchResponse.setPosterUrl(this.this$0.proxyImageUrl(wtrSerieWrapper.getData().getImage()));
                    }
                }, 4, null));
            }
            return arrayList;
        }
        String str4 = wtrLabProvider.getMainUrl() + "/_next/data/" + ((String) buildId) + "/en/novel-finder.json?text=" + str2;
        Requests app = MainActivity.INSTANCE.getApp();
        c02361.L$0 = wtrLabProvider;
        c02361.L$1 = null;
        c02361.label = 2;
        WtrLabProvider wtrLabProvider5 = wtrLabProvider;
        obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c02361, 4094, null);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        wtrLabProvider2 = wtrLabProvider5;
        List<WtrSerieWrapper> series2 = ((WtrFinderResponse) wtrLabProvider2.getMapper().readValue(((NiceResponse) obj).getText(), WtrFinderResponse.class)).getPageProps().getSeries();
        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(series2, 10));
        while (r1.hasNext()) {
            WtrLabProvider wtrLabProvider6 = wtrLabProvider2;
            title = wtrSerieWrapper.getData().getTitle();
            if (title == null) {
                title = "";
            }
            arrayList.add(MainAPIKt.newSearchResponse$default(wtrLabProvider6, title, wtrLabProvider2.sourceLang + "serie-" + wtrSerieWrapper.getRawId() + "/" + wtrSerieWrapper.getSlug(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WtrLabProvider$search$2$1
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
                    newSearchResponse.setPosterUrl(this.this$0.proxyImageUrl(wtrSerieWrapper.getData().getImage()));
                }
            }, 4, null));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:69:0x017f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C02301 c02301;
        Object obj;
        WtrLabProvider wtrLabProvider;
        Continuation continuation2;
        Object objFetchAllChapters;
        String str2;
        String str3;
        JsonNode jsonNode;
        JsonNode jsonNode2;
        JsonNode jsonNode3;
        JsonNode jsonNode4;
        String str4 = str;
        if (continuation instanceof C02301) {
            c02301 = (C02301) continuation;
            if ((c02301.label & Integer.MIN_VALUE) != 0) {
                c02301.label -= Integer.MIN_VALUE;
            } else {
                c02301 = new C02301(continuation);
            }
        } else {
            c02301 = new C02301(continuation);
        }
        Object objNewStreamResponse$default = c02301.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02301.label;
        if (i != 0) {
            if (i == 1) {
                str4 = (String) c02301.L$1;
                WtrLabProvider wtrLabProvider2 = (WtrLabProvider) c02301.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                wtrLabProvider = wtrLabProvider2;
                obj = coroutine_suspended;
            } else if (i == 2) {
                str3 = (String) c02301.L$3;
                jsonNode = (JsonNode) c02301.L$2;
                str2 = (String) c02301.L$1;
                wtrLabProvider = (WtrLabProvider) c02301.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj = coroutine_suspended;
                objFetchAllChapters = objNewStreamResponse$default;
                continuation2 = null;
                AnonymousClass2 anonymousClass2 = wtrLabProvider.new AnonymousClass2(jsonNode, str2, continuation2);
                c02301.L$0 = continuation2;
                c02301.L$1 = continuation2;
                c02301.L$2 = continuation2;
                c02301.L$3 = continuation2;
                c02301.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(wtrLabProvider, str3, str2, (List) objFetchAllChapters, false, anonymousClass2, c02301, 8, null);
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
        String strFixUrl = StringsKt.startsWith$default(str4, "http", false, 2, (Object) null) ? str4 : MainAPIKt.fixUrl(this, str4);
        Requests app = MainActivity.INSTANCE.getApp();
        c02301.L$0 = this;
        c02301.L$1 = str4;
        c02301.label = 1;
        objNewStreamResponse$default = Requests.get$default(app, strFixUrl, null, null, null, null, false, 0, null, 0L, null, false, null, c02301, 4094, null);
        obj = coroutine_suspended;
        if (objNewStreamResponse$default == obj) {
            return obj;
        }
        wtrLabProvider = this;
        Element elementSelectFirst = Jsoup.parse(((NiceResponse) objNewStreamResponse$default).getText()).selectFirst("#__NEXT_DATA__");
        String strHtml = elementSelectFirst != null ? elementSelectFirst.html() : null;
        if (strHtml == null) {
            return null;
        }
        continuation2 = null;
        JsonNode jsonNode5 = wtrLabProvider.getMapper().readTree(strHtml).get("props");
        JsonNode jsonNode6 = (jsonNode5 == null || (jsonNode3 = jsonNode5.get("pageProps")) == null || (jsonNode4 = jsonNode3.get("serie")) == null) ? null : jsonNode4.get("serie_data");
        if (jsonNode6 == null) {
            return null;
        }
        JsonNode jsonNode7 = jsonNode6.get("data");
        String strAsText = (jsonNode7 == null || (jsonNode2 = jsonNode7.get("title")) == null) ? null : jsonNode2.asText();
        if (strAsText == null) {
            strAsText = "";
        }
        JsonNode jsonNode8 = jsonNode6.get("raw_id");
        int iAsInt = jsonNode8 != null ? jsonNode8.asInt() : 0;
        JsonNode jsonNode9 = jsonNode6.get("slug");
        String strAsText2 = jsonNode9 != null ? jsonNode9.asText() : null;
        String str5 = strAsText2 != null ? strAsText2 : "";
        wtrLabProvider.novelIdRequired.put(str4, String.valueOf(iAsInt));
        c02301.L$0 = wtrLabProvider;
        c02301.L$1 = str4;
        c02301.L$2 = jsonNode6;
        c02301.L$3 = strAsText;
        c02301.label = 2;
        objFetchAllChapters = wtrLabProvider.fetchAllChapters(iAsInt, str5, c02301);
        if (objFetchAllChapters == obj) {
            return obj;
        }
        str2 = str4;
        str3 = strAsText;
        jsonNode = jsonNode6;
        AnonymousClass2 anonymousClass3 = wtrLabProvider.new AnonymousClass2(jsonNode, str2, continuation2);
        c02301.L$0 = continuation2;
        c02301.L$1 = continuation2;
        c02301.L$2 = continuation2;
        c02301.L$3 = continuation2;
        c02301.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(wtrLabProvider, str3, str2, (List) objFetchAllChapters, false, anonymousClass3, c02301, 8, null);
        if (objNewStreamResponse$default == obj) {
            return obj;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WtrLabProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WtrLabProvider$load$2", f = "WtrLabProvider.kt", i = {}, l = {197}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ JsonNode $serieNode;
        final /* synthetic */ String $url;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(JsonNode jsonNode, String str, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$serieNode = jsonNode;
            this.$url = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = WtrLabProvider.this.new AnonymousClass2(this.$serieNode, this.$url, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            ReleaseStatus releaseStatus;
            StreamResponse streamResponse;
            JsonNode jsonNode;
            JsonNode jsonNode2;
            JsonNode jsonNode3;
            JsonNode jsonNode4;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                StreamResponse streamResponse2 = (StreamResponse) this.L$0;
                WtrLabProvider wtrLabProvider = WtrLabProvider.this;
                JsonNode jsonNode5 = this.$serieNode.get("data");
                streamResponse2.setPosterUrl(wtrLabProvider.proxyImageUrl((jsonNode5 == null || (jsonNode4 = jsonNode5.get("image")) == null) ? null : jsonNode4.asText()));
                JsonNode jsonNode6 = this.$serieNode.get("data");
                streamResponse2.setSynopsis((jsonNode6 == null || (jsonNode3 = jsonNode6.get("description")) == null) ? null : jsonNode3.asText());
                JsonNode jsonNode7 = this.$serieNode.get("data");
                streamResponse2.setAuthor((jsonNode7 == null || (jsonNode2 = jsonNode7.get("author")) == null) ? null : jsonNode2.asText());
                JsonNode jsonNode8 = this.$serieNode.get(NotificationCompat.CATEGORY_STATUS);
                int iAsInt = jsonNode8 != null ? jsonNode8.asInt() : -1;
                if (iAsInt == 0) {
                    releaseStatus = ReleaseStatus.Ongoing;
                } else {
                    releaseStatus = iAsInt != 1 ? null : ReleaseStatus.Completed;
                }
                streamResponse2.setStatus(releaseStatus);
                ArrayList arrayList = new ArrayList();
                JsonNode jsonNode9 = this.$serieNode.get("genres");
                if (jsonNode9 != null) {
                    Iterator<JsonNode> it = jsonNode9.iterator();
                    while (it.hasNext()) {
                        JsonNode jsonNode10 = it.next().get("data");
                        String strAsText = (jsonNode10 == null || (jsonNode = jsonNode10.get("name")) == null) ? null : jsonNode.asText();
                        if (strAsText == null) {
                            strAsText = "";
                        } else {
                            Intrinsics.checkNotNull(strAsText);
                        }
                        arrayList.add(strAsText);
                    }
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj2 : arrayList) {
                    if (!StringsKt.isBlank((String) obj2)) {
                        arrayList2.add(obj2);
                    }
                }
                streamResponse2.setTags(arrayList2);
                this.L$0 = streamResponse2;
                this.label = 1;
                Object related = WtrLabProvider.this.getRelated(this.$url, this);
                if (related == coroutine_suspended) {
                    return coroutine_suspended;
                }
                streamResponse = streamResponse2;
                obj = related;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                streamResponse = (StreamResponse) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            streamResponse.setRelated((List) obj);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object getRelated(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C02291 c02291;
        final WtrLabProvider wtrLabProvider;
        String title;
        Long id;
        if (continuation instanceof C02291) {
            c02291 = (C02291) continuation;
            if ((c02291.label & Integer.MIN_VALUE) != 0) {
                c02291.label -= Integer.MIN_VALUE;
            } else {
                c02291 = new C02291(continuation);
            }
        } else {
            c02291 = new C02291(continuation);
        }
        Object obj = c02291.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02291.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String str2 = this.novelIdRequired.get(str);
                if (str2 == null) {
                    return CollectionsKt.emptyList();
                }
                String str3 = getMainUrl() + "/api/v2/novel/similar/" + str2;
                Requests app = MainActivity.INSTANCE.getApp();
                c02291.L$0 = this;
                c02291.label = 1;
                obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c02291, 4094, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                wtrLabProvider = this;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                wtrLabProvider = (WtrLabProvider) c02291.L$0;
                ResultKt.throwOnFailure(obj);
            }
            List<WtrRelatedItem> data = ((WtrRelatedResponse) wtrLabProvider.getMapper().readValue(((NiceResponse) obj).getText(), WtrRelatedResponse.class)).getData();
            if (data == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (final WtrRelatedItem wtrRelatedItem : data) {
                WtrRelatedInnerData innerData = wtrRelatedItem.getInnerData();
                SearchResponse searchResponseNewSearchResponse$default = null;
                if (innerData != null && (title = innerData.getTitle()) != null && (id = wtrRelatedItem.getId()) != null) {
                    long jLongValue = id.longValue();
                    String slug = wtrRelatedItem.getSlug();
                    if (slug != null) {
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(wtrLabProvider, title, wtrLabProvider.getMainUrl() + "/en/novel/" + jLongValue + "/" + slug, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WtrLabProvider$getRelated$2$1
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
                                newSearchResponse.setPosterUrl(this.this$0.proxyImageUrl(wtrRelatedItem.getInnerData().getImage()));
                            }
                        }, 4, null);
                    }
                }
                if (searchResponseNewSearchResponse$default != null) {
                    arrayList.add(searchResponseNewSearchResponse$default);
                }
            }
            return arrayList;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadReviews(String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) throws Throwable {
        C02341 c02341;
        WtrLabProvider wtrLabProvider;
        if (continuation instanceof C02341) {
            c02341 = (C02341) continuation;
            if ((c02341.label & Integer.MIN_VALUE) != 0) {
                c02341.label -= Integer.MIN_VALUE;
            } else {
                c02341 = new C02341(continuation);
            }
        } else {
            c02341 = new C02341(continuation);
        }
        Object obj = c02341.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02341.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                String str2 = this.novelIdRequired.get(str);
                if (str2 == null) {
                    return CollectionsKt.emptyList();
                }
                String str3 = getMainUrl() + "/api/review/get?serie_id=" + str2 + "&page=" + (i - 1) + "&sort=most_liked";
                Requests app = MainActivity.INSTANCE.getApp();
                c02341.L$0 = this;
                c02341.label = 1;
                obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c02341, 4094, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                wtrLabProvider = this;
            } else {
                if (i2 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                wtrLabProvider = (WtrLabProvider) c02341.L$0;
                ResultKt.throwOnFailure(obj);
            }
            List<WtrReviewItem> data = ((WtrReviewResponse) wtrLabProvider.getMapper().readValue(((NiceResponse) obj).getText(), WtrReviewResponse.class)).getData();
            if (data == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (WtrReviewItem wtrReviewItem : data) {
                String comment = wtrReviewItem.getComment();
                UserReview userReview = null;
                if (comment != null) {
                    String username = wtrReviewItem.getUsername();
                    if (username == null) {
                        username = "User";
                    }
                    String str4 = username;
                    String createdAt = wtrReviewItem.getCreatedAt();
                    Integer rate = wtrReviewItem.getRate();
                    userReview = new UserReview(comment, null, str4, createdAt, null, rate != null ? Boxing.boxInt(rate.intValue() * 200) : null, null);
                }
                if (userReview != null) {
                    arrayList.add(userReview);
                }
            }
            return arrayList;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:22:0x00d7 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:23:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:26:0x00fb A[Catch: Exception -> 0x0183, TryCatch #3 {Exception -> 0x0183, blocks: (B:24:0x00e3, B:26:0x00fb, B:27:0x010e, B:29:0x0114, B:30:0x016a), top: B:46:0x00e3 }] */
    /* JADX WARN: Code duplicated, block: B:29:0x0114 A[Catch: Exception -> 0x0183, LOOP:0: B:27:0x010e->B:29:0x0114, LOOP_END, TryCatch #3 {Exception -> 0x0183, blocks: (B:24:0x00e3, B:26:0x00fb, B:27:0x010e, B:29:0x0114, B:30:0x016a), top: B:46:0x00e3 }] */
    /* JADX WARN: Code duplicated, block: B:32:0x0178  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x00d8 -> B:46:0x00e3). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object fetchAllChapters(int r29, java.lang.String r30, kotlin.coroutines.Continuation<? super java.util.List<com.lagradost.quicknovel.ChapterData>> r31) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 395
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.WtrLabProvider.fetchAllChapters(int, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:101:0x02e6  */
    /* JADX WARN: Code duplicated, block: B:106:0x0304 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:109:0x0321  */
    /* JADX WARN: Code duplicated, block: B:111:0x0325  */
    /* JADX WARN: Code duplicated, block: B:113:0x0341  */
    /* JADX WARN: Code duplicated, block: B:116:0x0347  */
    /* JADX WARN: Code duplicated, block: B:119:0x035a  */
    /* JADX WARN: Code duplicated, block: B:123:0x0384  */
    /* JADX WARN: Code duplicated, block: B:137:0x02ee A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:139:0x02e0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:142:0x0362 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:144:0x0354 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:42:0x01a0 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:45:0x01ab A[Catch: Exception -> 0x008d, TryCatch #0 {Exception -> 0x008d, blocks: (B:20:0x0088, B:43:0x01a1, B:45:0x01ab, B:47:0x01c1, B:50:0x01c9, B:40:0x00f3, B:51:0x01ce), top: B:134:0x0088 }] */
    /* JADX WARN: Code duplicated, block: B:47:0x01c1 A[Catch: Exception -> 0x008d, TryCatch #0 {Exception -> 0x008d, blocks: (B:20:0x0088, B:43:0x01a1, B:45:0x01ab, B:47:0x01c1, B:50:0x01c9, B:40:0x00f3, B:51:0x01ce), top: B:134:0x0088 }] */
    /* JADX WARN: Code duplicated, block: B:51:0x01ce A[Catch: Exception -> 0x008d, TRY_LEAVE, TryCatch #0 {Exception -> 0x008d, blocks: (B:20:0x0088, B:43:0x01a1, B:45:0x01ab, B:47:0x01c1, B:50:0x01c9, B:40:0x00f3, B:51:0x01ce), top: B:134:0x0088 }] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:90:0x02bd A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:91:0x02be  */
    /* JADX WARN: Code duplicated, block: B:94:0x02c5 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:96:0x02c8  */
    /* JADX WARN: Code duplicated, block: B:98:0x02d3  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:41:0x019e -> B:43:0x01a1). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.lagradost.quicknovel.MainAPI
    public java.lang.Object loadHtml(java.lang.String r40, kotlin.coroutines.Continuation<? super java.lang.String> r41) {
        /*
            Method dump skipped, instruction units count: 920
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.WtrLabProvider.loadHtml(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String replaceGlossary(String text, final List<String> dictionary) {
        return dictionary.isEmpty() ? text : new Regex("(?:wtr-lab\\s+)?※([0-9]+)[⛬〓]").replace(text, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.WtrLabProvider.replaceGlossary.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public final CharSequence invoke(MatchResult matchResult) {
                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                Integer intOrNull = StringsKt.toIntOrNull(matchResult.getGroupValues().get(1));
                if (intOrNull != null && intOrNull.intValue() >= 0 && intOrNull.intValue() < dictionary.size()) {
                    return dictionary.get(intOrNull.intValue());
                }
                return matchResult.getValue();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:17:0x0057  */
    /* JADX WARN: Code duplicated, block: B:19:0x009f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:20:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:23:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:25:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x00a0 -> B:21:0x00a5). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object getEncryptionKey(org.jsoup.nodes.Document r25, kotlin.coroutines.Continuation<? super java.lang.String> r26) {
        /*
            Method dump skipped, instruction units count: 205
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.WtrLabProvider.getEncryptionKey(org.jsoup.nodes.Document, kotlin.coroutines.Continuation):java.lang.Object");
    }

    private final Object decrypt(String encrypted, String encKey) {
        Object value;
        try {
            boolean zStartsWith$default = StringsKt.startsWith$default(encrypted, "arr:", false, 2, (Object) null);
            if (StringsKt.startsWith$default(encrypted, "arr:", false, 2, (Object) null) || StringsKt.startsWith$default(encrypted, "str:", false, 2, (Object) null)) {
                encrypted = encrypted.substring(4);
                Intrinsics.checkNotNullExpressionValue(encrypted, "substring(...)");
            }
            List listSplit$default = StringsKt.split$default((CharSequence) encrypted, new String[]{":"}, false, 0, 6, (Object) null);
            if (listSplit$default.size() != 3) {
                return "Invalid encrypted format";
            }
            byte[] bArrDecode = Base64.decode((String) listSplit$default.get(0), 0);
            byte[] bArrDecode2 = Base64.decode((String) listSplit$default.get(1), 0);
            byte[] bArrDecode3 = Base64.decode((String) listSplit$default.get(2), 0);
            byte[] bytes = StringsKt.take(encKey, 32).getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(2, new SecretKeySpec(bytes, "AES"), new GCMParameterSpec(128, bArrDecode));
            Intrinsics.checkNotNull(bArrDecode3);
            Intrinsics.checkNotNull(bArrDecode2);
            byte[] bArrDoFinal = cipher.doFinal(ArraysKt.plus(bArrDecode3, bArrDecode2));
            Intrinsics.checkNotNull(bArrDoFinal);
            String str = new String(bArrDoFinal, Charsets.UTF_8);
            if (zStartsWith$default) {
                value = str;
                value = getMapper().readValue(str, (Class<Object>) List.class);
            }
            value = str;
            Intrinsics.checkNotNull(value);
            return value;
        } catch (Exception e) {
            return "Decryption error: " + e.getMessage();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public final Object translateToEnglish(List<String> list, Continuation<? super List<String>> continuation) throws Throwable {
        C02371 c02371;
        WtrLabProvider wtrLabProvider;
        List<String> list2 = list;
        if (continuation instanceof C02371) {
            c02371 = (C02371) continuation;
            if ((c02371.label & Integer.MIN_VALUE) != 0) {
                c02371.label -= Integer.MIN_VALUE;
            } else {
                c02371 = new C02371(continuation);
            }
        } else {
            c02371 = new C02371(continuation);
        }
        Object obj = c02371.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02371.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            List<String> list3 = list2;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list3, 10));
            int i2 = 0;
            for (Object obj2 : list3) {
                int i3 = i2 + 1;
                if (i2 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                arrayList.add("<a i=" + i2 + ">" + ((String) obj2) + "</a>");
                i2 = i3;
            }
            ArrayList arrayList2 = arrayList;
            try {
                Requests app = MainActivity.INSTANCE.getApp();
                Map mapMapOf = MapsKt.mapOf(TuplesKt.to(HttpConnection.CONTENT_TYPE, "application/json+protobuf"), TuplesKt.to("X-Goog-API-Key", "AIzaSyATBXajvzQLTDHEQbcpq0Ihe0vWDHmO520"), TuplesKt.to("Referer", getMainUrl() + "/"));
                List listListOf = CollectionsKt.listOf(CollectionsKt.listOf(arrayList2, "zh-CN", "en"), "te_lib");
                c02371.L$0 = this;
                c02371.L$1 = list2;
                c02371.label = 1;
                Object objPost$default = Requests.post$default(app, "https://translate-pa.googleapis.com/v1/translateHtml", mapMapOf, null, null, null, null, null, listListOf, null, false, 0, null, 0L, null, false, null, c02371, 65404, null);
                if (objPost$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = objPost$default;
                wtrLabProvider = this;
            } catch (Exception e) {
                e = e;
                wtrLabProvider = this;
                Log.e(wtrLabProvider.TAG, "Translation failed", e);
                return list2;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            list2 = (List) c02371.L$1;
            wtrLabProvider = (WtrLabProvider) c02371.L$0;
            try {
                ResultKt.throwOnFailure(obj);
            } catch (Exception e2) {
                e = e2;
                Log.e(wtrLabProvider.TAG, "Translation failed", e);
                return list2;
            }
        }
        JsonNode jsonNode = wtrLabProvider.getMapper().readTree(((NiceResponse) obj).getText()).get(0);
        JsonNode jsonNode2 = jsonNode != null ? jsonNode.get(0) : null;
        if (jsonNode2 == null || !jsonNode2.isArray()) {
            return list2;
        }
        JsonNode jsonNode3 = jsonNode2;
        ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(jsonNode3, 10));
        Iterator<JsonNode> it = jsonNode3.iterator();
        while (it.hasNext()) {
            arrayList3.add(it.next().asText());
        }
        return arrayList3;
    }

    private final List<String> match(String str, String str2) {
        MatchResult matchResultFind$default = Regex.find$default(new Regex(str2), str, 0, 2, null);
        if (matchResultFind$default != null) {
            return matchResultFind$default.getGroupValues();
        }
        return null;
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B#\u0012\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0003\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\u0002\u0010\u0007J\u0010\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u000bJ\u0011\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005HÆ\u0003J,\u0010\u000f\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0010\b\u0003\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00032\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0019\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\f\u001a\u0004\b\n\u0010\u000b¨\u0006\u0017"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;", "", "success", "", "data", "", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;", "(Ljava/lang/Boolean;Ljava/util/List;)V", "getData", "()Ljava/util/List;", "getSuccess", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "component1", "component2", "copy", "(Ljava/lang/Boolean;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WtrRelatedResponse {
        private final List<WtrRelatedItem> data;
        private final Boolean success;

        /* JADX WARN: Multi-variable type inference failed */
        public WtrRelatedResponse() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WtrRelatedResponse copy$default(WtrRelatedResponse wtrRelatedResponse, Boolean bool, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                bool = wtrRelatedResponse.success;
            }
            if ((i & 2) != 0) {
                list = wtrRelatedResponse.data;
            }
            return wtrRelatedResponse.copy(bool, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Boolean getSuccess() {
            return this.success;
        }

        public final List<WtrRelatedItem> component2() {
            return this.data;
        }

        public final WtrRelatedResponse copy(@JsonProperty("success") Boolean success, @JsonProperty("data") List<WtrRelatedItem> data) {
            return new WtrRelatedResponse(success, data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrRelatedResponse)) {
                return false;
            }
            WtrRelatedResponse wtrRelatedResponse = (WtrRelatedResponse) other;
            return Intrinsics.areEqual(this.success, wtrRelatedResponse.success) && Intrinsics.areEqual(this.data, wtrRelatedResponse.data);
        }

        public int hashCode() {
            Boolean bool = this.success;
            int iHashCode = (bool == null ? 0 : bool.hashCode()) * 31;
            List<WtrRelatedItem> list = this.data;
            return iHashCode + (list != null ? list.hashCode() : 0);
        }

        public String toString() {
            return "WtrRelatedResponse(success=" + this.success + ", data=" + this.data + ")";
        }

        public WtrRelatedResponse(@JsonProperty("success") Boolean bool, @JsonProperty("data") List<WtrRelatedItem> list) {
            this.success = bool;
            this.data = list;
        }

        public /* synthetic */ WtrRelatedResponse(Boolean bool, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : bool, (i & 2) != 0 ? null : list);
        }

        public final Boolean getSuccess() {
            return this.success;
        }

        public final List<WtrRelatedItem> getData() {
            return this.data;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0002\u0010\bJ\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\nJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0007HÆ\u0003J2\u0010\u0013\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÆ\u0001¢\u0006\u0002\u0010\u0014J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0005HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\u000b\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001b"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;", "", "id", "", "slug", "", "innerData", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;", "(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;)V", "getId", "()Ljava/lang/Long;", "Ljava/lang/Long;", "getInnerData", "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;", "getSlug", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class WtrRelatedItem {
        private final Long id;
        private final WtrRelatedInnerData innerData;
        private final String slug;

        public WtrRelatedItem() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ WtrRelatedItem copy$default(WtrRelatedItem wtrRelatedItem, Long l, String str, WtrRelatedInnerData wtrRelatedInnerData, int i, Object obj) {
            if ((i & 1) != 0) {
                l = wtrRelatedItem.id;
            }
            if ((i & 2) != 0) {
                str = wtrRelatedItem.slug;
            }
            if ((i & 4) != 0) {
                wtrRelatedInnerData = wtrRelatedItem.innerData;
            }
            return wtrRelatedItem.copy(l, str, wtrRelatedInnerData);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Long getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final WtrRelatedInnerData getInnerData() {
            return this.innerData;
        }

        public final WtrRelatedItem copy(@JsonProperty("raw_id") Long id, @JsonProperty("slug") String slug, @JsonProperty("data") WtrRelatedInnerData innerData) {
            return new WtrRelatedItem(id, slug, innerData);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrRelatedItem)) {
                return false;
            }
            WtrRelatedItem wtrRelatedItem = (WtrRelatedItem) other;
            return Intrinsics.areEqual(this.id, wtrRelatedItem.id) && Intrinsics.areEqual(this.slug, wtrRelatedItem.slug) && Intrinsics.areEqual(this.innerData, wtrRelatedItem.innerData);
        }

        public int hashCode() {
            Long l = this.id;
            int iHashCode = (l == null ? 0 : l.hashCode()) * 31;
            String str = this.slug;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            WtrRelatedInnerData wtrRelatedInnerData = this.innerData;
            return iHashCode2 + (wtrRelatedInnerData != null ? wtrRelatedInnerData.hashCode() : 0);
        }

        public String toString() {
            return "WtrRelatedItem(id=" + this.id + ", slug=" + this.slug + ", innerData=" + this.innerData + ")";
        }

        public WtrRelatedItem(@JsonProperty("raw_id") Long l, @JsonProperty("slug") String str, @JsonProperty("data") WtrRelatedInnerData wtrRelatedInnerData) {
            this.id = l;
            this.slug = str;
            this.innerData = wtrRelatedInnerData;
        }

        public /* synthetic */ WtrRelatedItem(Long l, String str, WtrRelatedInnerData wtrRelatedInnerData, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : l, (i & 2) != 0 ? null : str, (i & 4) != 0 ? null : wtrRelatedInnerData);
        }

        public final Long getId() {
            return this.id;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final WtrRelatedInnerData getInnerData() {
            return this.innerData;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;", "", "title", "", "image", "(Ljava/lang/String;Ljava/lang/String;)V", "getImage", "()Ljava/lang/String;", "getTitle", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class WtrRelatedInnerData {
        private final String image;
        private final String title;

        /* JADX WARN: Multi-variable type inference failed */
        public WtrRelatedInnerData() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ WtrRelatedInnerData copy$default(WtrRelatedInnerData wtrRelatedInnerData, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wtrRelatedInnerData.title;
            }
            if ((i & 2) != 0) {
                str2 = wtrRelatedInnerData.image;
            }
            return wtrRelatedInnerData.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getImage() {
            return this.image;
        }

        public final WtrRelatedInnerData copy(@JsonProperty("title") String title, @JsonProperty("image") String image) {
            return new WtrRelatedInnerData(title, image);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrRelatedInnerData)) {
                return false;
            }
            WtrRelatedInnerData wtrRelatedInnerData = (WtrRelatedInnerData) other;
            return Intrinsics.areEqual(this.title, wtrRelatedInnerData.title) && Intrinsics.areEqual(this.image, wtrRelatedInnerData.image);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.image;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "WtrRelatedInnerData(title=" + this.title + ", image=" + this.image + ")";
        }

        public WtrRelatedInnerData(@JsonProperty("title") String str, @JsonProperty("image") String str2) {
            this.title = str;
            this.image = str2;
        }

        public /* synthetic */ WtrRelatedInnerData(String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2);
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getImage() {
            return this.image;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B#\u0012\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0003\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\u0002\u0010\u0007J\u0010\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u000bJ\u0011\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005HÆ\u0003J,\u0010\u000f\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0010\b\u0003\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00032\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0019\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\f\u001a\u0004\b\n\u0010\u000b¨\u0006\u0017"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;", "", "success", "", "data", "", "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;", "(Ljava/lang/Boolean;Ljava/util/List;)V", "getData", "()Ljava/util/List;", "getSuccess", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "component1", "component2", "copy", "(Ljava/lang/Boolean;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WtrReviewResponse {
        private final List<WtrReviewItem> data;
        private final Boolean success;

        /* JADX WARN: Multi-variable type inference failed */
        public WtrReviewResponse() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WtrReviewResponse copy$default(WtrReviewResponse wtrReviewResponse, Boolean bool, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                bool = wtrReviewResponse.success;
            }
            if ((i & 2) != 0) {
                list = wtrReviewResponse.data;
            }
            return wtrReviewResponse.copy(bool, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Boolean getSuccess() {
            return this.success;
        }

        public final List<WtrReviewItem> component2() {
            return this.data;
        }

        public final WtrReviewResponse copy(@JsonProperty("success") Boolean success, @JsonProperty("data") List<WtrReviewItem> data) {
            return new WtrReviewResponse(success, data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrReviewResponse)) {
                return false;
            }
            WtrReviewResponse wtrReviewResponse = (WtrReviewResponse) other;
            return Intrinsics.areEqual(this.success, wtrReviewResponse.success) && Intrinsics.areEqual(this.data, wtrReviewResponse.data);
        }

        public int hashCode() {
            Boolean bool = this.success;
            int iHashCode = (bool == null ? 0 : bool.hashCode()) * 31;
            List<WtrReviewItem> list = this.data;
            return iHashCode + (list != null ? list.hashCode() : 0);
        }

        public String toString() {
            return "WtrReviewResponse(success=" + this.success + ", data=" + this.data + ")";
        }

        public WtrReviewResponse(@JsonProperty("success") Boolean bool, @JsonProperty("data") List<WtrReviewItem> list) {
            this.success = bool;
            this.data = list;
        }

        public /* synthetic */ WtrReviewResponse(Boolean bool, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : bool, (i & 2) != 0 ? null : list);
        }

        public final Boolean getSuccess() {
            return this.success;
        }

        public final List<WtrReviewItem> getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: WtrLabProvider.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B5\u0012\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\bJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\rJ\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J>\u0010\u0014\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u0005HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u000e\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\n¨\u0006\u001b"}, d2 = {"Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;", "", "comment", "", "rate", "", "username", "createdAt", "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V", "getComment", "()Ljava/lang/String;", "getCreatedAt", "getRate", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getUsername", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WtrReviewItem {
        private final String comment;
        private final String createdAt;
        private final Integer rate;
        private final String username;

        public WtrReviewItem() {
            this(null, null, null, null, 15, null);
        }

        public static /* synthetic */ WtrReviewItem copy$default(WtrReviewItem wtrReviewItem, String str, Integer num, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wtrReviewItem.comment;
            }
            if ((i & 2) != 0) {
                num = wtrReviewItem.rate;
            }
            if ((i & 4) != 0) {
                str2 = wtrReviewItem.username;
            }
            if ((i & 8) != 0) {
                str3 = wtrReviewItem.createdAt;
            }
            return wtrReviewItem.copy(str, num, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getComment() {
            return this.comment;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Integer getRate() {
            return this.rate;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getUsername() {
            return this.username;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getCreatedAt() {
            return this.createdAt;
        }

        public final WtrReviewItem copy(@JsonProperty("comment") String comment, @JsonProperty("rate") Integer rate, @JsonProperty("username") String username, @JsonProperty("created_at") String createdAt) {
            return new WtrReviewItem(comment, rate, username, createdAt);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WtrReviewItem)) {
                return false;
            }
            WtrReviewItem wtrReviewItem = (WtrReviewItem) other;
            return Intrinsics.areEqual(this.comment, wtrReviewItem.comment) && Intrinsics.areEqual(this.rate, wtrReviewItem.rate) && Intrinsics.areEqual(this.username, wtrReviewItem.username) && Intrinsics.areEqual(this.createdAt, wtrReviewItem.createdAt);
        }

        public int hashCode() {
            String str = this.comment;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            Integer num = this.rate;
            int iHashCode2 = (iHashCode + (num == null ? 0 : num.hashCode())) * 31;
            String str2 = this.username;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.createdAt;
            return iHashCode3 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "WtrReviewItem(comment=" + this.comment + ", rate=" + this.rate + ", username=" + this.username + ", createdAt=" + this.createdAt + ")";
        }

        public WtrReviewItem(@JsonProperty("comment") String str, @JsonProperty("rate") Integer num, @JsonProperty("username") String str2, @JsonProperty("created_at") String str3) {
            this.comment = str;
            this.rate = num;
            this.username = str2;
            this.createdAt = str3;
        }

        public /* synthetic */ WtrReviewItem(String str, Integer num, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : num, (i & 4) != 0 ? null : str2, (i & 8) != 0 ? null : str3);
        }

        public final String getComment() {
            return this.comment;
        }

        public final Integer getRate() {
            return this.rate;
        }

        public final String getUsername() {
            return this.username;
        }

        public final String getCreatedAt() {
            return this.createdAt;
        }
    }
}
