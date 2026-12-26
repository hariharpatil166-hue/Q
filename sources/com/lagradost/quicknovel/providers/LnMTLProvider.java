package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.nicehttp.ResponseParser;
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
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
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
import kotlin.jvm.internal.Reflection;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: LnMTLProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u00002\u00020\u0001:\u000489:;B\u0005¢\u0006\u0002\u0010\u0002J\u001e\u0010 \u001a\n\u0012\u0004\u0012\u00020\"\u0018\u00010!2\u0006\u0010#\u001a\u00020$H\u0086@¢\u0006\u0002\u0010%J\u0018\u0010&\u001a\u0004\u0018\u00010'2\u0006\u0010(\u001a\u00020\u0012H\u0096@¢\u0006\u0002\u0010)J\u0016\u0010*\u001a\u00020\u00122\u0006\u0010(\u001a\u00020\u0012H\u0096@¢\u0006\u0002\u0010)J4\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\f2\b\u0010.\u001a\u0004\u0018\u00010\u00122\b\u0010/\u001a\u0004\u0018\u00010\u00122\b\u00100\u001a\u0004\u0018\u00010\u0012H\u0096@¢\u0006\u0002\u00101J\u000e\u00102\u001a\u000203H\u0082@¢\u0006\u0002\u00104J\u001c\u00105\u001a\b\u0012\u0004\u0012\u0002060!2\u0006\u00107\u001a\u00020\u0012H\u0096@¢\u0006\u0002\u0010)R\u0016\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0014\u0010\u0011\u001a\u00020\u0012X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R#\u0010\u0015\u001a\n \u0017*\u0004\u0018\u00010\u00160\u00168BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001a\u0010\u001b\u001a\u0004\b\u0018\u0010\u0019R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001e\u001a\u00020\u0012X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0014¨\u0006<"}, d2 = {"Lcom/lagradost/quicknovel/providers/LnMTLProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "allNovels", "", "Lcom/lagradost/quicknovel/providers/LnMTLProvider$NovelInfo;", "[Lcom/lagradost/quicknovel/providers/LnMTLProvider$NovelInfo;", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "mutex", "Lkotlinx/coroutines/sync/Mutex;", "name", "getName", "getChapters", "", "Lcom/lagradost/quicknovel/ChapterData;", "document", "Lorg/jsoup/nodes/Document;", "(Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "prefetchAllNovels", "", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "LNMTLChapterData", "NovelInfo", "Vol", "VolChapterResponse", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class LnMTLProvider extends MainAPI {

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.LnMTLProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final String name = "LnMTL";
    private final String mainUrl = "https://lnmtl.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_lnmtl;
    private final int iconBackgroundId = R.color.white;
    private NovelInfo[] allNovels = new NovelInfo[0];
    private final Mutex mutex = MutexKt.Mutex$default(false, 1, null);

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$1, reason: invalid class name */
    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LnMTLProvider", f = "LnMTLProvider.kt", i = {0, 0, 0}, l = {91}, m = "getChapters", n = {"this", "volumesArray", "allChapters"}, s = {"L$0", "L$1", "L$2"})
    static final class AnonymousClass1 extends ContinuationImpl {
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
            return LnMTLProvider.this.getChapters(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LnMTLProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LnMTLProvider", f = "LnMTLProvider.kt", i = {0, 0, 1, 1, 1, 1, 1}, l = {138, 153, 155}, m = "load", n = {"this", "url", "this", "url", "name", "cover", "novelSynopsis"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4"})
    static final class C01041 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C01041(Continuation<? super C01041> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LnMTLProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LnMTLProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LnMTLProvider", f = "LnMTLProvider.kt", i = {}, l = {167}, m = "loadHtml", n = {}, s = {})
    static final class C01051 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01051(Continuation<? super C01051> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LnMTLProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LnMTLProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LnMTLProvider", f = "LnMTLProvider.kt", i = {0}, l = {62}, m = "loadMainPage", n = {"this"}, s = {"L$0"})
    static final class C01071 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01071(Continuation<? super C01071> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LnMTLProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LnMTLProvider$prefetchAllNovels$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LnMTLProvider", f = "LnMTLProvider.kt", i = {0, 0, 1, 1, 2}, l = {243, 41, 47}, m = "prefetchAllNovels", n = {"this", "$this$withLock_u24default$iv", "this", "$this$withLock_u24default$iv", "$this$withLock_u24default$iv"}, s = {"L$0", "L$1", "L$0", "L$1", "L$0"})
    static final class C01081 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01081(Continuation<? super C01081> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LnMTLProvider.this.prefetchAllNovels(this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LnMTLProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LnMTLProvider", f = "LnMTLProvider.kt", i = {0, 0}, l = {174}, m = "search", n = {"this", "query"}, s = {"L$0", "L$1"})
    static final class C01091 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01091(Continuation<? super C01091> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LnMTLProvider.this.search(null, this);
        }
    }

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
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
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:52:0x00ef A[Catch: all -> 0x00f8, TRY_LEAVE, TryCatch #3 {all -> 0x00f8, blocks: (B:50:0x00e9, B:52:0x00ef), top: B:87:0x00e9 }] */
    /* JADX WARN: Code duplicated, block: B:56:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:58:0x0100 A[Catch: all -> 0x0179, TRY_ENTER, TRY_LEAVE, TryCatch #4 {all -> 0x0179, blocks: (B:48:0x00d1, B:58:0x0100, B:41:0x0090), top: B:89:0x0090 }] */
    /* JADX WARN: Code duplicated, block: B:62:0x014f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:63:0x0150  */
    /* JADX WARN: Code duplicated, block: B:73:0x0182 A[PHI: r3
      0x0182: PHI (r3v8 kotlinx.coroutines.sync.Mutex) = (r3v3 kotlinx.coroutines.sync.Mutex), (r3v10 kotlinx.coroutines.sync.Mutex) binds: [B:40:0x008e, B:57:0x00fe] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:87:0x00e9 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public final Object prefetchAllNovels(Continuation<? super Unit> continuation) throws Throwable {
        C01081 c01081;
        Mutex mutex;
        LnMTLProvider lnMTLProvider;
        Object obj;
        Mutex mutex2;
        Mutex mutex3;
        LnMTLProvider lnMTLProvider2;
        MatchResult matchResultFind$default;
        List<String> groupValues;
        String str;
        LnMTLProvider lnMTLProvider3;
        Object obj2;
        Object obj3;
        LnMTLProvider lnMTLProvider4;
        if (continuation instanceof C01081) {
            c01081 = (C01081) continuation;
            if ((c01081.label & Integer.MIN_VALUE) != 0) {
                c01081.label -= Integer.MIN_VALUE;
            } else {
                c01081 = new C01081(continuation);
            }
        } else {
            c01081 = new C01081(continuation);
        }
        Object obj4 = c01081.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01081.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj4);
                if (!(this.allNovels.length == 0)) {
                    return Unit.INSTANCE;
                }
                Mutex mutex4 = this.mutex;
                c01081.L$0 = this;
                c01081.L$1 = mutex4;
                c01081.label = 1;
                if (mutex4.lock(null, c01081) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                mutex = mutex4;
                lnMTLProvider = this;
            } else {
                if (i != 1) {
                    if (i == 2) {
                        mutex = (Mutex) c01081.L$1;
                        LnMTLProvider lnMTLProvider5 = (LnMTLProvider) c01081.L$0;
                        try {
                            ResultKt.throwOnFailure(obj4);
                            lnMTLProvider2 = lnMTLProvider5;
                            matchResultFind$default = Regex.find$default(new Regex("prefetch: '/(.*?\\.json)'"), ((NiceResponse) obj4).getText(), 0, 2, null);
                            if (matchResultFind$default != null) {
                                try {
                                    groupValues = matchResultFind$default.getGroupValues();
                                    if (groupValues != null) {
                                        str = groupValues.get(1);
                                    } else {
                                        str = null;
                                    }
                                } catch (Throwable th) {
                                    th = th;
                                    mutex2 = mutex;
                                    obj = null;
                                }
                            } else {
                                str = null;
                            }
                            if (str != null) {
                                Requests app = MainActivity.INSTANCE.getApp();
                                String str2 = lnMTLProvider2.getMainUrl() + "/" + str;
                                c01081.L$0 = mutex;
                                c01081.L$1 = lnMTLProvider2;
                                c01081.label = 3;
                                lnMTLProvider3 = lnMTLProvider2;
                                mutex3 = mutex;
                                obj2 = coroutine_suspended;
                                obj3 = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01081, 4094, null);
                                if (obj3 == obj2) {
                                    return obj2;
                                }
                                obj4 = obj3;
                                lnMTLProvider4 = lnMTLProvider3;
                                mutex2 = mutex3;
                                NiceResponse niceResponse = (NiceResponse) obj4;
                                ResponseParser parser = niceResponse.getParser();
                                Intrinsics.checkNotNull(parser);
                                Object obj5 = parser.parse(niceResponse.getText(), Reflection.getOrCreateKotlinClass(NovelInfo[].class));
                                ArraysKt.shuffle((NovelInfo[]) obj5);
                                lnMTLProvider4.allNovels = (NovelInfo[]) obj5;
                            } else {
                                mutex2 = mutex;
                            }
                            Unit unit = Unit.INSTANCE;
                            mutex2.unlock(null);
                            return Unit.INSTANCE;
                        } catch (Throwable th2) {
                            th = th2;
                            mutex2 = mutex;
                            obj = null;
                        }
                    } else {
                        if (i != 3) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        lnMTLProvider4 = (LnMTLProvider) c01081.L$1;
                        mutex2 = (Mutex) c01081.L$0;
                        try {
                            ResultKt.throwOnFailure(obj4);
                            try {
                                NiceResponse niceResponse2 = (NiceResponse) obj4;
                                ResponseParser parser2 = niceResponse2.getParser();
                                Intrinsics.checkNotNull(parser2);
                                Object obj6 = parser2.parse(niceResponse2.getText(), Reflection.getOrCreateKotlinClass(NovelInfo[].class));
                                ArraysKt.shuffle((NovelInfo[]) obj6);
                                lnMTLProvider4.allNovels = (NovelInfo[]) obj6;
                                Unit unit2 = Unit.INSTANCE;
                                mutex2.unlock(null);
                                return Unit.INSTANCE;
                            } catch (Throwable th3) {
                                th = th3;
                                obj = null;
                                mutex2.unlock(obj);
                                throw th;
                            }
                        } catch (Throwable th4) {
                            th = th4;
                        }
                    }
                    obj = null;
                    mutex2.unlock(obj);
                    throw th;
                }
                mutex = (Mutex) c01081.L$1;
                LnMTLProvider lnMTLProvider6 = (LnMTLProvider) c01081.L$0;
                ResultKt.throwOnFailure(obj4);
                lnMTLProvider = lnMTLProvider6;
            }
            if (lnMTLProvider.allNovels.length == 0) {
                try {
                    Requests app2 = MainActivity.INSTANCE.getApp();
                    String mainUrl = lnMTLProvider.getMainUrl();
                    c01081.L$0 = lnMTLProvider;
                    c01081.L$1 = mutex;
                    c01081.label = 2;
                    mutex3 = mutex;
                    try {
                        Object obj7 = Requests.get$default(app2, mainUrl, null, null, null, null, false, 0, null, 0L, null, false, null, c01081, 4094, null);
                        coroutine_suspended = coroutine_suspended;
                        if (obj7 == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        lnMTLProvider2 = lnMTLProvider;
                        obj4 = obj7;
                        mutex = mutex3;
                        matchResultFind$default = Regex.find$default(new Regex("prefetch: '/(.*?\\.json)'"), ((NiceResponse) obj4).getText(), 0, 2, null);
                        if (matchResultFind$default != null) {
                            groupValues = matchResultFind$default.getGroupValues();
                            if (groupValues != null) {
                                str = groupValues.get(1);
                            } else {
                                str = null;
                            }
                        } else {
                            str = null;
                        }
                        if (str != null) {
                            Requests app3 = MainActivity.INSTANCE.getApp();
                            String str3 = lnMTLProvider2.getMainUrl() + "/" + str;
                            c01081.L$0 = mutex;
                            c01081.L$1 = lnMTLProvider2;
                            c01081.label = 3;
                            lnMTLProvider3 = lnMTLProvider2;
                            mutex3 = mutex;
                            obj2 = coroutine_suspended;
                            obj3 = Requests.get$default(app3, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c01081, 4094, null);
                            if (obj3 == obj2) {
                                return obj2;
                            }
                            obj4 = obj3;
                            lnMTLProvider4 = lnMTLProvider3;
                            mutex2 = mutex3;
                            NiceResponse niceResponse3 = (NiceResponse) obj4;
                            ResponseParser parser3 = niceResponse3.getParser();
                            Intrinsics.checkNotNull(parser3);
                            Object obj8 = parser3.parse(niceResponse3.getText(), Reflection.getOrCreateKotlinClass(NovelInfo[].class));
                            ArraysKt.shuffle((NovelInfo[]) obj8);
                            lnMTLProvider4.allNovels = (NovelInfo[]) obj8;
                        } else {
                            mutex2 = mutex;
                        }
                    } catch (Throwable th5) {
                        th = th5;
                        mutex2 = mutex3;
                        obj = null;
                    }
                } catch (Throwable th6) {
                    th = th6;
                    mutex3 = mutex;
                    mutex2 = mutex3;
                    obj = null;
                }
            } else {
                mutex2 = mutex;
            }
            Unit unit3 = Unit.INSTANCE;
            mutex2.unlock(null);
            return Unit.INSTANCE;
        } catch (Throwable th7) {
            th = th7;
            Mutex mutex5 = mutex;
            obj = null;
            mutex2 = mutex5;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01071 c01071;
        LnMTLProvider lnMTLProvider;
        if (continuation instanceof C01071) {
            c01071 = (C01071) continuation;
            if ((c01071.label & Integer.MIN_VALUE) != 0) {
                c01071.label -= Integer.MIN_VALUE;
            } else {
                c01071 = new C01071(continuation);
            }
        } else {
            c01071 = new C01071(continuation);
        }
        Object obj = c01071.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01071.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            c01071.L$0 = this;
            c01071.label = 1;
            if (prefetchAllNovels(c01071) == coroutine_suspended) {
                return coroutine_suspended;
            }
            lnMTLProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            lnMTLProvider = (LnMTLProvider) c01071.L$0;
            ResultKt.throwOnFailure(obj);
        }
        NovelInfo[] novelInfoArr = lnMTLProvider.allNovels;
        ArrayList arrayList = new ArrayList(novelInfoArr.length);
        for (final NovelInfo novelInfo : novelInfoArr) {
            arrayList.add(MainAPIKt.newSearchResponse$default(lnMTLProvider, novelInfo.getName(), novelInfo.getUrl(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LnMTLProvider$loadMainPage$returnValue$1$1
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
                    newSearchResponse.setPosterUrl(StringsKt.replace$default(novelInfo.getImage(), "40.", "200.", false, 4, (Object) null));
                }
            }, 4, null));
        }
        return new HeadMainPageResponse(lnMTLProvider.getMainUrl(), arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object getChapters(Document document, Continuation<? super List<ChapterData>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Element next;
        List<String> groupValues;
        String str;
        List listSortedWith;
        List<String> groupValues2;
        String str2;
        LnMTLProvider lnMTLProvider;
        List list;
        String strData;
        String title;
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
        Object objCoroutineScope = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        int i2 = 2;
        boolean z = true;
        String str3 = null;
        if (i == 0) {
            ResultKt.throwOnFailure(objCoroutineScope);
            Elements elementsSelect = document.select("script");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            Iterator<Element> it = elementsSelect.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                strData = next.data();
                Intrinsics.checkNotNullExpressionValue(strData, "data(...)");
            } while (!StringsKt.contains$default((CharSequence) strData, (CharSequence) "lnmtl.volumes", false, 2, (Object) null));
            Element element = next;
            String strData2 = element != null ? element.data() : null;
            if (strData2 == null) {
                return null;
            }
            String str4 = strData2;
            MatchResult matchResultFind$default = Regex.find$default(new Regex("(?s)lnmtl\\.volumes\\s*=\\s*(\\[.*?\\]);\\s*lnmtl\\.route"), str4, 0, 2, null);
            if (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str = groupValues.get(1)) == null) {
                return null;
            }
            ObjectMapper mapper = getMapper();
            Intrinsics.checkNotNullExpressionValue(mapper, "<get-mapper>(...)");
            listSortedWith = CollectionsKt.sortedWith((Iterable) mapper.readValue(str, new TypeReference<List<? extends Vol>>() { // from class: com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$$inlined$readValue$1
            }), new Comparator() { // from class: com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Long.valueOf(((LnMTLProvider.Vol) t).getNumber()), Long.valueOf(((LnMTLProvider.Vol) t2).getNumber()));
                }
            });
            if (listSortedWith.isEmpty()) {
                return null;
            }
            MatchResult matchResultFind$default2 = Regex.find$default(new Regex("(?s)lnmtl\\.firstResponse\\s*=\\s*(\\{.*?\\});\\s*lnmtl\\.volumes"), str4, 0, 2, null);
            if (matchResultFind$default2 == null || (groupValues2 = matchResultFind$default2.getGroupValues()) == null || (str2 = groupValues2.get(1)) == null) {
                return null;
            }
            ObjectMapper mapper2 = getMapper();
            Intrinsics.checkNotNullExpressionValue(mapper2, "<get-mapper>(...)");
            VolChapterResponse volChapterResponse = (VolChapterResponse) mapper2.readValue(str2, new TypeReference<VolChapterResponse>() { // from class: com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$$inlined$readValue$2
            });
            ArrayList arrayList = new ArrayList();
            LnMTLProvider$getChapters$volumesResponses$1 lnMTLProvider$getChapters$volumesResponses$1 = new LnMTLProvider$getChapters$volumesResponses$1(listSortedWith, volChapterResponse, this, null);
            anonymousClass1.L$0 = this;
            anonymousClass1.L$1 = listSortedWith;
            anonymousClass1.L$2 = arrayList;
            anonymousClass1.label = 1;
            objCoroutineScope = CoroutineScopeKt.coroutineScope(lnMTLProvider$getChapters$volumesResponses$1, anonymousClass1);
            if (objCoroutineScope == coroutine_suspended) {
                return coroutine_suspended;
            }
            lnMTLProvider = this;
            list = arrayList;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            list = (List) anonymousClass1.L$2;
            listSortedWith = (List) anonymousClass1.L$1;
            lnMTLProvider = (LnMTLProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(objCoroutineScope);
        }
        int i3 = 0;
        for (VolChapterResponse volChapterResponse2 : (List) objCoroutineScope) {
            int i4 = i3 + 1;
            Vol vol = (Vol) listSortedWith.get(i3);
            List<LNMTLChapterData> data = volChapterResponse2.getData();
            if (data.isEmpty() ^ z) {
                LNMTLChapterData lNMTLChapterData = (LNMTLChapterData) CollectionsKt.first((List) data);
                int total = volChapterResponse2.getTotal();
                String str5 = StringsKt.substringBeforeLast$default(lNMTLChapterData.getSlug(), "-", str3, i2, str3) + "-";
                Integer intOrNull = StringsKt.toIntOrNull(StringsKt.substringAfterLast$default(lNMTLChapterData.getSlug(), "-", str3, i2, str3));
                if (intOrNull != null) {
                    int iIntValue = intOrNull.intValue();
                    for (int i5 = 0; i5 < total; i5++) {
                        int i6 = iIntValue + i5;
                        String str6 = "Vol " + vol.getNumber() + " Ch " + i6;
                        LNMTLChapterData lNMTLChapterData2 = (LNMTLChapterData) CollectionsKt.getOrNull(data, i5);
                        list.add(MainAPIKt.newChapterData$default(lnMTLProvider, (lNMTLChapterData2 == null || (title = lNMTLChapterData2.getTitle()) == null) ? str6 : title, lnMTLProvider.getMainUrl() + "/chapter/" + str5 + i6, false, null, 12, null));
                    }
                }
            }
            i3 = i4;
            i2 = 2;
            z = true;
            str3 = null;
        }
        if (list.isEmpty()) {
            return null;
        }
        return list;
    }

    /* JADX WARN: Code duplicated, block: B:57:0x0135  */
    /* JADX WARN: Code duplicated, block: B:60:0x015f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C01041 c01041;
        String str2;
        Object obj;
        Object obj2;
        LnMTLProvider lnMTLProvider;
        String strText;
        Continuation continuation2;
        String strAttr;
        String strFixUrlNull;
        String strText2;
        String str3;
        String str4;
        List listEmptyList;
        if (continuation instanceof C01041) {
            c01041 = (C01041) continuation;
            if ((c01041.label & Integer.MIN_VALUE) != 0) {
                c01041.label -= Integer.MIN_VALUE;
            } else {
                c01041 = new C01041(continuation);
            }
        } else {
            c01041 = new C01041(continuation);
        }
        Object objNewStreamResponse$default = c01041.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01041.label;
        if (i != 0) {
            if (i == 1) {
                String str5 = (String) c01041.L$1;
                LnMTLProvider lnMTLProvider2 = (LnMTLProvider) c01041.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                lnMTLProvider = lnMTLProvider2;
                obj = objNewStreamResponse$default;
                str2 = str5;
            } else if (i == 2) {
                str4 = (String) c01041.L$4;
                String str6 = (String) c01041.L$3;
                String str7 = (String) c01041.L$2;
                str3 = (String) c01041.L$1;
                lnMTLProvider = (LnMTLProvider) c01041.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                strText = str7;
                strFixUrlNull = str6;
                continuation2 = null;
                listEmptyList = (List) objNewStreamResponse$default;
                LnMTLProvider lnMTLProvider3 = lnMTLProvider;
                if (listEmptyList == null) {
                    listEmptyList = CollectionsKt.emptyList();
                }
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(strFixUrlNull, str4, continuation2);
                c01041.L$0 = continuation2;
                c01041.L$1 = continuation2;
                c01041.L$2 = continuation2;
                c01041.L$3 = continuation2;
                c01041.L$4 = continuation2;
                c01041.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lnMTLProvider3, strText, str3, listEmptyList, false, anonymousClass2, c01041, 8, null);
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
        c01041.L$0 = this;
        str2 = str;
        c01041.L$1 = str2;
        c01041.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01041, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        lnMTLProvider = this;
        Document document = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst = document.selectFirst("span.novel-name");
        if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null) {
            Element elementSelectFirst2 = document.selectFirst(".novel-name");
            strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
            if (strText == null) {
                return null;
            }
        }
        continuation2 = null;
        LnMTLProvider lnMTLProvider4 = lnMTLProvider;
        Element elementSelectFirst3 = document.selectFirst(".media-left img");
        if (elementSelectFirst3 == null || (strAttr = elementSelectFirst3.attr("src")) == null) {
            Element elementSelectFirst4 = document.selectFirst("img.img-rounded");
            strAttr = elementSelectFirst4 != null ? elementSelectFirst4.attr("src") : null;
        }
        strFixUrlNull = MainAPIKt.fixUrlNull(lnMTLProvider4, strAttr);
        Element elementSelectFirst5 = document.selectFirst(".description p");
        if (elementSelectFirst5 == null || (strText2 = elementSelectFirst5.text()) == null) {
            Element elementSelectFirst6 = document.selectFirst(".synopsis");
            strText2 = elementSelectFirst6 != null ? elementSelectFirst6.text() : null;
        }
        c01041.L$0 = lnMTLProvider;
        c01041.L$1 = str2;
        c01041.L$2 = strText;
        c01041.L$3 = strFixUrlNull;
        c01041.L$4 = strText2;
        c01041.label = 2;
        Object chapters = lnMTLProvider.getChapters(document, c01041);
        if (chapters == obj2) {
            return obj2;
        }
        String str8 = strText2;
        str3 = str2;
        objNewStreamResponse$default = chapters;
        str4 = str8;
        listEmptyList = (List) objNewStreamResponse$default;
        LnMTLProvider lnMTLProvider5 = lnMTLProvider;
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        AnonymousClass2 anonymousClass3 = new AnonymousClass2(strFixUrlNull, str4, continuation2);
        c01041.L$0 = continuation2;
        c01041.L$1 = continuation2;
        c01041.L$2 = continuation2;
        c01041.L$3 = continuation2;
        c01041.L$4 = continuation2;
        c01041.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lnMTLProvider5, strText, str3, listEmptyList, false, anonymousClass3, c01041, 8, null);
        if (objNewStreamResponse$default == obj2) {
            return obj2;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LnMTLProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LnMTLProvider$load$2", f = "LnMTLProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $cover;
        final /* synthetic */ String $novelSynopsis;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$novelSynopsis = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$cover, this.$novelSynopsis, continuation);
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
            streamResponse.setSynopsis(this.$novelSynopsis);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01051 c01051;
        if (continuation instanceof C01051) {
            c01051 = (C01051) continuation;
            if ((c01051.label & Integer.MIN_VALUE) != 0) {
                c01051.label -= Integer.MIN_VALUE;
            } else {
                c01051 = new C01051(continuation);
            }
        } else {
            c01051 = new C01051(continuation);
        }
        Object obj = c01051.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01051.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01051.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01051, 4094, null);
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
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("sentence.translated");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        return CollectionsKt.joinToString$default(elementsSelect, "<br>", null, null, 0, null, new Function1<Element, CharSequence>() { // from class: com.lagradost.quicknovel.providers.LnMTLProvider.loadHtml.2
            @Override // kotlin.jvm.functions.Function1
            public final CharSequence invoke(Element element) {
                String strHtml = element.html();
                Intrinsics.checkNotNullExpressionValue(strHtml, "html(...)");
                return strHtml;
            }
        }, 30, null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01091 c01091;
        LnMTLProvider lnMTLProvider;
        if (continuation instanceof C01091) {
            c01091 = (C01091) continuation;
            if ((c01091.label & Integer.MIN_VALUE) != 0) {
                c01091.label -= Integer.MIN_VALUE;
            } else {
                c01091 = new C01091(continuation);
            }
        } else {
            c01091 = new C01091(continuation);
        }
        Object obj = c01091.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01091.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            c01091.L$0 = this;
            c01091.L$1 = str;
            c01091.label = 1;
            if (prefetchAllNovels(c01091) == coroutine_suspended) {
                return coroutine_suspended;
            }
            lnMTLProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str = (String) c01091.L$1;
            lnMTLProvider = (LnMTLProvider) c01091.L$0;
            ResultKt.throwOnFailure(obj);
        }
        NovelInfo[] novelInfoArr = lnMTLProvider.allNovels;
        ArrayList arrayList = new ArrayList();
        for (NovelInfo novelInfo : novelInfoArr) {
            if (StringsKt.contains((CharSequence) novelInfo.getName(), (CharSequence) str, true)) {
                arrayList.add(novelInfo);
            }
        }
        ArrayList<NovelInfo> arrayList2 = arrayList;
        ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList2, 10));
        for (final NovelInfo novelInfo2 : arrayList2) {
            arrayList3.add(MainAPIKt.newSearchResponse$default(lnMTLProvider, novelInfo2.getName(), novelInfo2.getUrl(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LnMTLProvider$search$3$1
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
                    newSearchResponse.setPosterUrl(StringsKt.replace$default(novelInfo2.getImage(), "40.", "200.", false, 4, (Object) null));
                }
            }, 4, null));
        }
        return arrayList3;
    }

    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B)\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u000e\b\u0001\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\b\b\u0001\u0010\u0007\u001a\u00020\u0003¢\u0006\u0002\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J-\u0010\u0011\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\u000e\b\u0003\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\b\b\u0003\u0010\u0007\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0018"}, d2 = {"Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;", "", "lastPage", "", "data", "", "Lcom/lagradost/quicknovel/providers/LnMTLProvider$LNMTLChapterData;", "total", "(ILjava/util/List;I)V", "getData", "()Ljava/util/List;", "getLastPage", "()I", "getTotal", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class VolChapterResponse {
        private final List<LNMTLChapterData> data;
        private final int lastPage;
        private final int total;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ VolChapterResponse copy$default(VolChapterResponse volChapterResponse, int i, List list, int i2, int i3, Object obj) {
            if ((i3 & 1) != 0) {
                i = volChapterResponse.lastPage;
            }
            if ((i3 & 2) != 0) {
                list = volChapterResponse.data;
            }
            if ((i3 & 4) != 0) {
                i2 = volChapterResponse.total;
            }
            return volChapterResponse.copy(i, list, i2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getLastPage() {
            return this.lastPage;
        }

        public final List<LNMTLChapterData> component2() {
            return this.data;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getTotal() {
            return this.total;
        }

        public final VolChapterResponse copy(@JsonProperty("last_page") int lastPage, @JsonProperty("data") List<LNMTLChapterData> data, @JsonProperty("total") int total) {
            Intrinsics.checkNotNullParameter(data, "data");
            return new VolChapterResponse(lastPage, data, total);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof VolChapterResponse)) {
                return false;
            }
            VolChapterResponse volChapterResponse = (VolChapterResponse) other;
            return this.lastPage == volChapterResponse.lastPage && Intrinsics.areEqual(this.data, volChapterResponse.data) && this.total == volChapterResponse.total;
        }

        public int hashCode() {
            return (((Integer.hashCode(this.lastPage) * 31) + this.data.hashCode()) * 31) + Integer.hashCode(this.total);
        }

        public String toString() {
            return "VolChapterResponse(lastPage=" + this.lastPage + ", data=" + this.data + ", total=" + this.total + ")";
        }

        public VolChapterResponse(@JsonProperty("last_page") int i, @JsonProperty("data") List<LNMTLChapterData> data, @JsonProperty("total") int i2) {
            Intrinsics.checkNotNullParameter(data, "data");
            this.lastPage = i;
            this.data = data;
            this.total = i2;
        }

        public final int getLastPage() {
            return this.lastPage;
        }

        public final List<LNMTLChapterData> getData() {
            return this.data;
        }

        public final int getTotal() {
            return this.total;
        }
    }

    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B1\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J5\u0010\u0011\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\t¨\u0006\u0018"}, d2 = {"Lcom/lagradost/quicknovel/providers/LnMTLProvider$LNMTLChapterData;", "", "title", "", "slug", "createdAt", "url", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCreatedAt", "()Ljava/lang/String;", "getSlug", "getTitle", "getUrl", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class LNMTLChapterData {
        private final String createdAt;
        private final String slug;
        private final String title;
        private final String url;

        public static /* synthetic */ LNMTLChapterData copy$default(LNMTLChapterData lNMTLChapterData, String str, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = lNMTLChapterData.title;
            }
            if ((i & 2) != 0) {
                str2 = lNMTLChapterData.slug;
            }
            if ((i & 4) != 0) {
                str3 = lNMTLChapterData.createdAt;
            }
            if ((i & 8) != 0) {
                str4 = lNMTLChapterData.url;
            }
            return lNMTLChapterData.copy(str, str2, str3, str4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getCreatedAt() {
            return this.createdAt;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        public final LNMTLChapterData copy(@JsonProperty("title") String title, @JsonProperty("slug") String slug, @JsonProperty("created_at") String createdAt, @JsonProperty("site_url") String url) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(slug, "slug");
            return new LNMTLChapterData(title, slug, createdAt, url);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof LNMTLChapterData)) {
                return false;
            }
            LNMTLChapterData lNMTLChapterData = (LNMTLChapterData) other;
            return Intrinsics.areEqual(this.title, lNMTLChapterData.title) && Intrinsics.areEqual(this.slug, lNMTLChapterData.slug) && Intrinsics.areEqual(this.createdAt, lNMTLChapterData.createdAt) && Intrinsics.areEqual(this.url, lNMTLChapterData.url);
        }

        public int hashCode() {
            int iHashCode = ((this.title.hashCode() * 31) + this.slug.hashCode()) * 31;
            String str = this.createdAt;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.url;
            return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "LNMTLChapterData(title=" + this.title + ", slug=" + this.slug + ", createdAt=" + this.createdAt + ", url=" + this.url + ")";
        }

        public LNMTLChapterData(@JsonProperty("title") String title, @JsonProperty("slug") String slug, @JsonProperty("created_at") String str, @JsonProperty("site_url") String str2) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(slug, "slug");
            this.title = title;
            this.slug = slug;
            this.createdAt = str;
            this.url = str2;
        }

        public /* synthetic */ LNMTLChapterData(String str, String str2, String str3, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : str4);
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getCreatedAt() {
            return this.createdAt;
        }

        public final String getUrl() {
            return this.url;
        }
    }

    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B#\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J'\u0010\u000e\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00032\b\b\u0003\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0016"}, d2 = {"Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;", "", "id", "", "novelId", "number", "(JJJ)V", "getId", "()J", "getNovelId", "getNumber", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class Vol {
        private final long id;
        private final long novelId;
        private final long number;

        public static /* synthetic */ Vol copy$default(Vol vol, long j, long j2, long j3, int i, Object obj) {
            if ((i & 1) != 0) {
                j = vol.id;
            }
            long j4 = j;
            if ((i & 2) != 0) {
                j2 = vol.novelId;
            }
            long j5 = j2;
            if ((i & 4) != 0) {
                j3 = vol.number;
            }
            return vol.copy(j4, j5, j3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getNovelId() {
            return this.novelId;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getNumber() {
            return this.number;
        }

        public final Vol copy(@JsonProperty("id") long id, @JsonProperty("novel_id") long novelId, @JsonProperty("number") long number) {
            return new Vol(id, novelId, number);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Vol)) {
                return false;
            }
            Vol vol = (Vol) other;
            return this.id == vol.id && this.novelId == vol.novelId && this.number == vol.number;
        }

        public int hashCode() {
            return (((Long.hashCode(this.id) * 31) + Long.hashCode(this.novelId)) * 31) + Long.hashCode(this.number);
        }

        public String toString() {
            return "Vol(id=" + this.id + ", novelId=" + this.novelId + ", number=" + this.number + ")";
        }

        public Vol(@JsonProperty("id") long j, @JsonProperty("novel_id") long j2, @JsonProperty("number") long j3) {
            this.id = j;
            this.novelId = j2;
            this.number = j3;
        }

        public final long getId() {
            return this.id;
        }

        public final long getNovelId() {
            return this.novelId;
        }

        public final long getNumber() {
            return this.number;
        }
    }

    /* JADX INFO: compiled from: LnMTLProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B9\u0012\n\b\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0005\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0006\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0007\u001a\u00020\u0003¢\u0006\u0002\u0010\bJ\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J=\u0010\u0014\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00032\b\b\u0003\u0010\u0005\u001a\u00020\u00032\b\b\u0003\u0010\u0006\u001a\u00020\u00032\b\b\u0003\u0010\u0007\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\nR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\n¨\u0006\u001b"}, d2 = {"Lcom/lagradost/quicknovel/providers/LnMTLProvider$NovelInfo;", "", "id", "", "slug", "name", "image", "url", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getImage", "getName", "getSlug", "getUrl", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class NovelInfo {
        private final String id;
        private final String image;
        private final String name;
        private final String slug;
        private final String url;

        public static /* synthetic */ NovelInfo copy$default(NovelInfo novelInfo, String str, String str2, String str3, String str4, String str5, int i, Object obj) {
            if ((i & 1) != 0) {
                str = novelInfo.id;
            }
            if ((i & 2) != 0) {
                str2 = novelInfo.slug;
            }
            String str6 = str2;
            if ((i & 4) != 0) {
                str3 = novelInfo.name;
            }
            String str7 = str3;
            if ((i & 8) != 0) {
                str4 = novelInfo.image;
            }
            String str8 = str4;
            if ((i & 16) != 0) {
                str5 = novelInfo.url;
            }
            return novelInfo.copy(str, str6, str7, str8, str5);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getImage() {
            return this.image;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        public final NovelInfo copy(@JsonProperty("id") String id, @JsonProperty("slug") String slug, @JsonProperty("name") String name, @JsonProperty("image") String image, @JsonProperty("url") String url) {
            Intrinsics.checkNotNullParameter(slug, "slug");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(image, "image");
            Intrinsics.checkNotNullParameter(url, "url");
            return new NovelInfo(id, slug, name, image, url);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NovelInfo)) {
                return false;
            }
            NovelInfo novelInfo = (NovelInfo) other;
            return Intrinsics.areEqual(this.id, novelInfo.id) && Intrinsics.areEqual(this.slug, novelInfo.slug) && Intrinsics.areEqual(this.name, novelInfo.name) && Intrinsics.areEqual(this.image, novelInfo.image) && Intrinsics.areEqual(this.url, novelInfo.url);
        }

        public int hashCode() {
            String str = this.id;
            return ((((((((str == null ? 0 : str.hashCode()) * 31) + this.slug.hashCode()) * 31) + this.name.hashCode()) * 31) + this.image.hashCode()) * 31) + this.url.hashCode();
        }

        public String toString() {
            return "NovelInfo(id=" + this.id + ", slug=" + this.slug + ", name=" + this.name + ", image=" + this.image + ", url=" + this.url + ")";
        }

        public NovelInfo(@JsonProperty("id") String str, @JsonProperty("slug") String slug, @JsonProperty("name") String name, @JsonProperty("image") String image, @JsonProperty("url") String url) {
            Intrinsics.checkNotNullParameter(slug, "slug");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(image, "image");
            Intrinsics.checkNotNullParameter(url, "url");
            this.id = str;
            this.slug = slug;
            this.name = name;
            this.image = image;
            this.url = url;
        }

        public final String getId() {
            return this.id;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getName() {
            return this.name;
        }

        public final String getImage() {
            return this.image;
        }

        public final String getUrl() {
            return this.url;
        }
    }
}
