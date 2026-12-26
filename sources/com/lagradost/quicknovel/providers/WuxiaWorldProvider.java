package com.lagradost.quicknovel.providers;

import android.util.Log;
import androidx.appcompat.app.AppCompatDelegate;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.JsonPointer;
import com.fasterxml.jackson.databind.DeserializationFeature;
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
import com.lagradost.quicknovel.common.R;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.net.URLEncoder;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.zip.GZIPInputStream;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.ByteCompanionObject;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import okhttp3.MediaType;
import okhttp3.RequestBody;
import org.jsoup.helper.HttpConnection;

/* JADX INFO: compiled from: WuxiaWorldProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\\\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u0012\n\u0002\b\u0006\u0018\u00002\u00020\u0001:\u00041234B\u0005¢\u0006\u0002\u0010\u0002J\u0014\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\b0\u0007H\u0082@¢\u0006\u0002\u0010\u001fJ\u0018\u0010 \u001a\u0004\u0018\u00010!2\u0006\u0010\"\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010#J\u0018\u0010$\u001a\u0004\u0018\u00010\u00042\u0006\u0010\"\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010#J4\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u000e2\b\u0010(\u001a\u0004\u0018\u00010\u00042\b\u0010)\u001a\u0004\u0018\u00010\u00042\b\u0010*\u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u0010+J\u001c\u0010,\u001a\b\u0012\u0004\u0012\u00020\b0\u00072\u0006\u0010-\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010#J\u0010\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020/H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u00020\nX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0014\u0010\r\u001a\u00020\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0016\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0013R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001aX\u0082D¢\u0006\u0002\n\u0000¨\u00065"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "TAG", "", "apiPrefix", "cachedNovels", "", "Lcom/lagradost/quicknovel/SearchResponse;", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "name", "getName", "novelCacheFetchedAt", "", "novelCacheMutex", "Lkotlinx/coroutines/sync/Mutex;", "novelCacheTtlMs", "getCachedNovelList", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "unframe", "", "data", "ProtoReader", "ProtoWriter", "WuxiaSearchItem", "WuxiaSearchResponse", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class WuxiaWorldProvider extends MainAPI {
    private List<SearchResponse> cachedNovels;
    private long novelCacheFetchedAt;
    private final String name = "Wuxia World";
    private final String mainUrl = "https://www.wuxiaworld.com";
    private final String apiPrefix = "https://api2.wuxiaworld.com/wuxiaworld.api.v2.";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.wuxiaworld;
    private final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
    private final String TAG = "WuxiaWorldProvider";
    private final Mutex novelCacheMutex = MutexKt.Mutex$default(false, 1, null);
    private final long novelCacheTtlMs = 3600000;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaWorldProvider$getCachedNovelList$1, reason: invalid class name */
    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider", f = "WuxiaWorldProvider.kt", i = {0, 0, 1, 2, 2, 2}, l = {320, 43, 334}, m = "getCachedNovelList", n = {"this", "$this$withLock_u24default$iv", "this", "this", "novels", "$this$withLock_u24default$iv"}, s = {"L$0", "L$1", "L$0", "L$0", "L$1", "L$2"})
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
            return WuxiaWorldProvider.this.getCachedNovelList(this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaWorldProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider", f = "WuxiaWorldProvider.kt", i = {0, 0, 0, 1, 1, 1, 1, 1}, l = {95, AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY, 134}, m = "load", n = {"this", "url", "slug", "this", "url", "slug", "novelNode", "name"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4"})
    static final class C02531 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C02531(Continuation<? super C02531> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaWorldProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaWorldProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider", f = "WuxiaWorldProvider.kt", i = {0}, l = {158}, m = "loadHtml", n = {"this"}, s = {"L$0"})
    static final class C02541 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02541(Continuation<? super C02541> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaWorldProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaWorldProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider", f = "WuxiaWorldProvider.kt", i = {}, l = {74}, m = "loadMainPage", n = {}, s = {})
    static final class C02551 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02551(Continuation<? super C02551> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaWorldProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaWorldProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider", f = "WuxiaWorldProvider.kt", i = {0}, l = {79}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C02561 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02561(Continuation<? super C02561> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaWorldProvider.this.search(null, this);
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

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:37:0x010a A[LOOP:0: B:35:0x0104->B:37:0x010a, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:40:0x0158 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:41:0x0159  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object getCachedNovelList(Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Mutex mutex;
        WuxiaWorldProvider wuxiaWorldProvider;
        Object obj;
        WuxiaWorldProvider wuxiaWorldProvider2;
        ArrayList arrayList;
        ArrayList arrayList2;
        Mutex mutex2;
        Object obj2;
        List<SearchResponse> list;
        WuxiaWorldProvider wuxiaWorldProvider3;
        Mutex mutex3;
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
        Object obj3 = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj3);
                mutex = this.novelCacheMutex;
                anonymousClass1.L$0 = this;
                anonymousClass1.L$1 = mutex;
                anonymousClass1.label = 1;
                if (mutex.lock(null, anonymousClass1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                wuxiaWorldProvider = this;
            } else {
                if (i == 1) {
                    mutex = (Mutex) anonymousClass1.L$1;
                    WuxiaWorldProvider wuxiaWorldProvider4 = (WuxiaWorldProvider) anonymousClass1.L$0;
                    ResultKt.throwOnFailure(obj3);
                    wuxiaWorldProvider = wuxiaWorldProvider4;
                } else if (i == 2) {
                    wuxiaWorldProvider2 = (WuxiaWorldProvider) anonymousClass1.L$0;
                    ResultKt.throwOnFailure(obj3);
                    obj = coroutine_suspended;
                    List<WuxiaSearchItem> items = ((WuxiaSearchResponse) wuxiaWorldProvider2.mapper.readValue(((NiceResponse) obj3).getText(), WuxiaSearchResponse.class)).getItems();
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(items, 10));
                    for (final WuxiaSearchItem wuxiaSearchItem : items) {
                        arrayList.add(MainAPIKt.newSearchResponse$default(wuxiaWorldProvider2, wuxiaSearchItem.getName(), "novel/" + wuxiaSearchItem.getSlug() + "/", false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WuxiaWorldProvider$getCachedNovelList$novels$1$1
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
                                newSearchResponse.setPosterUrl(wuxiaSearchItem.getCoverUrl());
                            }
                        }, 4, null));
                    }
                    arrayList2 = arrayList;
                    mutex2 = wuxiaWorldProvider2.novelCacheMutex;
                    anonymousClass1.L$0 = wuxiaWorldProvider2;
                    anonymousClass1.L$1 = arrayList2;
                    anonymousClass1.L$2 = mutex2;
                    anonymousClass1.label = 3;
                    obj2 = null;
                    if (mutex2.lock(null, anonymousClass1) == obj) {
                        return obj;
                    }
                    list = arrayList2;
                    wuxiaWorldProvider3 = wuxiaWorldProvider2;
                    mutex3 = mutex2;
                } else {
                    if (i != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    mutex3 = (Mutex) anonymousClass1.L$2;
                    list = (List) anonymousClass1.L$1;
                    wuxiaWorldProvider3 = (WuxiaWorldProvider) anonymousClass1.L$0;
                    ResultKt.throwOnFailure(obj3);
                    obj2 = null;
                }
                try {
                    wuxiaWorldProvider3.cachedNovels = list;
                    wuxiaWorldProvider3.novelCacheFetchedAt = System.currentTimeMillis();
                    Unit unit = Unit.INSTANCE;
                    return list;
                } finally {
                    mutex3.unlock(obj2);
                }
            }
            List<SearchResponse> list2 = wuxiaWorldProvider.cachedNovels;
            if (list2 == null || System.currentTimeMillis() - wuxiaWorldProvider.novelCacheFetchedAt >= wuxiaWorldProvider.novelCacheTtlMs) {
                Unit unit2 = Unit.INSTANCE;
                mutex.unlock(null);
                String str = wuxiaWorldProvider.getMainUrl() + "/api/novels";
                Requests app = MainActivity.INSTANCE.getApp();
                anonymousClass1.L$0 = wuxiaWorldProvider;
                anonymousClass1.L$1 = null;
                anonymousClass1.label = 2;
                Object obj4 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                obj = coroutine_suspended;
                if (obj4 == obj) {
                    return obj;
                }
                wuxiaWorldProvider2 = wuxiaWorldProvider;
                obj3 = obj4;
                List<WuxiaSearchItem> items2 = ((WuxiaSearchResponse) wuxiaWorldProvider2.mapper.readValue(((NiceResponse) obj3).getText(), WuxiaSearchResponse.class)).getItems();
                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(items2, 10));
                while (r0.hasNext()) {
                    arrayList.add(MainAPIKt.newSearchResponse$default(wuxiaWorldProvider2, wuxiaSearchItem.getName(), "novel/" + wuxiaSearchItem.getSlug() + "/", false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WuxiaWorldProvider$getCachedNovelList$novels$1$1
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
                            newSearchResponse.setPosterUrl(wuxiaSearchItem.getCoverUrl());
                        }
                    }, 4, null));
                }
                arrayList2 = arrayList;
                mutex2 = wuxiaWorldProvider2.novelCacheMutex;
                anonymousClass1.L$0 = wuxiaWorldProvider2;
                anonymousClass1.L$1 = arrayList2;
                anonymousClass1.L$2 = mutex2;
                anonymousClass1.label = 3;
                obj2 = null;
                if (mutex2.lock(null, anonymousClass1) == obj) {
                    return obj;
                }
                list = arrayList2;
                wuxiaWorldProvider3 = wuxiaWorldProvider2;
                mutex3 = mutex2;
                wuxiaWorldProvider3.cachedNovels = list;
                wuxiaWorldProvider3.novelCacheFetchedAt = System.currentTimeMillis();
                Unit unit3 = Unit.INSTANCE;
                return list;
            }
            mutex.unlock(null);
            return list2;
        } catch (Throwable th) {
            mutex.unlock(null);
            throw th;
        }
    }

    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B%\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J)\u0010\u000e\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00032\n\b\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;", "", "name", "", "slug", "coverUrl", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCoverUrl", "()Ljava/lang/String;", "getName", "getSlug", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WuxiaSearchItem {
        private final String coverUrl;
        private final String name;
        private final String slug;

        public static /* synthetic */ WuxiaSearchItem copy$default(WuxiaSearchItem wuxiaSearchItem, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wuxiaSearchItem.name;
            }
            if ((i & 2) != 0) {
                str2 = wuxiaSearchItem.slug;
            }
            if ((i & 4) != 0) {
                str3 = wuxiaSearchItem.coverUrl;
            }
            return wuxiaSearchItem.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getCoverUrl() {
            return this.coverUrl;
        }

        public final WuxiaSearchItem copy(@JsonProperty("name") String name, @JsonProperty("slug") String slug, @JsonProperty("coverUrl") String coverUrl) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(slug, "slug");
            return new WuxiaSearchItem(name, slug, coverUrl);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WuxiaSearchItem)) {
                return false;
            }
            WuxiaSearchItem wuxiaSearchItem = (WuxiaSearchItem) other;
            return Intrinsics.areEqual(this.name, wuxiaSearchItem.name) && Intrinsics.areEqual(this.slug, wuxiaSearchItem.slug) && Intrinsics.areEqual(this.coverUrl, wuxiaSearchItem.coverUrl);
        }

        public int hashCode() {
            int iHashCode = ((this.name.hashCode() * 31) + this.slug.hashCode()) * 31;
            String str = this.coverUrl;
            return iHashCode + (str == null ? 0 : str.hashCode());
        }

        public String toString() {
            return "WuxiaSearchItem(name=" + this.name + ", slug=" + this.slug + ", coverUrl=" + this.coverUrl + ")";
        }

        public WuxiaSearchItem(@JsonProperty("name") String name, @JsonProperty("slug") String slug, @JsonProperty("coverUrl") String str) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(slug, "slug");
            this.name = name;
            this.slug = slug;
            this.coverUrl = str;
        }

        public final String getName() {
            return this.name;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getCoverUrl() {
            return this.coverUrl;
        }
    }

    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\b\u0001\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0002\u0010\u0005J\u000f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\b\u0003\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;", "", "items", "", "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;", "(Ljava/util/List;)V", "getItems", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class WuxiaSearchResponse {
        private final List<WuxiaSearchItem> items;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WuxiaSearchResponse copy$default(WuxiaSearchResponse wuxiaSearchResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wuxiaSearchResponse.items;
            }
            return wuxiaSearchResponse.copy(list);
        }

        public final List<WuxiaSearchItem> component1() {
            return this.items;
        }

        public final WuxiaSearchResponse copy(@JsonProperty("items") List<WuxiaSearchItem> items) {
            Intrinsics.checkNotNullParameter(items, "items");
            return new WuxiaSearchResponse(items);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WuxiaSearchResponse) && Intrinsics.areEqual(this.items, ((WuxiaSearchResponse) other).items);
        }

        public int hashCode() {
            return this.items.hashCode();
        }

        public String toString() {
            return "WuxiaSearchResponse(items=" + this.items + ")";
        }

        public WuxiaSearchResponse(@JsonProperty("items") List<WuxiaSearchItem> items) {
            Intrinsics.checkNotNullParameter(items, "items");
            this.items = items;
        }

        public final List<WuxiaSearchItem> getItems() {
            return this.items;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C02551 c02551;
        String str4;
        if (continuation instanceof C02551) {
            c02551 = (C02551) continuation;
            if ((c02551.label & Integer.MIN_VALUE) != 0) {
                c02551.label -= Integer.MIN_VALUE;
            } else {
                c02551 = new C02551(continuation);
            }
        } else {
            c02551 = new C02551(continuation);
        }
        Object obj = c02551.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02551.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = getMainUrl() + "/api/novels";
            c02551.L$0 = str5;
            c02551.label = 1;
            Object cachedNovelList = getCachedNovelList(c02551);
            if (cachedNovelList == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = cachedNovelList;
            str4 = str5;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c02551.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return new HeadMainPageResponse(str4, (List) obj);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C02561 c02561;
        WuxiaWorldProvider wuxiaWorldProvider;
        if (continuation instanceof C02561) {
            c02561 = (C02561) continuation;
            if ((c02561.label & Integer.MIN_VALUE) != 0) {
                c02561.label -= Integer.MIN_VALUE;
            } else {
                c02561 = new C02561(continuation);
            }
        } else {
            c02561 = new C02561(continuation);
        }
        Object obj = c02561.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02561.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/api/novels/search?query=" + URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            c02561.L$0 = this;
            c02561.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c02561, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            wuxiaWorldProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            wuxiaWorldProvider = (WuxiaWorldProvider) c02561.L$0;
            ResultKt.throwOnFailure(obj);
        }
        List<WuxiaSearchItem> items = ((WuxiaSearchResponse) wuxiaWorldProvider.mapper.readValue(((NiceResponse) obj).getText(), WuxiaSearchResponse.class)).getItems();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(items, 10));
        for (final WuxiaSearchItem wuxiaSearchItem : items) {
            arrayList.add(MainAPIKt.newSearchResponse$default(wuxiaWorldProvider, wuxiaSearchItem.getName(), "novel/" + wuxiaSearchItem.getSlug() + "/", false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WuxiaWorldProvider$search$2$1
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
                    newSearchResponse.setPosterUrl(wuxiaSearchItem.getCoverUrl());
                }
            }, 4, null));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0227  */
    /* JADX WARN: Code duplicated, block: B:37:0x022a  */
    /* JADX WARN: Code duplicated, block: B:41:0x0272 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:42:0x0273  */
    /* JADX WARN: Code duplicated, block: B:44:0x0275  */
    /* JADX WARN: Code duplicated, block: B:47:0x028a  */
    /* JADX WARN: Code duplicated, block: B:48:0x028d  */
    /* JADX WARN: Code duplicated, block: B:51:0x0291  */
    /* JADX WARN: Code duplicated, block: B:53:0x029f  */
    /* JADX WARN: Code duplicated, block: B:54:0x02a2  */
    /* JADX WARN: Code duplicated, block: B:57:0x02aa  */
    /* JADX WARN: Code duplicated, block: B:59:0x022d A[EDGE_INSN: B:59:0x022d->B:39:0x022d BREAK  A[LOOP:0: B:34:0x021f->B:62:?], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:64:0x02ac A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C02531 c02531;
        WuxiaWorldProvider wuxiaWorldProvider;
        String str2;
        Object obj;
        Object objPost$default;
        String str3;
        String str4;
        ProtoReader protoReader;
        WuxiaWorldProvider wuxiaWorldProvider2;
        String str5;
        ArrayList arrayList;
        ProtoReader protoReader2;
        int i;
        Object fieldNext;
        byte[] bArr;
        Object objNewStreamResponse$default;
        ProtoReader protoReader3;
        Object fieldNext2;
        byte[] bArr2;
        String string;
        String str6;
        String string2;
        String str7 = str;
        if (continuation instanceof C02531) {
            c02531 = (C02531) continuation;
            if ((c02531.label & Integer.MIN_VALUE) != 0) {
                c02531.label -= Integer.MIN_VALUE;
            } else {
                c02531 = new C02531(continuation);
            }
        } else {
            c02531 = new C02531(continuation);
        }
        Object obj2 = c02531.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02531.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj2);
            String strSubstringAfterLast$default = StringsKt.substringAfterLast$default(StringsKt.trimEnd(str7, JsonPointer.SEPARATOR), JsonPointer.SEPARATOR, (String) null, 2, (Object) null);
            Log.d(this.TAG, "Loading novel with slug: " + strSubstringAfterLast$default + " from url: " + str7);
            byte[] grpcFrame = new ProtoWriter().writeString(2, strSubstringAfterLast$default).toGrpcFrame();
            Requests app = MainActivity.INSTANCE.getApp();
            String str8 = this.apiPrefix + "Novels/GetNovel";
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to(HttpConnection.CONTENT_TYPE, "application/grpc-web+proto"));
            RequestBody requestBodyCreate$default = RequestBody.Companion.create$default(RequestBody.INSTANCE, grpcFrame, MediaType.INSTANCE.parse("application/grpc-web+proto"), 0, 0, 6, (Object) null);
            c02531.L$0 = this;
            c02531.L$1 = str7;
            c02531.L$2 = strSubstringAfterLast$default;
            c02531.label = 1;
            Object objPost$default2 = Requests.post$default(app, str8, mapMapOf, null, null, null, null, null, null, requestBodyCreate$default, false, 0, null, 0L, null, false, null, c02531, 65276, null);
            if (objPost$default2 == coroutine_suspended) {
                coroutine_suspended = coroutine_suspended;
                return coroutine_suspended;
            }
            coroutine_suspended = coroutine_suspended;
            wuxiaWorldProvider = this;
            str2 = strSubstringAfterLast$default;
            obj2 = objPost$default2;
        } else {
            if (i2 == 1) {
                String str9 = (String) c02531.L$2;
                String str10 = (String) c02531.L$1;
                WuxiaWorldProvider wuxiaWorldProvider3 = (WuxiaWorldProvider) c02531.L$0;
                ResultKt.throwOnFailure(obj2);
                wuxiaWorldProvider = wuxiaWorldProvider3;
                str2 = str9;
                str7 = str10;
            } else {
                if (i2 != 2) {
                    if (i2 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj2);
                    return obj2;
                }
                String str11 = (String) c02531.L$4;
                ProtoReader protoReader4 = (ProtoReader) c02531.L$3;
                String str12 = (String) c02531.L$2;
                String str13 = (String) c02531.L$1;
                WuxiaWorldProvider wuxiaWorldProvider4 = (WuxiaWorldProvider) c02531.L$0;
                ResultKt.throwOnFailure(obj2);
                wuxiaWorldProvider2 = wuxiaWorldProvider4;
                str3 = str13;
                str5 = str12;
                str4 = str11;
                protoReader = protoReader4;
                objPost$default = obj2;
                obj = coroutine_suspended;
            }
            byte[] bArrBytes = ((NiceResponse) objPost$default).getBody().bytes();
            arrayList = new ArrayList();
            protoReader2 = new ProtoReader(wuxiaWorldProvider2.unframe(bArrBytes));
            i = 1;
            while (true) {
                fieldNext = protoReader2.readFieldNext(i);
                if (fieldNext instanceof byte[]) {
                    bArr = (byte[]) fieldNext;
                } else {
                    bArr = null;
                }
                if (bArr == null) {
                    break;
                }
                new ProtoReader(bArr);
                protoReader3 = new ProtoReader(bArr);
                while (true) {
                    fieldNext2 = protoReader3.readFieldNext(6);
                    if (fieldNext2 instanceof byte[]) {
                        bArr2 = (byte[]) fieldNext2;
                    } else {
                        bArr2 = null;
                    }
                    if (bArr2 == null) {
                        break;
                    }
                    ProtoReader protoReader5 = new ProtoReader(bArr2);
                    string = protoReader5.readString(2);
                    if (string == null) {
                        str6 = "";
                    } else {
                        str6 = string;
                    }
                    string2 = protoReader5.readString(3);
                    if (string2 == null) {
                        string2 = "";
                    }
                    arrayList.add(MainAPIKt.newChapterData$default(wuxiaWorldProvider2, str6, "novel/" + str5 + "/" + string2, false, null, 12, null));
                    i = 1;
                }
            }
            Log.d(wuxiaWorldProvider2.TAG, "Found " + arrayList.size() + " chapters");
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(protoReader, null);
            c02531.L$0 = null;
            c02531.L$1 = null;
            c02531.L$2 = null;
            c02531.L$3 = null;
            c02531.L$4 = null;
            c02531.label = 3;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(wuxiaWorldProvider2, str4, str3, arrayList, false, anonymousClass2, c02531, 8, null);
            if (objNewStreamResponse$default == obj) {
                return obj;
            }
            return objNewStreamResponse$default;
        }
        ProtoReader message = new ProtoReader(wuxiaWorldProvider.unframe(((NiceResponse) obj2).getBody().bytes())).readMessage(1);
        if (message == null) {
            return null;
        }
        String string3 = message.readString(2);
        if (string3 == null) {
            string3 = "Untitled";
        }
        String str14 = string3;
        int i3 = message.readInt(1);
        Log.d(wuxiaWorldProvider.TAG, "Found name: " + str14 + ", novelId: " + i3);
        byte[] grpcFrame2 = new ProtoWriter().writeInt(1, i3).toGrpcFrame();
        Requests app2 = MainActivity.INSTANCE.getApp();
        String str15 = wuxiaWorldProvider.apiPrefix + "Chapters/GetChapterList";
        Map mapMapOf2 = MapsKt.mapOf(TuplesKt.to(HttpConnection.CONTENT_TYPE, "application/grpc-web+proto"));
        RequestBody requestBodyCreate$default2 = RequestBody.Companion.create$default(RequestBody.INSTANCE, grpcFrame2, MediaType.INSTANCE.parse("application/grpc-web+proto"), 0, 0, 6, (Object) null);
        c02531.L$0 = wuxiaWorldProvider;
        c02531.L$1 = str7;
        c02531.L$2 = str2;
        c02531.L$3 = message;
        c02531.L$4 = str14;
        c02531.label = 2;
        WuxiaWorldProvider wuxiaWorldProvider5 = wuxiaWorldProvider;
        String str16 = str2;
        obj = coroutine_suspended;
        objPost$default = Requests.post$default(app2, str15, mapMapOf2, null, null, null, null, null, null, requestBodyCreate$default2, false, 0, null, 0L, null, false, null, c02531, 65276, null);
        if (objPost$default == obj) {
            return obj;
        }
        str3 = str7;
        str4 = str14;
        protoReader = message;
        wuxiaWorldProvider2 = wuxiaWorldProvider5;
        str5 = str16;
        byte[] bArrBytes2 = ((NiceResponse) objPost$default).getBody().bytes();
        arrayList = new ArrayList();
        protoReader2 = new ProtoReader(wuxiaWorldProvider2.unframe(bArrBytes2));
        i = 1;
        while (true) {
            fieldNext = protoReader2.readFieldNext(i);
            if (fieldNext instanceof byte[]) {
                bArr = (byte[]) fieldNext;
            } else {
                bArr = null;
            }
            if (bArr == null) {
                break;
                break;
            }
            new ProtoReader(bArr);
            protoReader3 = new ProtoReader(bArr);
            while (true) {
                fieldNext2 = protoReader3.readFieldNext(6);
                if (fieldNext2 instanceof byte[]) {
                    bArr2 = (byte[]) fieldNext2;
                } else {
                    bArr2 = null;
                }
                if (bArr2 == null) {
                    break;
                }
                ProtoReader protoReader6 = new ProtoReader(bArr2);
                string = protoReader6.readString(2);
                if (string == null) {
                    str6 = "";
                } else {
                    str6 = string;
                }
                string2 = protoReader6.readString(3);
                if (string2 == null) {
                    string2 = "";
                }
                arrayList.add(MainAPIKt.newChapterData$default(wuxiaWorldProvider2, str6, "novel/" + str5 + "/" + string2, false, null, 12, null));
                i = 1;
            }
        }
        Log.d(wuxiaWorldProvider2.TAG, "Found " + arrayList.size() + " chapters");
        AnonymousClass2 anonymousClass3 = new AnonymousClass2(protoReader, null);
        c02531.L$0 = null;
        c02531.L$1 = null;
        c02531.L$2 = null;
        c02531.L$3 = null;
        c02531.L$4 = null;
        c02531.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(wuxiaWorldProvider2, str4, str3, arrayList, false, anonymousClass3, c02531, 8, null);
        if (objNewStreamResponse$default == obj) {
            return obj;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaWorldProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider$load$2", f = "WuxiaWorldProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ ProtoReader $novelNode;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(ProtoReader protoReader, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$novelNode = protoReader;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$novelNode, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            String string;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            ProtoReader message = this.$novelNode.readMessage(10);
            ReleaseStatus releaseStatus = null;
            streamResponse.setPosterUrl(message != null ? message.readString(1) : null);
            ProtoReader message2 = this.$novelNode.readMessage(9);
            if (message2 == null || (string = message2.readString(1)) == null) {
                ProtoReader message3 = this.$novelNode.readMessage(8);
                string = message3 != null ? message3.readString(1) : null;
            }
            streamResponse.setSynopsis(string);
            ProtoReader message4 = this.$novelNode.readMessage(13);
            streamResponse.setAuthor(message4 != null ? message4.readString(1) : null);
            int i = this.$novelNode.readInt(4);
            if (i == 0) {
                releaseStatus = ReleaseStatus.Completed;
            } else if (i == 1) {
                releaseStatus = ReleaseStatus.Ongoing;
            } else if (i == 2) {
                releaseStatus = ReleaseStatus.Paused;
            }
            streamResponse.setStatus(releaseStatus);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C02541 c02541;
        String str2;
        WuxiaWorldProvider wuxiaWorldProvider;
        ProtoReader message;
        if (continuation instanceof C02541) {
            c02541 = (C02541) continuation;
            if ((c02541.label & Integer.MIN_VALUE) != 0) {
                c02541.label -= Integer.MIN_VALUE;
            } else {
                c02541 = new C02541(continuation);
            }
        } else {
            c02541 = new C02541(continuation);
        }
        Object objPost$default = c02541.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02541.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objPost$default);
            List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.trim(str, JsonPointer.SEPARATOR), new String[]{"/"}, false, 0, 6, (Object) null);
            String str3 = (String) CollectionsKt.getOrNull(listSplit$default, listSplit$default.indexOf("novel") + 1);
            if (str3 == null || (str2 = (String) CollectionsKt.getOrNull(listSplit$default, CollectionsKt.getLastIndex(listSplit$default))) == null) {
                return null;
            }
            ProtoWriter protoWriterWriteString = new ProtoWriter().writeString(1, str3).writeString(2, str2);
            ProtoWriter protoWriter = new ProtoWriter();
            byte[] byteArray = protoWriterWriteString.toByteArray();
            Intrinsics.checkNotNullExpressionValue(byteArray, "toByteArray(...)");
            ProtoWriter protoWriterWriteMessage = protoWriter.writeMessage(2, byteArray);
            ProtoWriter protoWriter2 = new ProtoWriter();
            byte[] byteArray2 = protoWriterWriteMessage.toByteArray();
            Intrinsics.checkNotNullExpressionValue(byteArray2, "toByteArray(...)");
            byte[] grpcFrame = protoWriter2.writeMessage(1, byteArray2).toGrpcFrame();
            Requests app = MainActivity.INSTANCE.getApp();
            String str4 = this.apiPrefix + "Chapters/GetChapter";
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to(HttpConnection.CONTENT_TYPE, "application/grpc-web+proto"));
            RequestBody requestBodyCreate$default = RequestBody.Companion.create$default(RequestBody.INSTANCE, grpcFrame, MediaType.INSTANCE.parse("application/grpc-web+proto"), 0, 0, 6, (Object) null);
            c02541.L$0 = this;
            c02541.label = 1;
            objPost$default = Requests.post$default(app, str4, mapMapOf, null, null, null, null, null, null, requestBodyCreate$default, false, 0, null, 0L, null, false, null, c02541, 65276, null);
            if (objPost$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            wuxiaWorldProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            wuxiaWorldProvider = (WuxiaWorldProvider) c02541.L$0;
            ResultKt.throwOnFailure(objPost$default);
        }
        ProtoReader message2 = new ProtoReader(wuxiaWorldProvider.unframe(((NiceResponse) objPost$default).getBody().bytes())).readMessage(1);
        if (message2 == null || (message = message2.readMessage(5)) == null) {
            return null;
        }
        return message.readString(1);
    }

    private final byte[] unframe(byte[] data) {
        if (data.length < 5) {
            return data;
        }
        byte b = data[0];
        int length = ByteBuffer.wrap(data, 1, 4).getInt() + 5;
        if (data.length < length) {
            length = data.length;
        }
        byte[] bArrCopyOfRange = ArraysKt.copyOfRange(data, 5, length);
        if (b != 1) {
            return bArrCopyOfRange;
        }
        try {
            return ByteStreamsKt.readBytes(new GZIPInputStream(new ByteArrayInputStream(bArrCopyOfRange)));
        } catch (Exception unused) {
            return bArrCopyOfRange;
        }
    }

    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\n \u0007*\u0004\u0018\u00010\u00060\u0006J\u0006\u0010\b\u001a\u00020\u0006J\u0016\u0010\t\u001a\u00020\u00002\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000bJ\u0016\u0010\r\u001a\u00020\u00002\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u0006J\u0016\u0010\u000f\u001a\u00020\u00002\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u0010J\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u000bH\u0002J\u0010\u0010\u0014\u001a\u00020\u00122\u0006\u0010\f\u001a\u00020\u0015H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0016"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;", "", "()V", "out", "Ljava/io/ByteArrayOutputStream;", "toByteArray", "", "kotlin.jvm.PlatformType", "toGrpcFrame", "writeInt", "tag", "", "value", "writeMessage", "payload", "writeString", "", "writeTag", "", "wireType", "writeVarint", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final class ProtoWriter {
        private final ByteArrayOutputStream out = new ByteArrayOutputStream();

        public final ProtoWriter writeInt(int tag, int value) {
            writeTag(tag, 0);
            writeVarint(value);
            return this;
        }

        public final ProtoWriter writeString(int tag, String value) {
            Intrinsics.checkNotNullParameter(value, "value");
            writeTag(tag, 2);
            byte[] bytes = value.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
            writeVarint(bytes.length);
            this.out.write(bytes);
            return this;
        }

        public final ProtoWriter writeMessage(int tag, byte[] payload) {
            Intrinsics.checkNotNullParameter(payload, "payload");
            writeTag(tag, 2);
            writeVarint(payload.length);
            this.out.write(payload);
            return this;
        }

        private final void writeTag(int tag, int wireType) {
            writeVarint((tag << 3) | wireType);
        }

        private final void writeVarint(long value) {
            while (((-128) & value) != 0) {
                this.out.write((int) ((127 & value) | 128));
                value >>>= 7;
            }
            this.out.write((int) value);
        }

        public final byte[] toByteArray() {
            return this.out.toByteArray();
        }

        public final byte[] toGrpcFrame() {
            byte[] byteArray = toByteArray();
            ByteBuffer byteBufferAllocate = ByteBuffer.allocate(byteArray.length + 5);
            byteBufferAllocate.put((byte) 0);
            byteBufferAllocate.putInt(byteArray.length);
            byteBufferAllocate.put(byteArray);
            byte[] bArrArray = byteBufferAllocate.array();
            Intrinsics.checkNotNullExpressionValue(bArrArray, "array(...)");
            return bArrArray;
        }
    }

    /* JADX INFO: compiled from: WuxiaWorldProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0010\u0010\t\u001a\u0004\u0018\u00010\u00012\u0006\u0010\n\u001a\u00020\bJ\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u00012\u0006\u0010\n\u001a\u00020\bJ\u000e\u0010\f\u001a\u00020\b2\u0006\u0010\n\u001a\u00020\bJ\u0010\u0010\r\u001a\u0004\u0018\u00010\u00002\u0006\u0010\n\u001a\u00020\bJ\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\n\u001a\u00020\bJ\b\u0010\u0010\u001a\u00020\u0011H\u0002J\u0012\u0010\u0012\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0013\u001a\u00020\bH\u0002R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;", "", "payload", "", "([B)V", "getPayload", "()[B", "pos", "", "readField", "targetTag", "readFieldNext", "readInt", "readMessage", "readString", "", "readVarint", "", "skipField", "wire", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final class ProtoReader {
        private final byte[] payload;
        private int pos;

        public ProtoReader(byte[] payload) {
            Intrinsics.checkNotNullParameter(payload, "payload");
            this.payload = payload;
        }

        public final byte[] getPayload() {
            return this.payload;
        }

        public final int readInt(int targetTag) {
            Object field = readField(targetTag);
            Long l = field instanceof Long ? (Long) field : null;
            if (l != null) {
                return (int) l.longValue();
            }
            return 0;
        }

        public final String readString(int targetTag) {
            Object field = readField(targetTag);
            byte[] bArr = field instanceof byte[] ? (byte[]) field : null;
            if (bArr == null) {
                return null;
            }
            return new String(bArr, Charsets.UTF_8);
        }

        public final ProtoReader readMessage(int targetTag) {
            Object field = readField(targetTag);
            byte[] bArr = field instanceof byte[] ? (byte[]) field : null;
            if (bArr == null) {
                return null;
            }
            return new ProtoReader(bArr);
        }

        public final Object readField(int targetTag) {
            this.pos = 0;
            return readFieldNext(targetTag);
        }

        public final Object readFieldNext(int targetTag) {
            while (this.pos < this.payload.length) {
                try {
                    long varint = readVarint();
                    int i = (int) (varint >> 3);
                    int i2 = (int) (varint & 7);
                    if (i == targetTag) {
                        if (i2 == 0) {
                            return Long.valueOf(readVarint());
                        }
                        if (i2 == 2) {
                            int varint2 = (int) readVarint();
                            int i3 = this.pos;
                            int i4 = i3 + varint2;
                            byte[] bArr = this.payload;
                            if (i4 > bArr.length) {
                                return null;
                            }
                            byte[] bArrCopyOfRange = ArraysKt.copyOfRange(bArr, i3, i3 + varint2);
                            this.pos += varint2;
                            return bArrCopyOfRange;
                        }
                        return skipField(i2);
                    }
                    skipField(i2);
                } catch (Exception unused) {
                }
            }
            return null;
        }

        private final long readVarint() {
            long j = 0;
            int i = 0;
            do {
                int i2 = this.pos;
                byte[] bArr = this.payload;
                if (i2 >= bArr.length) {
                    break;
                }
                this.pos = i2 + 1;
                byte b = bArr[i2];
                j |= ((long) (b & ByteCompanionObject.MAX_VALUE)) << i;
                if ((b & ByteCompanionObject.MIN_VALUE) == 0) {
                    break;
                }
                i += 7;
            } while (i <= 64);
            return j;
        }

        private final Object skipField(int wire) {
            if (wire == 0) {
                readVarint();
                return null;
            }
            if (wire == 1) {
                this.pos += 8;
                return null;
            }
            if (wire == 2) {
                this.pos += (int) readVarint();
                return null;
            }
            if (wire != 5) {
                return null;
            }
            this.pos += 4;
            return null;
        }
    }
}
