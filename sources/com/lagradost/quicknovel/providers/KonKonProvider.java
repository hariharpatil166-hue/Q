package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.ReleaseStatus;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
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
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;

/* JADX INFO: compiled from: KonKonProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\r\u0018\u00002\u00020\u0001:\u000b456789:;<=>B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\u001c\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u0012\u0010\u001c\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u001f\u001a\u00020 H\u0002J \u0010!\u001a\u0004\u0018\u00010\u001e2\u0006\u0010\"\u001a\u00020\u00042\u0006\u0010#\u001a\u00020\nH\u0082@¢\u0006\u0002\u0010$J\u0018\u0010%\u001a\u0004\u0018\u00010&2\u0006\u0010'\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010(J\u0018\u0010)\u001a\u0004\u0018\u00010\u00042\u0006\u0010'\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010(J4\u0010*\u001a\u00020+2\u0006\u0010#\u001a\u00020\n2\b\u0010,\u001a\u0004\u0018\u00010\u00042\b\u0010-\u001a\u0004\u0018\u00010\u00042\b\u0010.\u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u0010/J\u001c\u00100\u001a\b\u0012\u0004\u0012\u000202012\u0006\u00103\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010(R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u00020\u0006X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0014\u0010\t\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0014\u0010\r\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0014\u0010\u000f\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R#\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u00138BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0017\u0010\u0018\u001a\u0004\b\u0015\u0010\u0016R\u0014\u0010\u0019\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0011R\u000e\u0010\u001b\u001a\u00020\nX\u0082D¢\u0006\u0002\n\u0000¨\u0006?"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "api", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "pageSize", "getCoverUrl", "details", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;", "item", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;", "getNovelPage", "slug", "page", "(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "KonkonChapter", "KonkonChapterDetails", "KonkonChapterDetailsResponse", "KonkonDataListResponse", "KonkonGenre", "KonkonNovelDetails", "KonkonNovelDetailsResponse", "KonkonNovelItem", "KonkonPagination", "KonkonSearchResponse", "KonkonVolume", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class KonKonProvider extends MainAPI {
    private final String name = "Konkon";
    private final String mainUrl = "https://konkon.ink";
    private final int iconId = R.drawable.icon_konkon;
    private final int iconBackgroundId = R.color.white;
    private final boolean hasMainPage = true;
    private final String api = "https://api-k.konkon.ink";
    private final int pageSize = 20;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.KonKonProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KonKonProvider$getNovelPage$1, reason: invalid class name */
    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KonKonProvider", f = "KonKonProvider.kt", i = {0}, l = {173}, m = "getNovelPage", n = {"this"}, s = {"L$0"})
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
            return KonKonProvider.this.getNovelPage(null, 0, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KonKonProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KonKonProvider", f = "KonKonProvider.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 1}, l = {182, 188, HttpStatusCodesKt.HTTP_IM_USED}, m = "load", n = {"this", "url", "slug", "this", "url", "slug", "firstPage", "pages", "lastPage", "p"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "I$1"})
    static final class C00851 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C00851(Continuation<? super C00851> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return KonKonProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KonKonProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KonKonProvider", f = "KonKonProvider.kt", i = {0}, l = {237, 251}, m = "loadHtml", n = {"this"}, s = {"L$0"})
    static final class C00861 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00861(Continuation<? super C00861> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return KonKonProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KonKonProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KonKonProvider", f = "KonKonProvider.kt", i = {0, 0, 0}, l = {142}, m = "loadMainPage", n = {"this", "url", "page"}, s = {"L$0", "L$1", "I$0"})
    static final class C00871 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00871(Continuation<? super C00871> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return KonKonProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KonKonProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KonKonProvider", f = "KonKonProvider.kt", i = {0}, l = {159}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C00881 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00881(Continuation<? super C00881> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return KonKonProvider.this.search(null, this);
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
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u001d\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B_\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\b\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\t\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\n\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\u000b\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\fJ\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u0013J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0005HÆ\u0003Jn\u0010 \u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\b\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\t\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\n\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u000b\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010!J\u0013\u0010\"\u001a\u00020#2\b\u0010$\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010%\u001a\u00020&HÖ\u0001J\t\u0010'\u001a\u00020\u0005HÖ\u0001R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000eR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\u0014\u001a\u0004\b\u0012\u0010\u0013R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000eR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u000eR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u000e¨\u0006("}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;", "", "id", "", "title", "", "slug", "novelStatus", "featuredImage", "featuredImageKey", "featuredImageThumbSmallKey", "featuredImageThumbMediumKey", "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getFeaturedImage", "()Ljava/lang/String;", "getFeaturedImageKey", "getFeaturedImageThumbMediumKey", "getFeaturedImageThumbSmallKey", "getId", "()Ljava/lang/Long;", "Ljava/lang/Long;", "getNovelStatus", "getSlug", "getTitle", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class KonkonNovelItem {
        private final String featuredImage;
        private final String featuredImageKey;
        private final String featuredImageThumbMediumKey;
        private final String featuredImageThumbSmallKey;
        private final Long id;
        private final String novelStatus;
        private final String slug;
        private final String title;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Long getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getNovelStatus() {
            return this.novelStatus;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getFeaturedImage() {
            return this.featuredImage;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getFeaturedImageKey() {
            return this.featuredImageKey;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getFeaturedImageThumbSmallKey() {
            return this.featuredImageThumbSmallKey;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getFeaturedImageThumbMediumKey() {
            return this.featuredImageThumbMediumKey;
        }

        public final KonkonNovelItem copy(Long id, String title, String slug, @JsonProperty("novel_status") String novelStatus, @JsonProperty("featured_image") String featuredImage, @JsonProperty("featured_image_key") String featuredImageKey, @JsonProperty("featured_image_thumb_small_key") String featuredImageThumbSmallKey, @JsonProperty("featured_image_thumb_medium_key") String featuredImageThumbMediumKey) {
            return new KonkonNovelItem(id, title, slug, novelStatus, featuredImage, featuredImageKey, featuredImageThumbSmallKey, featuredImageThumbMediumKey);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof KonkonNovelItem)) {
                return false;
            }
            KonkonNovelItem konkonNovelItem = (KonkonNovelItem) other;
            return Intrinsics.areEqual(this.id, konkonNovelItem.id) && Intrinsics.areEqual(this.title, konkonNovelItem.title) && Intrinsics.areEqual(this.slug, konkonNovelItem.slug) && Intrinsics.areEqual(this.novelStatus, konkonNovelItem.novelStatus) && Intrinsics.areEqual(this.featuredImage, konkonNovelItem.featuredImage) && Intrinsics.areEqual(this.featuredImageKey, konkonNovelItem.featuredImageKey) && Intrinsics.areEqual(this.featuredImageThumbSmallKey, konkonNovelItem.featuredImageThumbSmallKey) && Intrinsics.areEqual(this.featuredImageThumbMediumKey, konkonNovelItem.featuredImageThumbMediumKey);
        }

        public int hashCode() {
            Long l = this.id;
            int iHashCode = (l == null ? 0 : l.hashCode()) * 31;
            String str = this.title;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.slug;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.novelStatus;
            int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.featuredImage;
            int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.featuredImageKey;
            int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.featuredImageThumbSmallKey;
            int iHashCode7 = (iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31;
            String str7 = this.featuredImageThumbMediumKey;
            return iHashCode7 + (str7 != null ? str7.hashCode() : 0);
        }

        public String toString() {
            return "KonkonNovelItem(id=" + this.id + ", title=" + this.title + ", slug=" + this.slug + ", novelStatus=" + this.novelStatus + ", featuredImage=" + this.featuredImage + ", featuredImageKey=" + this.featuredImageKey + ", featuredImageThumbSmallKey=" + this.featuredImageThumbSmallKey + ", featuredImageThumbMediumKey=" + this.featuredImageThumbMediumKey + ")";
        }

        public KonkonNovelItem(Long l, String str, String str2, @JsonProperty("novel_status") String str3, @JsonProperty("featured_image") String str4, @JsonProperty("featured_image_key") String str5, @JsonProperty("featured_image_thumb_small_key") String str6, @JsonProperty("featured_image_thumb_medium_key") String str7) {
            this.id = l;
            this.title = str;
            this.slug = str2;
            this.novelStatus = str3;
            this.featuredImage = str4;
            this.featuredImageKey = str5;
            this.featuredImageThumbSmallKey = str6;
            this.featuredImageThumbMediumKey = str7;
        }

        public final Long getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getNovelStatus() {
            return this.novelStatus;
        }

        public final String getFeaturedImage() {
            return this.featuredImage;
        }

        public final String getFeaturedImageKey() {
            return this.featuredImageKey;
        }

        public final String getFeaturedImageThumbSmallKey() {
            return this.featuredImageThumbSmallKey;
        }

        public final String getFeaturedImageThumbMediumKey() {
            return this.featuredImageThumbMediumKey;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b#\b\u0082\b\u0018\u00002\u00020\u0001Bi\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\b\u001a\u0004\u0018\u00010\t\u0012\n\b\u0001\u0010\n\u001a\u0004\u0018\u00010\u000b\u0012\n\b\u0001\u0010\f\u001a\u0004\u0018\u00010\u000b\u0012\n\b\u0001\u0010\r\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\u000e\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\u000fJ\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u0013J\u000b\u0010 \u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u0010\u0010#\u001a\u0004\u0018\u00010\tHÆ\u0003¢\u0006\u0002\u0010\u001aJ\u0010\u0010$\u001a\u0004\u0018\u00010\u000bHÆ\u0003¢\u0006\u0002\u0010\u0015J\u0010\u0010%\u001a\u0004\u0018\u00010\u000bHÆ\u0003¢\u0006\u0002\u0010\u0015J\u000b\u0010&\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010'\u001a\u0004\u0018\u00010\u0005HÆ\u0003Jz\u0010(\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\b\u001a\u0004\u0018\u00010\t2\n\b\u0003\u0010\n\u001a\u0004\u0018\u00010\u000b2\n\b\u0003\u0010\f\u001a\u0004\u0018\u00010\u000b2\n\b\u0003\u0010\r\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u000e\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010)J\u0013\u0010*\u001a\u00020\u000b2\b\u0010+\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010,\u001a\u00020\tHÖ\u0001J\t\u0010-\u001a\u00020\u0005HÖ\u0001R\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\u0014\u001a\u0004\b\u0012\u0010\u0013R\u0015\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\n\n\u0002\u0010\u0016\u001a\u0004\b\n\u0010\u0015R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0011R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0011R\u0015\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\n\n\u0002\u0010\u001b\u001a\u0004\b\u0019\u0010\u001aR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0011R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0011R\u0015\u0010\f\u001a\u0004\u0018\u00010\u000b¢\u0006\n\n\u0002\u0010\u0016\u001a\u0004\b\u001e\u0010\u0015¨\u0006."}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;", "", "id", "", "title", "", "slug", NotificationCompat.CATEGORY_STATUS, "sortOrder", "", "isLocked", "", "userHasAccess", "scheduledFor", "createdAt", "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V", "getCreatedAt", "()Ljava/lang/String;", "getId", "()Ljava/lang/Long;", "Ljava/lang/Long;", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "getScheduledFor", "getSlug", "getSortOrder", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getStatus", "getTitle", "getUserHasAccess", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class KonkonChapter {
        private final String createdAt;
        private final Long id;
        private final Boolean isLocked;
        private final String scheduledFor;
        private final String slug;
        private final Integer sortOrder;
        private final String status;
        private final String title;
        private final Boolean userHasAccess;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Long getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getStatus() {
            return this.status;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Integer getSortOrder() {
            return this.sortOrder;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final Boolean getIsLocked() {
            return this.isLocked;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final Boolean getUserHasAccess() {
            return this.userHasAccess;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getScheduledFor() {
            return this.scheduledFor;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final String getCreatedAt() {
            return this.createdAt;
        }

        public final KonkonChapter copy(Long id, String title, String slug, String status, @JsonProperty("sort_order") Integer sortOrder, @JsonProperty("is_locked") Boolean isLocked, @JsonProperty("user_has_access") Boolean userHasAccess, @JsonProperty("scheduled_for") String scheduledFor, @JsonProperty("created_at") String createdAt) {
            return new KonkonChapter(id, title, slug, status, sortOrder, isLocked, userHasAccess, scheduledFor, createdAt);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof KonkonChapter)) {
                return false;
            }
            KonkonChapter konkonChapter = (KonkonChapter) other;
            return Intrinsics.areEqual(this.id, konkonChapter.id) && Intrinsics.areEqual(this.title, konkonChapter.title) && Intrinsics.areEqual(this.slug, konkonChapter.slug) && Intrinsics.areEqual(this.status, konkonChapter.status) && Intrinsics.areEqual(this.sortOrder, konkonChapter.sortOrder) && Intrinsics.areEqual(this.isLocked, konkonChapter.isLocked) && Intrinsics.areEqual(this.userHasAccess, konkonChapter.userHasAccess) && Intrinsics.areEqual(this.scheduledFor, konkonChapter.scheduledFor) && Intrinsics.areEqual(this.createdAt, konkonChapter.createdAt);
        }

        public int hashCode() {
            Long l = this.id;
            int iHashCode = (l == null ? 0 : l.hashCode()) * 31;
            String str = this.title;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.slug;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.status;
            int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
            Integer num = this.sortOrder;
            int iHashCode5 = (iHashCode4 + (num == null ? 0 : num.hashCode())) * 31;
            Boolean bool = this.isLocked;
            int iHashCode6 = (iHashCode5 + (bool == null ? 0 : bool.hashCode())) * 31;
            Boolean bool2 = this.userHasAccess;
            int iHashCode7 = (iHashCode6 + (bool2 == null ? 0 : bool2.hashCode())) * 31;
            String str4 = this.scheduledFor;
            int iHashCode8 = (iHashCode7 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.createdAt;
            return iHashCode8 + (str5 != null ? str5.hashCode() : 0);
        }

        public String toString() {
            return "KonkonChapter(id=" + this.id + ", title=" + this.title + ", slug=" + this.slug + ", status=" + this.status + ", sortOrder=" + this.sortOrder + ", isLocked=" + this.isLocked + ", userHasAccess=" + this.userHasAccess + ", scheduledFor=" + this.scheduledFor + ", createdAt=" + this.createdAt + ")";
        }

        public KonkonChapter(Long l, String str, String str2, String str3, @JsonProperty("sort_order") Integer num, @JsonProperty("is_locked") Boolean bool, @JsonProperty("user_has_access") Boolean bool2, @JsonProperty("scheduled_for") String str4, @JsonProperty("created_at") String str5) {
            this.id = l;
            this.title = str;
            this.slug = str2;
            this.status = str3;
            this.sortOrder = num;
            this.isLocked = bool;
            this.userHasAccess = bool2;
            this.scheduledFor = str4;
            this.createdAt = str5;
        }

        public final Long getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getStatus() {
            return this.status;
        }

        public final Integer getSortOrder() {
            return this.sortOrder;
        }

        public final Boolean isLocked() {
            return this.isLocked;
        }

        public final Boolean getUserHasAccess() {
            return this.userHasAccess;
        }

        public final String getScheduledFor() {
            return this.scheduledFor;
        }

        public final String getCreatedAt() {
            return this.createdAt;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u000e\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\u0002\u0010\u0007J\u0010\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u000bJ\u0011\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005HÆ\u0003J,\u0010\u000f\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0019\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\f\u001a\u0004\b\n\u0010\u000b¨\u0006\u0017"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;", "", "order", "", "chapters", "", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;", "(Ljava/lang/Integer;Ljava/util/List;)V", "getChapters", "()Ljava/util/List;", "getOrder", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "component1", "component2", "copy", "(Ljava/lang/Integer;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class KonkonVolume {
        private final List<KonkonChapter> chapters;
        private final Integer order;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ KonkonVolume copy$default(KonkonVolume konkonVolume, Integer num, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                num = konkonVolume.order;
            }
            if ((i & 2) != 0) {
                list = konkonVolume.chapters;
            }
            return konkonVolume.copy(num, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Integer getOrder() {
            return this.order;
        }

        public final List<KonkonChapter> component2() {
            return this.chapters;
        }

        public final KonkonVolume copy(Integer order, List<KonkonChapter> chapters) {
            return new KonkonVolume(order, chapters);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof KonkonVolume)) {
                return false;
            }
            KonkonVolume konkonVolume = (KonkonVolume) other;
            return Intrinsics.areEqual(this.order, konkonVolume.order) && Intrinsics.areEqual(this.chapters, konkonVolume.chapters);
        }

        public int hashCode() {
            Integer num = this.order;
            int iHashCode = (num == null ? 0 : num.hashCode()) * 31;
            List<KonkonChapter> list = this.chapters;
            return iHashCode + (list != null ? list.hashCode() : 0);
        }

        public String toString() {
            return "KonkonVolume(order=" + this.order + ", chapters=" + this.chapters + ")";
        }

        public KonkonVolume(Integer num, List<KonkonChapter> list) {
            this.order = num;
            this.chapters = list;
        }

        public final Integer getOrder() {
            return this.order;
        }

        public final List<KonkonChapter> getChapters() {
            return this.chapters;
        }
    }

    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u0010\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u0006J\u001a\u0010\t\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\nJ\u0013\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\u0007\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;", "", "lastPage", "", "(Ljava/lang/Integer;)V", "getLastPage", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "component1", "copy", "(Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class KonkonPagination {
        private final Integer lastPage;

        public static /* synthetic */ KonkonPagination copy$default(KonkonPagination konkonPagination, Integer num, int i, Object obj) {
            if ((i & 1) != 0) {
                num = konkonPagination.lastPage;
            }
            return konkonPagination.copy(num);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Integer getLastPage() {
            return this.lastPage;
        }

        public final KonkonPagination copy(@JsonProperty("last_page") Integer lastPage) {
            return new KonkonPagination(lastPage);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof KonkonPagination) && Intrinsics.areEqual(this.lastPage, ((KonkonPagination) other).lastPage);
        }

        public int hashCode() {
            Integer num = this.lastPage;
            if (num == null) {
                return 0;
            }
            return num.hashCode();
        }

        public String toString() {
            return "KonkonPagination(lastPage=" + this.lastPage + ")";
        }

        public KonkonPagination(@JsonProperty("last_page") Integer num) {
            this.lastPage = num;
        }

        public final Integer getLastPage() {
            return this.lastPage;
        }
    }

    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;", "", "name", "", "(Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class KonkonGenre {
        private final String name;

        public static /* synthetic */ KonkonGenre copy$default(KonkonGenre konkonGenre, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = konkonGenre.name;
            }
            return konkonGenre.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        public final KonkonGenre copy(String name) {
            return new KonkonGenre(name);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof KonkonGenre) && Intrinsics.areEqual(this.name, ((KonkonGenre) other).name);
        }

        public int hashCode() {
            String str = this.name;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "KonkonGenre(name=" + this.name + ")";
        }

        public KonkonGenre(String str) {
            this.name = str;
        }

        public final String getName() {
            return this.name;
        }
    }

    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b%\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B±\u0001\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\b\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\n\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\u000b\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\f\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\r\u001a\u0004\u0018\u00010\u0005\u0012\u000e\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f\u0012\u000e\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f\u0012\u000e\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u000f\u0012\n\b\u0001\u0010\u0014\u001a\u0004\u0018\u00010\u0015¢\u0006\u0002\u0010\u0016J\u0010\u0010*\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010#J\u000b\u0010+\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u0011\u0010,\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fHÆ\u0003J\u0011\u0010-\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fHÆ\u0003J\u0011\u0010.\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u000fHÆ\u0003J\u000b\u0010/\u001a\u0004\u0018\u00010\u0015HÆ\u0003J\u000b\u00100\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u00101\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u00102\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u00103\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u00104\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u00105\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u00106\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u00107\u001a\u0004\u0018\u00010\u0005HÆ\u0003JÈ\u0001\u00108\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\b\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\n\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u000b\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\f\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\r\u001a\u0004\u0018\u00010\u00052\u0010\b\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f2\u0010\b\u0002\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f2\u0010\b\u0002\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u000f2\n\b\u0003\u0010\u0014\u001a\u0004\u0018\u00010\u0015HÆ\u0001¢\u0006\u0002\u00109J\u0013\u0010:\u001a\u00020;2\b\u0010<\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010=\u001a\u00020>HÖ\u0001J\t\u0010?\u001a\u00020\u0005HÖ\u0001R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u0015¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0018R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0018R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0018R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0018R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0018R\u0019\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f¢\u0006\b\n\u0000\u001a\u0004\b \u0010!R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010$\u001a\u0004\b\"\u0010#R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\u0018R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b&\u0010\u0018R\u0019\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f¢\u0006\b\n\u0000\u001a\u0004\b'\u0010!R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b(\u0010\u0018R\u0019\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u000f¢\u0006\b\n\u0000\u001a\u0004\b)\u0010!¨\u0006@"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;", "", "id", "", "title", "", "slug", "novelStatus", "authorName", "description", "featuredImage", "featuredImageKey", "featuredImageThumbSmallKey", "featuredImageThumbMediumKey", "genres", "", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;", "tags", "volumes", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;", "chaptersPagination", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;", "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;)V", "getAuthorName", "()Ljava/lang/String;", "getChaptersPagination", "()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;", "getDescription", "getFeaturedImage", "getFeaturedImageKey", "getFeaturedImageThumbMediumKey", "getFeaturedImageThumbSmallKey", "getGenres", "()Ljava/util/List;", "getId", "()Ljava/lang/Long;", "Ljava/lang/Long;", "getNovelStatus", "getSlug", "getTags", "getTitle", "getVolumes", "component1", "component10", "component11", "component12", "component13", "component14", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class KonkonNovelDetails {
        private final String authorName;
        private final KonkonPagination chaptersPagination;
        private final String description;
        private final String featuredImage;
        private final String featuredImageKey;
        private final String featuredImageThumbMediumKey;
        private final String featuredImageThumbSmallKey;
        private final List<KonkonGenre> genres;
        private final Long id;
        private final String novelStatus;
        private final String slug;
        private final List<KonkonGenre> tags;
        private final String title;
        private final List<KonkonVolume> volumes;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Long getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final String getFeaturedImageThumbMediumKey() {
            return this.featuredImageThumbMediumKey;
        }

        public final List<KonkonGenre> component11() {
            return this.genres;
        }

        public final List<KonkonGenre> component12() {
            return this.tags;
        }

        public final List<KonkonVolume> component13() {
            return this.volumes;
        }

        /* JADX INFO: renamed from: component14, reason: from getter */
        public final KonkonPagination getChaptersPagination() {
            return this.chaptersPagination;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getNovelStatus() {
            return this.novelStatus;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getAuthorName() {
            return this.authorName;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getFeaturedImage() {
            return this.featuredImage;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getFeaturedImageKey() {
            return this.featuredImageKey;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final String getFeaturedImageThumbSmallKey() {
            return this.featuredImageThumbSmallKey;
        }

        public final KonkonNovelDetails copy(Long id, String title, String slug, @JsonProperty("novel_status") String novelStatus, @JsonProperty("author_name") String authorName, String description, @JsonProperty("featured_image") String featuredImage, @JsonProperty("featured_image_key") String featuredImageKey, @JsonProperty("featured_image_thumb_small_key") String featuredImageThumbSmallKey, @JsonProperty("featured_image_thumb_medium_key") String featuredImageThumbMediumKey, List<KonkonGenre> genres, List<KonkonGenre> tags, List<KonkonVolume> volumes, @JsonProperty("chapters_pagination") KonkonPagination chaptersPagination) {
            return new KonkonNovelDetails(id, title, slug, novelStatus, authorName, description, featuredImage, featuredImageKey, featuredImageThumbSmallKey, featuredImageThumbMediumKey, genres, tags, volumes, chaptersPagination);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof KonkonNovelDetails)) {
                return false;
            }
            KonkonNovelDetails konkonNovelDetails = (KonkonNovelDetails) other;
            return Intrinsics.areEqual(this.id, konkonNovelDetails.id) && Intrinsics.areEqual(this.title, konkonNovelDetails.title) && Intrinsics.areEqual(this.slug, konkonNovelDetails.slug) && Intrinsics.areEqual(this.novelStatus, konkonNovelDetails.novelStatus) && Intrinsics.areEqual(this.authorName, konkonNovelDetails.authorName) && Intrinsics.areEqual(this.description, konkonNovelDetails.description) && Intrinsics.areEqual(this.featuredImage, konkonNovelDetails.featuredImage) && Intrinsics.areEqual(this.featuredImageKey, konkonNovelDetails.featuredImageKey) && Intrinsics.areEqual(this.featuredImageThumbSmallKey, konkonNovelDetails.featuredImageThumbSmallKey) && Intrinsics.areEqual(this.featuredImageThumbMediumKey, konkonNovelDetails.featuredImageThumbMediumKey) && Intrinsics.areEqual(this.genres, konkonNovelDetails.genres) && Intrinsics.areEqual(this.tags, konkonNovelDetails.tags) && Intrinsics.areEqual(this.volumes, konkonNovelDetails.volumes) && Intrinsics.areEqual(this.chaptersPagination, konkonNovelDetails.chaptersPagination);
        }

        public int hashCode() {
            Long l = this.id;
            int iHashCode = (l == null ? 0 : l.hashCode()) * 31;
            String str = this.title;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.slug;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.novelStatus;
            int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.authorName;
            int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.description;
            int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.featuredImage;
            int iHashCode7 = (iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31;
            String str7 = this.featuredImageKey;
            int iHashCode8 = (iHashCode7 + (str7 == null ? 0 : str7.hashCode())) * 31;
            String str8 = this.featuredImageThumbSmallKey;
            int iHashCode9 = (iHashCode8 + (str8 == null ? 0 : str8.hashCode())) * 31;
            String str9 = this.featuredImageThumbMediumKey;
            int iHashCode10 = (iHashCode9 + (str9 == null ? 0 : str9.hashCode())) * 31;
            List<KonkonGenre> list = this.genres;
            int iHashCode11 = (iHashCode10 + (list == null ? 0 : list.hashCode())) * 31;
            List<KonkonGenre> list2 = this.tags;
            int iHashCode12 = (iHashCode11 + (list2 == null ? 0 : list2.hashCode())) * 31;
            List<KonkonVolume> list3 = this.volumes;
            int iHashCode13 = (iHashCode12 + (list3 == null ? 0 : list3.hashCode())) * 31;
            KonkonPagination konkonPagination = this.chaptersPagination;
            return iHashCode13 + (konkonPagination != null ? konkonPagination.hashCode() : 0);
        }

        public String toString() {
            return "KonkonNovelDetails(id=" + this.id + ", title=" + this.title + ", slug=" + this.slug + ", novelStatus=" + this.novelStatus + ", authorName=" + this.authorName + ", description=" + this.description + ", featuredImage=" + this.featuredImage + ", featuredImageKey=" + this.featuredImageKey + ", featuredImageThumbSmallKey=" + this.featuredImageThumbSmallKey + ", featuredImageThumbMediumKey=" + this.featuredImageThumbMediumKey + ", genres=" + this.genres + ", tags=" + this.tags + ", volumes=" + this.volumes + ", chaptersPagination=" + this.chaptersPagination + ")";
        }

        public KonkonNovelDetails(Long l, String str, String str2, @JsonProperty("novel_status") String str3, @JsonProperty("author_name") String str4, String str5, @JsonProperty("featured_image") String str6, @JsonProperty("featured_image_key") String str7, @JsonProperty("featured_image_thumb_small_key") String str8, @JsonProperty("featured_image_thumb_medium_key") String str9, List<KonkonGenre> list, List<KonkonGenre> list2, List<KonkonVolume> list3, @JsonProperty("chapters_pagination") KonkonPagination konkonPagination) {
            this.id = l;
            this.title = str;
            this.slug = str2;
            this.novelStatus = str3;
            this.authorName = str4;
            this.description = str5;
            this.featuredImage = str6;
            this.featuredImageKey = str7;
            this.featuredImageThumbSmallKey = str8;
            this.featuredImageThumbMediumKey = str9;
            this.genres = list;
            this.tags = list2;
            this.volumes = list3;
            this.chaptersPagination = konkonPagination;
        }

        public final Long getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getSlug() {
            return this.slug;
        }

        public final String getNovelStatus() {
            return this.novelStatus;
        }

        public final String getAuthorName() {
            return this.authorName;
        }

        public final String getDescription() {
            return this.description;
        }

        public final String getFeaturedImage() {
            return this.featuredImage;
        }

        public final String getFeaturedImageKey() {
            return this.featuredImageKey;
        }

        public final String getFeaturedImageThumbSmallKey() {
            return this.featuredImageThumbSmallKey;
        }

        public final String getFeaturedImageThumbMediumKey() {
            return this.featuredImageThumbMediumKey;
        }

        public final List<KonkonGenre> getGenres() {
            return this.genres;
        }

        public final List<KonkonGenre> getTags() {
            return this.tags;
        }

        public final List<KonkonVolume> getVolumes() {
            return this.volumes;
        }

        public final KonkonPagination getChaptersPagination() {
            return this.chaptersPagination;
        }
    }

    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;", "", "data", "", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;", "(Ljava/util/List;)V", "getData", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class KonkonDataListResponse {
        private final List<KonkonNovelItem> data;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ KonkonDataListResponse copy$default(KonkonDataListResponse konkonDataListResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = konkonDataListResponse.data;
            }
            return konkonDataListResponse.copy(list);
        }

        public final List<KonkonNovelItem> component1() {
            return this.data;
        }

        public final KonkonDataListResponse copy(List<KonkonNovelItem> data) {
            return new KonkonDataListResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof KonkonDataListResponse) && Intrinsics.areEqual(this.data, ((KonkonDataListResponse) other).data);
        }

        public int hashCode() {
            List<KonkonNovelItem> list = this.data;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "KonkonDataListResponse(data=" + this.data + ")";
        }

        public KonkonDataListResponse(List<KonkonNovelItem> list) {
            this.data = list;
        }

        public final List<KonkonNovelItem> getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;", "", "data", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;", "(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)V", "getData", "()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class KonkonNovelDetailsResponse {
        private final KonkonNovelDetails data;

        public static /* synthetic */ KonkonNovelDetailsResponse copy$default(KonkonNovelDetailsResponse konkonNovelDetailsResponse, KonkonNovelDetails konkonNovelDetails, int i, Object obj) {
            if ((i & 1) != 0) {
                konkonNovelDetails = konkonNovelDetailsResponse.data;
            }
            return konkonNovelDetailsResponse.copy(konkonNovelDetails);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final KonkonNovelDetails getData() {
            return this.data;
        }

        public final KonkonNovelDetailsResponse copy(KonkonNovelDetails data) {
            return new KonkonNovelDetailsResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof KonkonNovelDetailsResponse) && Intrinsics.areEqual(this.data, ((KonkonNovelDetailsResponse) other).data);
        }

        public int hashCode() {
            KonkonNovelDetails konkonNovelDetails = this.data;
            if (konkonNovelDetails == null) {
                return 0;
            }
            return konkonNovelDetails.hashCode();
        }

        public String toString() {
            return "KonkonNovelDetailsResponse(data=" + this.data + ")";
        }

        public KonkonNovelDetailsResponse(KonkonNovelDetails konkonNovelDetails) {
            this.data = konkonNovelDetails;
        }

        public final KonkonNovelDetails getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;", "", "results", "", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;", "(Ljava/util/List;)V", "getResults", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class KonkonSearchResponse {
        private final List<KonkonNovelItem> results;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ KonkonSearchResponse copy$default(KonkonSearchResponse konkonSearchResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = konkonSearchResponse.results;
            }
            return konkonSearchResponse.copy(list);
        }

        public final List<KonkonNovelItem> component1() {
            return this.results;
        }

        public final KonkonSearchResponse copy(List<KonkonNovelItem> results) {
            return new KonkonSearchResponse(results);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof KonkonSearchResponse) && Intrinsics.areEqual(this.results, ((KonkonSearchResponse) other).results);
        }

        public int hashCode() {
            List<KonkonNovelItem> list = this.results;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "KonkonSearchResponse(results=" + this.results + ")";
        }

        public KonkonSearchResponse(List<KonkonNovelItem> list) {
            this.results = list;
        }

        public final List<KonkonNovelItem> getResults() {
            return this.results;
        }
    }

    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0018\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001BE\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\n\b\u0001\u0010\t\u001a\u0004\u0018\u00010\b\u0012\n\b\u0001\u0010\n\u001a\u0004\u0018\u00010\b¢\u0006\u0002\u0010\u000bJ\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\u000fJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u0010\u0010\u0019\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0011J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0011J\u0010\u0010\u001b\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0011JV\u0010\u001c\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0003\u0010\t\u001a\u0004\u0018\u00010\b2\n\b\u0003\u0010\n\u001a\u0004\u0018\u00010\bHÆ\u0001¢\u0006\u0002\u0010\u001dJ\u0013\u0010\u001e\u001a\u00020\b2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010 \u001a\u00020!HÖ\u0001J\t\u0010\"\u001a\u00020\u0005HÖ\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u000e\u0010\u000fR\u0015\u0010\t\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\t\u0010\u0011R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0013\u0010\u0011R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\rR\u0015\u0010\n\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0015\u0010\u0011¨\u0006#"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;", "", "id", "", "title", "", "content", "locked", "", "isLocked", "userHasAccess", "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V", "getContent", "()Ljava/lang/String;", "getId", "()Ljava/lang/Long;", "Ljava/lang/Long;", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "getLocked", "getTitle", "getUserHasAccess", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class KonkonChapterDetails {
        private final String content;
        private final Long id;
        private final Boolean isLocked;
        private final Boolean locked;
        private final String title;
        private final Boolean userHasAccess;

        public static /* synthetic */ KonkonChapterDetails copy$default(KonkonChapterDetails konkonChapterDetails, Long l, String str, String str2, Boolean bool, Boolean bool2, Boolean bool3, int i, Object obj) {
            if ((i & 1) != 0) {
                l = konkonChapterDetails.id;
            }
            if ((i & 2) != 0) {
                str = konkonChapterDetails.title;
            }
            String str3 = str;
            if ((i & 4) != 0) {
                str2 = konkonChapterDetails.content;
            }
            String str4 = str2;
            if ((i & 8) != 0) {
                bool = konkonChapterDetails.locked;
            }
            Boolean bool4 = bool;
            if ((i & 16) != 0) {
                bool2 = konkonChapterDetails.isLocked;
            }
            Boolean bool5 = bool2;
            if ((i & 32) != 0) {
                bool3 = konkonChapterDetails.userHasAccess;
            }
            return konkonChapterDetails.copy(l, str3, str4, bool4, bool5, bool3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Long getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getContent() {
            return this.content;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Boolean getLocked() {
            return this.locked;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Boolean getIsLocked() {
            return this.isLocked;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final Boolean getUserHasAccess() {
            return this.userHasAccess;
        }

        public final KonkonChapterDetails copy(Long id, String title, String content, Boolean locked, @JsonProperty("is_locked") Boolean isLocked, @JsonProperty("user_has_access") Boolean userHasAccess) {
            return new KonkonChapterDetails(id, title, content, locked, isLocked, userHasAccess);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof KonkonChapterDetails)) {
                return false;
            }
            KonkonChapterDetails konkonChapterDetails = (KonkonChapterDetails) other;
            return Intrinsics.areEqual(this.id, konkonChapterDetails.id) && Intrinsics.areEqual(this.title, konkonChapterDetails.title) && Intrinsics.areEqual(this.content, konkonChapterDetails.content) && Intrinsics.areEqual(this.locked, konkonChapterDetails.locked) && Intrinsics.areEqual(this.isLocked, konkonChapterDetails.isLocked) && Intrinsics.areEqual(this.userHasAccess, konkonChapterDetails.userHasAccess);
        }

        public int hashCode() {
            Long l = this.id;
            int iHashCode = (l == null ? 0 : l.hashCode()) * 31;
            String str = this.title;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.content;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            Boolean bool = this.locked;
            int iHashCode4 = (iHashCode3 + (bool == null ? 0 : bool.hashCode())) * 31;
            Boolean bool2 = this.isLocked;
            int iHashCode5 = (iHashCode4 + (bool2 == null ? 0 : bool2.hashCode())) * 31;
            Boolean bool3 = this.userHasAccess;
            return iHashCode5 + (bool3 != null ? bool3.hashCode() : 0);
        }

        public String toString() {
            return "KonkonChapterDetails(id=" + this.id + ", title=" + this.title + ", content=" + this.content + ", locked=" + this.locked + ", isLocked=" + this.isLocked + ", userHasAccess=" + this.userHasAccess + ")";
        }

        public KonkonChapterDetails(Long l, String str, String str2, Boolean bool, @JsonProperty("is_locked") Boolean bool2, @JsonProperty("user_has_access") Boolean bool3) {
            this.id = l;
            this.title = str;
            this.content = str2;
            this.locked = bool;
            this.isLocked = bool2;
            this.userHasAccess = bool3;
        }

        public final Long getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getContent() {
            return this.content;
        }

        public final Boolean getLocked() {
            return this.locked;
        }

        public final Boolean isLocked() {
            return this.isLocked;
        }

        public final Boolean getUserHasAccess() {
            return this.userHasAccess;
        }
    }

    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;", "", "data", "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;", "(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;)V", "getData", "()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class KonkonChapterDetailsResponse {
        private final KonkonChapterDetails data;

        public static /* synthetic */ KonkonChapterDetailsResponse copy$default(KonkonChapterDetailsResponse konkonChapterDetailsResponse, KonkonChapterDetails konkonChapterDetails, int i, Object obj) {
            if ((i & 1) != 0) {
                konkonChapterDetails = konkonChapterDetailsResponse.data;
            }
            return konkonChapterDetailsResponse.copy(konkonChapterDetails);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final KonkonChapterDetails getData() {
            return this.data;
        }

        public final KonkonChapterDetailsResponse copy(KonkonChapterDetails data) {
            return new KonkonChapterDetailsResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof KonkonChapterDetailsResponse) && Intrinsics.areEqual(this.data, ((KonkonChapterDetailsResponse) other).data);
        }

        public int hashCode() {
            KonkonChapterDetails konkonChapterDetails = this.data;
            if (konkonChapterDetails == null) {
                return 0;
            }
            return konkonChapterDetails.hashCode();
        }

        public String toString() {
            return "KonkonChapterDetailsResponse(data=" + this.data + ")";
        }

        public KonkonChapterDetailsResponse(KonkonChapterDetails konkonChapterDetails) {
            this.data = konkonChapterDetails;
        }

        public final KonkonChapterDetails getData() {
            return this.data;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:14:0x0028  */
    /* JADX WARN: Code duplicated, block: B:16:0x002b  */
    /* JADX WARN: Code duplicated, block: B:21:0x003d  */
    /* JADX WARN: Code duplicated, block: B:23:0x0040  */
    /* JADX WARN: Code duplicated, block: B:25:0x0046  */
    /* JADX WARN: Code duplicated, block: B:28:0x0052  */
    /* JADX WARN: Code duplicated, block: B:30:0x0055  */
    /* JADX WARN: Code duplicated, block: B:32:0x0058 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:9:0x0016  */
    public final String getCoverUrl(KonkonNovelItem item) {
        String featuredImage;
        String featuredImageThumbMediumKey = item.getFeaturedImageThumbMediumKey();
        if (featuredImageThumbMediumKey == null) {
            featuredImageThumbMediumKey = item.getFeaturedImageKey();
            if (featuredImageThumbMediumKey != null || !(!StringsKt.isBlank(featuredImageThumbMediumKey))) {
                featuredImageThumbMediumKey = null;
            }
            if (featuredImageThumbMediumKey == null) {
                featuredImageThumbMediumKey = item.getFeaturedImageThumbSmallKey();
                if (featuredImageThumbMediumKey != null || !(!StringsKt.isBlank(featuredImageThumbMediumKey))) {
                    featuredImageThumbMediumKey = null;
                }
                if (featuredImageThumbMediumKey == null) {
                    featuredImage = item.getFeaturedImage();
                    if (featuredImage != null) {
                        if (!(!StringsKt.isBlank(featuredImage))) {
                            featuredImage = null;
                        }
                        featuredImageThumbMediumKey = featuredImage;
                    } else {
                        featuredImageThumbMediumKey = null;
                    }
                    if (featuredImageThumbMediumKey == null) {
                        return null;
                    }
                }
            }
        } else {
            if (!(!StringsKt.isBlank(featuredImageThumbMediumKey))) {
                featuredImageThumbMediumKey = null;
            }
            if (featuredImageThumbMediumKey == null) {
                featuredImageThumbMediumKey = item.getFeaturedImageKey();
                if (featuredImageThumbMediumKey != null) {
                    featuredImageThumbMediumKey = null;
                } else {
                    featuredImageThumbMediumKey = null;
                }
                if (featuredImageThumbMediumKey == null) {
                    featuredImageThumbMediumKey = item.getFeaturedImageThumbSmallKey();
                    if (featuredImageThumbMediumKey != null) {
                        featuredImageThumbMediumKey = null;
                    } else {
                        featuredImageThumbMediumKey = null;
                    }
                    if (featuredImageThumbMediumKey == null) {
                        featuredImage = item.getFeaturedImage();
                        if (featuredImage != null) {
                            if (!(!StringsKt.isBlank(featuredImage))) {
                                featuredImage = null;
                            }
                            featuredImageThumbMediumKey = featuredImage;
                        } else {
                            featuredImageThumbMediumKey = null;
                        }
                        if (featuredImageThumbMediumKey == null) {
                            return null;
                        }
                    }
                }
            }
        }
        try {
            Base64.Encoder encoder = Base64.getEncoder();
            byte[] bytes = featuredImageThumbMediumKey.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
            return this.api + "/api/media/k/" + encoder.encodeToString(bytes);
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:14:0x0028  */
    /* JADX WARN: Code duplicated, block: B:16:0x002b  */
    /* JADX WARN: Code duplicated, block: B:21:0x003d  */
    /* JADX WARN: Code duplicated, block: B:23:0x0040  */
    /* JADX WARN: Code duplicated, block: B:25:0x0046  */
    /* JADX WARN: Code duplicated, block: B:28:0x0052  */
    /* JADX WARN: Code duplicated, block: B:30:0x0055  */
    /* JADX WARN: Code duplicated, block: B:32:0x0058 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:9:0x0016  */
    public final String getCoverUrl(KonkonNovelDetails details) {
        String featuredImage;
        String featuredImageThumbMediumKey = details.getFeaturedImageThumbMediumKey();
        if (featuredImageThumbMediumKey == null) {
            featuredImageThumbMediumKey = details.getFeaturedImageKey();
            if (featuredImageThumbMediumKey != null || !(!StringsKt.isBlank(featuredImageThumbMediumKey))) {
                featuredImageThumbMediumKey = null;
            }
            if (featuredImageThumbMediumKey == null) {
                featuredImageThumbMediumKey = details.getFeaturedImageThumbSmallKey();
                if (featuredImageThumbMediumKey != null || !(!StringsKt.isBlank(featuredImageThumbMediumKey))) {
                    featuredImageThumbMediumKey = null;
                }
                if (featuredImageThumbMediumKey == null) {
                    featuredImage = details.getFeaturedImage();
                    if (featuredImage != null) {
                        if (!(!StringsKt.isBlank(featuredImage))) {
                            featuredImage = null;
                        }
                        featuredImageThumbMediumKey = featuredImage;
                    } else {
                        featuredImageThumbMediumKey = null;
                    }
                    if (featuredImageThumbMediumKey == null) {
                        return null;
                    }
                }
            }
        } else {
            if (!(!StringsKt.isBlank(featuredImageThumbMediumKey))) {
                featuredImageThumbMediumKey = null;
            }
            if (featuredImageThumbMediumKey == null) {
                featuredImageThumbMediumKey = details.getFeaturedImageKey();
                if (featuredImageThumbMediumKey != null) {
                    featuredImageThumbMediumKey = null;
                } else {
                    featuredImageThumbMediumKey = null;
                }
                if (featuredImageThumbMediumKey == null) {
                    featuredImageThumbMediumKey = details.getFeaturedImageThumbSmallKey();
                    if (featuredImageThumbMediumKey != null) {
                        featuredImageThumbMediumKey = null;
                    } else {
                        featuredImageThumbMediumKey = null;
                    }
                    if (featuredImageThumbMediumKey == null) {
                        featuredImage = details.getFeaturedImage();
                        if (featuredImage != null) {
                            if (!(!StringsKt.isBlank(featuredImage))) {
                                featuredImage = null;
                            }
                            featuredImageThumbMediumKey = featuredImage;
                        } else {
                            featuredImageThumbMediumKey = null;
                        }
                        if (featuredImageThumbMediumKey == null) {
                            return null;
                        }
                    }
                }
            }
        }
        try {
            Base64.Encoder encoder = Base64.getEncoder();
            byte[] bytes = featuredImageThumbMediumKey.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
            return this.api + "/api/media/k/" + encoder.encodeToString(bytes);
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00871 c00871;
        String str4;
        final KonKonProvider konKonProvider;
        String slug;
        int i2 = i;
        if (continuation instanceof C00871) {
            c00871 = (C00871) continuation;
            if ((c00871.label & Integer.MIN_VALUE) != 0) {
                c00871.label -= Integer.MIN_VALUE;
            } else {
                c00871 = new C00871(continuation);
            }
        } else {
            c00871 = new C00871(continuation);
        }
        Object obj = c00871.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c00871.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj);
            String str5 = this.api + "/api/public/novels_trending?limit=" + (this.pageSize * i2);
            Requests app = MainActivity.INSTANCE.getApp();
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to("Referer", getMainUrl() + "/"));
            c00871.L$0 = this;
            c00871.L$1 = str5;
            c00871.I$0 = i2;
            c00871.label = 1;
            Object obj2 = Requests.get$default(app, str5, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c00871, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str5;
            obj = obj2;
            konKonProvider = this;
        } else {
            if (i3 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i2 = c00871.I$0;
            str4 = (String) c00871.L$1;
            konKonProvider = (KonKonProvider) c00871.L$0;
            ResultKt.throwOnFailure(obj);
        }
        List<KonkonNovelItem> data = ((KonkonDataListResponse) konKonProvider.getMapper().readValue(((NiceResponse) obj).getText(), KonkonDataListResponse.class)).getData();
        if (data == null) {
            data = CollectionsKt.emptyList();
        }
        List<KonkonNovelItem> listTake = CollectionsKt.take(CollectionsKt.drop(data, (i2 - 1) * konKonProvider.pageSize), konKonProvider.pageSize);
        ArrayList arrayList = new ArrayList();
        for (final KonkonNovelItem konkonNovelItem : listTake) {
            String title = konkonNovelItem.getTitle();
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (title != null && (slug = konkonNovelItem.getSlug()) != null) {
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(konKonProvider, title, konKonProvider.getMainUrl() + "/read/" + slug, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KonKonProvider$loadMainPage$list$1$1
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
                        KonKonProvider konKonProvider2 = this.this$0;
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(konKonProvider2, konKonProvider2.getCoverUrl(konkonNovelItem)));
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00881 c00881;
        final KonKonProvider konKonProvider;
        String slug;
        if (continuation instanceof C00881) {
            c00881 = (C00881) continuation;
            if ((c00881.label & Integer.MIN_VALUE) != 0) {
                c00881.label -= Integer.MIN_VALUE;
            } else {
                c00881 = new C00881(continuation);
            }
        } else {
            c00881 = new C00881(continuation);
        }
        Object obj = c00881.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00881.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = this.api + "/api/public/search?q=" + URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to("Referer", getMainUrl() + "/"));
            c00881.L$0 = this;
            c00881.label = 1;
            obj = Requests.get$default(app, str2, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c00881, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            konKonProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            konKonProvider = (KonKonProvider) c00881.L$0;
            ResultKt.throwOnFailure(obj);
        }
        List<KonkonNovelItem> results = ((KonkonSearchResponse) konKonProvider.getMapper().readValue(((NiceResponse) obj).getText(), KonkonSearchResponse.class)).getResults();
        if (results == null) {
            results = CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        for (final KonkonNovelItem konkonNovelItem : results) {
            String title = konkonNovelItem.getTitle();
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (title != null && (slug = konkonNovelItem.getSlug()) != null) {
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(konKonProvider, title, konKonProvider.getMainUrl() + "/read/" + slug, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.KonKonProvider$search$2$1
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
                        KonKonProvider konKonProvider2 = this.this$0;
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(konKonProvider2, konKonProvider2.getCoverUrl(konkonNovelItem)));
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object getNovelPage(String str, int i, Continuation<? super KonkonNovelDetails> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        KonKonProvider konKonProvider;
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
        int i2 = anonymousClass1.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                String str2 = this.api + "/api/public/novels/" + URLEncoder.encode(str, "UTF-8") + "?page=" + i + "&per_page=100";
                Requests app = MainActivity.INSTANCE.getApp();
                Map mapMapOf = MapsKt.mapOf(TuplesKt.to("Referer", getMainUrl() + "/"));
                anonymousClass1.L$0 = this;
                anonymousClass1.label = 1;
                Object obj2 = Requests.get$default(app, str2, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = obj2;
                konKonProvider = this;
            } else {
                if (i2 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                konKonProvider = (KonKonProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(obj);
            }
            return ((KonkonNovelDetailsResponse) konKonProvider.getMapper().readValue(((NiceResponse) obj).getText(), KonkonNovelDetailsResponse.class)).getData();
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:37:0x00e6 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:40:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:42:0x00f4  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:36:0x00e4 -> B:38:0x00e7). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.lagradost.quicknovel.MainAPI
    public java.lang.Object load(java.lang.String r30, kotlin.coroutines.Continuation<? super com.lagradost.quicknovel.LoadResponse> r31) {
        /*
            Method dump skipped, instruction units count: 858
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.KonKonProvider.load(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.KonKonProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: KonKonProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.KonKonProvider$load$3", f = "KonKonProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ KonkonNovelDetails $firstPage;
        final /* synthetic */ List<String> $genresText;
        final /* synthetic */ ReleaseStatus $statusVal;
        final /* synthetic */ String $summaryText;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(KonkonNovelDetails konkonNovelDetails, String str, List<String> list, ReleaseStatus releaseStatus, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$firstPage = konkonNovelDetails;
            this.$summaryText = str;
            this.$genresText = list;
            this.$statusVal = releaseStatus;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = KonKonProvider.this.new AnonymousClass3(this.$firstPage, this.$summaryText, this.$genresText, this.$statusVal, continuation);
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
            KonKonProvider konKonProvider = KonKonProvider.this;
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(konKonProvider, konKonProvider.getCoverUrl(this.$firstPage)));
            streamResponse.setAuthor(this.$firstPage.getAuthorName());
            streamResponse.setSynopsis(this.$summaryText);
            streamResponse.setTags(this.$genresText);
            streamResponse.setStatus(this.$statusVal);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00dd A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:25:0x00de  */
    /* JADX WARN: Code duplicated, block: B:35:0x0112 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:36:0x0113  */
    /* JADX WARN: Code duplicated, block: B:44:0x0162 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:45:0x0163  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C00861 c00861;
        String str2;
        KonKonProvider konKonProvider;
        KonkonChapterDetails data;
        String content;
        Element elementSelectFirst;
        if (continuation instanceof C00861) {
            c00861 = (C00861) continuation;
            if ((c00861.label & Integer.MIN_VALUE) != 0) {
                c00861.label -= Integer.MIN_VALUE;
            } else {
                c00861 = new C00861(continuation);
            }
        } else {
            c00861 = new C00861(continuation);
        }
        Object obj = c00861.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00861.label;
        if (i != 0) {
            if (i != 1) {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                str2 = "script, style";
                elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("article, .reader, .chapter-content");
                if (elementSelectFirst == null) {
                    return 0;
                }
                elementSelectFirst.select(str2).remove();
                return elementSelectFirst.html();
            }
            konKonProvider = (KonKonProvider) c00861.L$0;
            ResultKt.throwOnFailure(obj);
            data = ((KonkonChapterDetailsResponse) konKonProvider.getMapper().readValue(((NiceResponse) obj).getText(), KonkonChapterDetailsResponse.class)).getData();
            if (data == null) {
                return 0;
            }
            if ((Intrinsics.areEqual(data.getLocked(), Boxing.boxBoolean(true)) && !Intrinsics.areEqual(data.isLocked(), Boxing.boxBoolean(true))) || Intrinsics.areEqual(data.getUserHasAccess(), Boxing.boxBoolean(true))) {
                content = data.getContent();
                if (content == null) {
                    return 0;
                }
                Document document = Jsoup.parse(content);
                document.select("script, style").remove();
                return document.body().html();
            }
        }
        ResultKt.throwOnFailure(obj);
        if (StringsKt.startsWith$default(str, this.api + "/api/public/chapters/", false, 2, (Object) null)) {
            Requests app = MainActivity.INSTANCE.getApp();
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to("Referer", getMainUrl() + "/"));
            c00861.L$0 = this;
            c00861.label = 1;
            Object obj2 = Requests.get$default(app, str, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c00861, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            konKonProvider = this;
            data = ((KonkonChapterDetailsResponse) konKonProvider.getMapper().readValue(((NiceResponse) obj).getText(), KonkonChapterDetailsResponse.class)).getData();
            if (data == null) {
                return 0;
            }
            return Intrinsics.areEqual(data.getLocked(), Boxing.boxBoolean(true)) ? "<p>This chapter is locked.</p>" : "<p>This chapter is locked.</p>";
            content = data.getContent();
            if (content == null) {
                return 0;
            }
            Document document2 = Jsoup.parse(content);
            document2.select("script, style").remove();
            return document2.body().html();
        }
        Requests app2 = MainActivity.INSTANCE.getApp();
        c00861.label = 2;
        str2 = "script, style";
        Object obj3 = Requests.get$default(app2, str, null, null, null, null, false, 0, null, 0L, null, false, null, c00861, 4094, null);
        if (obj3 == coroutine_suspended) {
            return coroutine_suspended;
        }
        obj = obj3;
        elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("article, .reader, .chapter-content");
        if (elementSelectFirst == null) {
            return 0;
        }
        elementSelectFirst.select(str2).remove();
        return elementSelectFirst.html();
    }
}
