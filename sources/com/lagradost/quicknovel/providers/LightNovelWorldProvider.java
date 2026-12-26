package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.util.Separators;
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
import com.lagradost.quicknovel.UserReview;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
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
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: LightNovelWorldProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\f\u0018\u00002\u00020\u0001:\u0007ABCDEFGB\u0005¢\u0006\u0002\u0010\u0002J\u0014\u0010,\u001a\b\u0012\u0004\u0012\u00020-0\u0016H\u0086@¢\u0006\u0002\u0010.J\u0018\u0010/\u001a\u0004\u0018\u0001002\u0006\u00101\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u00102J\u0018\u00103\u001a\u0004\u0018\u00010\u00052\u0006\u00101\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u00102J4\u00104\u001a\u0002052\u0006\u00106\u001a\u00020\r2\b\u00107\u001a\u0004\u0018\u00010\u00052\b\u00108\u001a\u0004\u0018\u00010\u00052\b\u00109\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u0010:J,\u0010;\u001a\b\u0012\u0004\u0012\u00020<0\u00162\u0006\u00101\u001a\u00020\u00052\u0006\u00106\u001a\u00020\r2\u0006\u0010=\u001a\u00020\u0007H\u0096@¢\u0006\u0002\u0010>J\u001c\u0010?\u001a\b\u0012\u0004\u0012\u00020-0\u00162\u0006\u0010@\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u00102R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0014\u0010\n\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0018\u0010\f\u001a\u0004\u0018\u00010\rX\u0096\u0004¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u000e\u0010\u000fR\u0014\u0010\u0011\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\tR\u0014\u0010\u0013\u001a\u00020\rX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000fR&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0014\u0010\u001a\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR#\u0010\u001d\u001a\n \u001f*\u0004\u0018\u00010\u001e0\u001e8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\"\u0010#\u001a\u0004\b \u0010!R\u0014\u0010$\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\u001cR\u001a\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050'X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010(\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b)\u0010\u0019R&\u0010*\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b+\u0010\u0019¨\u0006H"}, d2 = {"Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "baseHeaders", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "iconFullScreen", "getIconFullScreen", "iconId", "getIconId", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "novelIdRequired", "Ljava/util/concurrent/ConcurrentHashMap;", "orderBys", "getOrderBys", "tags", "getTags", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "Author", "Comment", "Novel", "PostsResponse", "RelatedResponse", "SearchNovel", "SearchResponseDto", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class LightNovelWorldProvider extends MainAPI {
    private final Integer iconBackgroundId;
    private final String name = "LightNovelWorld";
    private final String mainUrl = "https://lightnovelworld.org";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.light_novel_world;
    private final boolean iconFullScreen = true;
    private final boolean hasReviews = true;
    private final ConcurrentHashMap<String, String> novelIdRequired = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.LightNovelWorldProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final Map<String, String> baseHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"), TuplesKt.to("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8"), TuplesKt.to("Accept-Language", "en-US,en;q=0.9"));
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "all"), TuplesKt.to("Ongoing", "ongoing"), TuplesKt.to("Completed", "completed")});
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "all"), TuplesKt.to("Action", "action"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Anime", "anime"), TuplesKt.to("Arts", "arts"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Eastern", "eastern"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Fan-Fiction", "fan-fiction"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Game", "game"), TuplesKt.to("Gender-Bender", "gender-bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Isekai", "isekai"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Lgbt+", "lgbt+"), TuplesKt.to("Magic", "magic"), TuplesKt.to("Magical-Realism", "magical-realism"), TuplesKt.to("Manhua", "manhua"), TuplesKt.to("Martial-Arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Military", "military"), TuplesKt.to("Modern-Life", "modern-life"), TuplesKt.to("Movies", "movies"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Other", "other"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Realistic-Fiction", "realistic-fiction"), TuplesKt.to("Reincarnation", "reincarnation"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School-Life", "school-life"), TuplesKt.to("Sci-Fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shoujo-Ai", "shoujo-ai"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Shounen-Ai", "shounen-ai"), TuplesKt.to("Slice-Of-Life", "slice-of-life"), TuplesKt.to("Smut", "smut"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("System", "system"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Urban", "urban"), TuplesKt.to("Urban-Life", "urban-life"), TuplesKt.to("Video-Games", "video-games"), TuplesKt.to("War", "war"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("Yuri", "yuri")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("New", "new"), TuplesKt.to("Popular", "popular"), TuplesKt.to("Updates", "updates")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelWorldProvider$getRelated$1, reason: invalid class name */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider", f = "LightNovelWorldProvider.kt", i = {0}, l = {231}, m = "getRelated", n = {"this"}, s = {"L$0"})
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
            return LightNovelWorldProvider.this.getRelated(this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider", f = "LightNovelWorldProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2}, l = {167, 176, 191, 213}, m = "load", n = {"this", "url", "this", "url", "document", "title", "chaptersList", "chaptersUrl", "this", "url", "document", "title", "chaptersList"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4"})
    static final class C00991 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;

        C00991(Continuation<? super C00991> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LightNovelWorldProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider", f = "LightNovelWorldProvider.kt", i = {}, l = {284}, m = "loadHtml", n = {}, s = {})
    static final class C01001 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01001(Continuation<? super C01001> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LightNovelWorldProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider", f = "LightNovelWorldProvider.kt", i = {0, 0}, l = {123}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01011 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01011(Continuation<? super C01011> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LightNovelWorldProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider", f = "LightNovelWorldProvider.kt", i = {0, 0}, l = {256}, m = "loadReviews", n = {"this", "showSpoilers"}, s = {"L$0", "Z$0"})
    static final class C01021 extends ContinuationImpl {
        Object L$0;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C01021(Continuation<? super C01021> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LightNovelWorldProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelWorldProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider", f = "LightNovelWorldProvider.kt", i = {0}, l = {151}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01031 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01031(Continuation<? super C01031> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LightNovelWorldProvider.this.search(null, this);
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
    public Integer getIconBackgroundId() {
        return this.iconBackgroundId;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getIconFullScreen() {
        return this.iconFullScreen;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasReviews() {
        return this.hasReviews;
    }

    private final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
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

    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01011 c01011;
        String str4;
        final LightNovelWorldProvider lightNovelWorldProvider;
        String strAttr;
        String str5 = str3;
        if (continuation instanceof C01011) {
            c01011 = (C01011) continuation;
            if ((c01011.label & Integer.MIN_VALUE) != 0) {
                c01011.label -= Integer.MIN_VALUE;
            } else {
                c01011 = new C01011(continuation);
            }
        } else {
            c01011 = new C01011(continuation);
        }
        Object obj = c01011.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01011.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str6 = str5;
            if (str6 == null || StringsKt.isBlank(str6) || Intrinsics.areEqual(str5, "All")) {
                str5 = "all";
            }
            String str7 = str2;
            String str8 = str;
            str4 = Intrinsics.areEqual(str5, "all") ? getMainUrl() + "/ranking/?page=" + i : getMainUrl() + "/genre-" + str5 + "/?page=" + i + "&order=" + ((str7 == null || StringsKt.isBlank(str7)) ? "popular" : str2) + ((str8 == null || StringsKt.isBlank(str8) || Intrinsics.areEqual(str, "All")) ? "" : "&status=" + str);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.baseHeaders;
            c01011.L$0 = this;
            c01011.L$1 = str4;
            c01011.label = 1;
            obj = Requests.get$default(app, str4, map, null, null, null, false, 0, null, 0L, null, false, null, c01011, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            lightNovelWorldProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01011.L$1;
            lightNovelWorldProvider = (LightNovelWorldProvider) c01011.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.recommendations-grid > div.recommendation-card, .ranking-card, div.novel-item, article.card");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            final String strAttr2 = null;
            searchResponseNewSearchResponse$default = null;
            String strAttr3 = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
            if (strAttr3 != null) {
                Intrinsics.checkNotNull(strAttr3);
                Element elementSelectFirst2 = element.selectFirst("h3, .card-title, .title");
                String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    Element elementSelectFirst3 = element.selectFirst("img");
                    if (elementSelectFirst3 == null || (strAttr = elementSelectFirst3.attr("src")) == null) {
                        Element elementSelectFirst4 = element.selectFirst(".card-cover");
                        if (elementSelectFirst4 != null) {
                            strAttr2 = elementSelectFirst4.attr("data-bg-image");
                        }
                    } else {
                        strAttr2 = strAttr;
                    }
                    LightNovelWorldProvider lightNovelWorldProvider2 = lightNovelWorldProvider;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(lightNovelWorldProvider2, strText, MainAPIKt.fixUrl(lightNovelWorldProvider2, strAttr3), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadMainPage$novels$1$1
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, strAttr2));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (hashSet.add(((SearchResponse) obj2).getUrl())) {
                arrayList2.add(obj2);
            }
        }
        return new HeadMainPageResponse(str4, arrayList2);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01031 c01031;
        final LightNovelWorldProvider lightNovelWorldProvider;
        String str2;
        String str3;
        SearchResponse searchResponseNewSearchResponse$default;
        String string;
        String slug;
        String string2;
        if (continuation instanceof C01031) {
            c01031 = (C01031) continuation;
            if ((c01031.label & Integer.MIN_VALUE) != 0) {
                c01031.label -= Integer.MIN_VALUE;
            } else {
                c01031 = new C01031(continuation);
            }
        } else {
            c01031 = new C01031(continuation);
        }
        Object obj = c01031.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01031.label;
        String str4 = "/";
        String str5 = "/novel/";
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                if ((!StringsKt.isBlank(str)) && (StringsKt.startsWith$default(str, "http://", false, 2, (Object) null) || StringsKt.startsWith$default(str, "https://", false, 2, (Object) null))) {
                    LightNovelWorldProvider lightNovelWorldProvider2 = this;
                    String string3 = StringsKt.trim((CharSequence) StringsKt.replace$default(StringsKt.substringBefore$default(StringsKt.substringAfter$default(str, "/novel/", (String) null, 2, (Object) null), "/", (String) null, 2, (Object) null), "-", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null)).toString();
                    if (StringsKt.isBlank(string3)) {
                        string3 = "Direct Link";
                    }
                    return CollectionsKt.listOf(MainAPIKt.newSearchResponse$default(lightNovelWorldProvider2, string3, str, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LightNovelWorldProvider.search.3
                        @Override // kotlin.jvm.functions.Function1
                        public /* bridge */ /* synthetic */ Unit invoke(SearchResponse searchResponse) {
                            invoke2(searchResponse);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                        public final void invoke2(SearchResponse newSearchResponse) {
                            Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                            newSearchResponse.setPosterUrl(null);
                        }
                    }, 4, null));
                }
                String str6 = getMainUrl() + "/api/search/?q=" + Uri.encode(str);
                Requests app = MainActivity.INSTANCE.getApp();
                Map<String, String> map = this.baseHeaders;
                c01031.L$0 = this;
                c01031.label = 1;
                obj = Requests.get$default(app, str6, map, null, null, null, false, 0, null, 0L, null, false, null, c01031, 4092, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                lightNovelWorldProvider = this;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                lightNovelWorldProvider = (LightNovelWorldProvider) c01031.L$0;
                ResultKt.throwOnFailure(obj);
            }
            List<SearchNovel> novels = ((SearchResponseDto) lightNovelWorldProvider.getMapper().readValue(((NiceResponse) obj).getText(), SearchResponseDto.class)).getNovels();
            if (novels == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (final SearchNovel searchNovel : novels) {
                String title = searchNovel.getTitle();
                if (title == null || (string = StringsKt.trim((CharSequence) title).toString()) == null || (slug = searchNovel.getSlug()) == null || (string2 = StringsKt.trim((CharSequence) slug).toString()) == null) {
                    str2 = str5;
                    str3 = str4;
                    searchResponseNewSearchResponse$default = null;
                } else {
                    str2 = str5;
                    str3 = str4;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(lightNovelWorldProvider, string, lightNovelWorldProvider.getMainUrl() + str2 + string2 + str3, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LightNovelWorldProvider$search$4$1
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
                            String coverPath = searchNovel.getCoverPath();
                            String str7 = null;
                            if (coverPath != null) {
                                LightNovelWorldProvider lightNovelWorldProvider3 = lightNovelWorldProvider;
                                if (!StringsKt.startsWith$default(coverPath, "http", false, 2, (Object) null)) {
                                    coverPath = lightNovelWorldProvider3.getMainUrl() + coverPath;
                                }
                                str7 = coverPath;
                            }
                            newSearchResponse.setPosterUrl(str7);
                        }
                    }, 4, null);
                }
                if (searchResponseNewSearchResponse$default != null) {
                    arrayList.add(searchResponseNewSearchResponse$default);
                }
                str5 = str2;
                str4 = str3;
            }
            return arrayList;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:53:0x01ea  */
    /* JADX WARN: Code duplicated, block: B:57:0x0200  */
    /* JADX WARN: Code duplicated, block: B:59:0x020e  */
    /* JADX WARN: Code duplicated, block: B:60:0x0216  */
    /* JADX WARN: Code duplicated, block: B:64:0x0235  */
    /* JADX WARN: Code duplicated, block: B:73:0x028a  */
    /* JADX WARN: Code duplicated, block: B:75:0x02aa A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:76:0x02ab  */
    /* JADX WARN: Code duplicated, block: B:78:0x02b6  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:81:0x02e0 A[RETURN] */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C00991 c00991;
        String str2;
        Object obj;
        Object obj2;
        LightNovelWorldProvider lightNovelWorldProvider;
        String string;
        StringBuilder sbAppend;
        String str3;
        String str4;
        Object obj3;
        String str5;
        String str6;
        ArrayList arrayList;
        Document document;
        String str7;
        LightNovelWorldProvider lightNovelWorldProvider2;
        String strAttr;
        Element elementLast;
        int iIntValue;
        Iterator<Element> it;
        Continuation continuation2;
        String str8;
        String str9;
        AnonymousClass4 anonymousClass4;
        ArrayList arrayList2;
        String str10;
        Document document2;
        String str11;
        LightNovelWorldProvider lightNovelWorldProvider3;
        Element next;
        String strAttr2;
        Element elementSelectFirst;
        String strText;
        String str12;
        Iterator<Element> it2;
        String str13;
        String strText2;
        Integer intOrNull;
        if (continuation instanceof C00991) {
            c00991 = (C00991) continuation;
            if ((c00991.label & Integer.MIN_VALUE) != 0) {
                c00991.label -= Integer.MIN_VALUE;
            } else {
                c00991 = new C00991(continuation);
            }
        } else {
            c00991 = new C00991(continuation);
        }
        Object objNewStreamResponse$default = c00991.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00991.label;
        if (i != 0) {
            if (i == 1) {
                String str14 = (String) c00991.L$1;
                LightNovelWorldProvider lightNovelWorldProvider4 = (LightNovelWorldProvider) c00991.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                lightNovelWorldProvider = lightNovelWorldProvider4;
                obj = objNewStreamResponse$default;
                str2 = str14;
            } else if (i == 2) {
                String str15 = (String) c00991.L$5;
                ArrayList arrayList3 = (ArrayList) c00991.L$4;
                String str16 = (String) c00991.L$3;
                Document document3 = (Document) c00991.L$2;
                String str17 = (String) c00991.L$1;
                LightNovelWorldProvider lightNovelWorldProvider5 = (LightNovelWorldProvider) c00991.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj3 = coroutine_suspended;
                str7 = str16;
                document = document3;
                str5 = str17;
                str4 = "/";
                lightNovelWorldProvider2 = lightNovelWorldProvider5;
                arrayList = arrayList3;
                str6 = str15;
                Document document4 = ((NiceResponse) objNewStreamResponse$default).getDocument();
                elementLast = document4.select(".pagination-pages option, select#pageSelect option").last();
                if (elementLast != null || (strText2 = elementLast.text()) == null || (intOrNull = StringsKt.toIntOrNull(strText2)) == null) {
                    iIntValue = 1;
                } else {
                    iIntValue = intOrNull.intValue();
                }
                Elements elementsSelect = document4.select(".chapters-grid .chapter-card, .chapter-card");
                Intrinsics.checkNotNull(elementsSelect);
                it = elementsSelect.iterator();
                while (it.hasNext()) {
                    next = it.next();
                    strAttr2 = next.attr("onclick");
                    if (strAttr2 == null) {
                        it2 = it;
                        str13 = str4;
                    } else {
                        Intrinsics.checkNotNull(strAttr2);
                        String strSubstringBefore$default = StringsKt.substringBefore$default(StringsKt.substringAfter$default(strAttr2, "location.href='", (String) null, 2, (Object) null), "'", (String) null, 2, (Object) null);
                        elementSelectFirst = next.selectFirst(".chapter-title, h3");
                        if (elementSelectFirst != null || (strText = elementSelectFirst.text()) == null) {
                            strText = next.text();
                        }
                        str12 = strSubstringBefore$default;
                        it2 = it;
                        str13 = str4;
                        if (!(!StringsKt.isBlank(str12)) && StringsKt.startsWith$default(strSubstringBefore$default, str13, false, 2, (Object) null)) {
                            LightNovelWorldProvider lightNovelWorldProvider6 = lightNovelWorldProvider2;
                            Intrinsics.checkNotNull(strText);
                            arrayList.add(MainAPIKt.newChapterData$default(lightNovelWorldProvider6, StringsKt.trim((CharSequence) strText).toString(), MainAPIKt.fixUrl(lightNovelWorldProvider6, StringsKt.trim((CharSequence) str12).toString()), false, null, 12, null));
                        }
                    }
                    it = it2;
                    str4 = str13;
                }
                continuation2 = null;
                if (iIntValue > 1) {
                    anonymousClass4 = new AnonymousClass4(iIntValue, str6, lightNovelWorldProvider2, arrayList, null);
                    c00991.L$0 = lightNovelWorldProvider2;
                    c00991.L$1 = str5;
                    c00991.L$2 = document;
                    c00991.L$3 = str7;
                    c00991.L$4 = arrayList;
                    c00991.L$5 = null;
                    c00991.label = 3;
                    if (CoroutineScopeKt.coroutineScope(anonymousClass4, c00991) == obj3) {
                        return obj3;
                    }
                    arrayList2 = arrayList;
                    str10 = str7;
                    document2 = document;
                    str11 = str5;
                    lightNovelWorldProvider3 = lightNovelWorldProvider2;
                    arrayList = arrayList2;
                    str8 = str10;
                    document = document2;
                    str9 = str11;
                    lightNovelWorldProvider2 = lightNovelWorldProvider3;
                } else {
                    str8 = str7;
                    str9 = str5;
                }
                AnonymousClass5 anonymousClass5 = new AnonymousClass5(document, lightNovelWorldProvider2, continuation2);
                c00991.L$0 = continuation2;
                c00991.L$1 = continuation2;
                c00991.L$2 = continuation2;
                c00991.L$3 = continuation2;
                c00991.L$4 = continuation2;
                c00991.L$5 = continuation2;
                c00991.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lightNovelWorldProvider2, str8, str9, arrayList, false, anonymousClass5, c00991, 8, null);
                if (objNewStreamResponse$default == obj3) {
                    return obj3;
                }
            } else if (i == 3) {
                arrayList2 = (ArrayList) c00991.L$4;
                str10 = (String) c00991.L$3;
                document2 = (Document) c00991.L$2;
                str11 = (String) c00991.L$1;
                lightNovelWorldProvider3 = (LightNovelWorldProvider) c00991.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj3 = coroutine_suspended;
                continuation2 = null;
                arrayList = arrayList2;
                str8 = str10;
                document = document2;
                str9 = str11;
                lightNovelWorldProvider2 = lightNovelWorldProvider3;
                AnonymousClass5 anonymousClass6 = new AnonymousClass5(document, lightNovelWorldProvider2, continuation2);
                c00991.L$0 = continuation2;
                c00991.L$1 = continuation2;
                c00991.L$2 = continuation2;
                c00991.L$3 = continuation2;
                c00991.L$4 = continuation2;
                c00991.L$5 = continuation2;
                c00991.label = 4;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lightNovelWorldProvider2, str8, str9, arrayList, false, anonymousClass6, c00991, 8, null);
                if (objNewStreamResponse$default == obj3) {
                    return obj3;
                }
            } else {
                if (i != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
            return objNewStreamResponse$default;
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        Map<String, String> map = this.baseHeaders;
        c00991.L$0 = this;
        str2 = str;
        c00991.L$1 = str2;
        c00991.label = 1;
        obj = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, c00991, 4092, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        lightNovelWorldProvider = this;
        Document document5 = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst2 = document5.selectFirst("meta[name=novel-id]");
        if (elementSelectFirst2 != null && (strAttr = elementSelectFirst2.attr("content")) != null) {
            lightNovelWorldProvider.novelIdRequired.put(str2, strAttr);
        }
        Element elementSelectFirst3 = document5.selectFirst("h1.novel-title, meta[property=og:title]");
        if (elementSelectFirst3 == null) {
            return null;
        }
        String strAttr3 = Intrinsics.areEqual(elementSelectFirst3.tagName(), "meta") ? elementSelectFirst3.attr("content") : elementSelectFirst3.text();
        if (strAttr3 == null || (string = StringsKt.trim((CharSequence) strAttr3).toString()) == null) {
            return null;
        }
        ArrayList arrayList4 = new ArrayList();
        if (StringsKt.endsWith$default(str2, "/", false, 2, (Object) null)) {
            sbAppend = new StringBuilder().append(str2);
            str3 = "chapters/";
        } else {
            sbAppend = new StringBuilder().append(str2);
            str3 = "/chapters/";
        }
        String string2 = sbAppend.append(str3).toString();
        Map<String, String> map2 = lightNovelWorldProvider.baseHeaders;
        c00991.L$0 = lightNovelWorldProvider;
        c00991.L$1 = str2;
        c00991.L$2 = document5;
        c00991.L$3 = string;
        c00991.L$4 = arrayList4;
        c00991.L$5 = string2;
        c00991.label = 2;
        str4 = "/";
        LightNovelWorldProvider lightNovelWorldProvider7 = lightNovelWorldProvider;
        Object obj4 = Requests.get$default(MainActivity.INSTANCE.getApp(), string2 + "?page=1", map2, null, null, null, false, 0, null, 0L, null, false, null, c00991, 4092, null);
        obj3 = obj2;
        if (obj4 == obj3) {
            return obj3;
        }
        str5 = str2;
        objNewStreamResponse$default = obj4;
        str6 = string2;
        arrayList = arrayList4;
        document = document5;
        str7 = string;
        lightNovelWorldProvider2 = lightNovelWorldProvider7;
        Document document6 = ((NiceResponse) objNewStreamResponse$default).getDocument();
        elementLast = document6.select(".pagination-pages option, select#pageSelect option").last();
        if (elementLast != null) {
            iIntValue = 1;
        } else {
            iIntValue = 1;
        }
        Elements elementsSelect2 = document6.select(".chapters-grid .chapter-card, .chapter-card");
        Intrinsics.checkNotNull(elementsSelect2);
        it = elementsSelect2.iterator();
        while (it.hasNext()) {
            next = it.next();
            strAttr2 = next.attr("onclick");
            if (strAttr2 == null) {
                it2 = it;
                str13 = str4;
            } else {
                Intrinsics.checkNotNull(strAttr2);
                String strSubstringBefore$default2 = StringsKt.substringBefore$default(StringsKt.substringAfter$default(strAttr2, "location.href='", (String) null, 2, (Object) null), "'", (String) null, 2, (Object) null);
                elementSelectFirst = next.selectFirst(".chapter-title, h3");
                if (elementSelectFirst != null) {
                    strText = next.text();
                } else {
                    strText = next.text();
                }
                str12 = strSubstringBefore$default2;
                it2 = it;
                str13 = str4;
                if (!(!StringsKt.isBlank(str12))) {
                }
            }
            it = it2;
            str4 = str13;
        }
        continuation2 = null;
        if (iIntValue > 1) {
            anonymousClass4 = new AnonymousClass4(iIntValue, str6, lightNovelWorldProvider2, arrayList, null);
            c00991.L$0 = lightNovelWorldProvider2;
            c00991.L$1 = str5;
            c00991.L$2 = document;
            c00991.L$3 = str7;
            c00991.L$4 = arrayList;
            c00991.L$5 = null;
            c00991.label = 3;
            if (CoroutineScopeKt.coroutineScope(anonymousClass4, c00991) == obj3) {
                return obj3;
            }
            arrayList2 = arrayList;
            str10 = str7;
            document2 = document;
            str11 = str5;
            lightNovelWorldProvider3 = lightNovelWorldProvider2;
            arrayList = arrayList2;
            str8 = str10;
            document = document2;
            str9 = str11;
            lightNovelWorldProvider2 = lightNovelWorldProvider3;
        } else {
            str8 = str7;
            str9 = str5;
        }
        AnonymousClass5 anonymousClass7 = new AnonymousClass5(document, lightNovelWorldProvider2, continuation2);
        c00991.L$0 = continuation2;
        c00991.L$1 = continuation2;
        c00991.L$2 = continuation2;
        c00991.L$3 = continuation2;
        c00991.L$4 = continuation2;
        c00991.L$5 = continuation2;
        c00991.label = 4;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(lightNovelWorldProvider2, str8, str9, arrayList, false, anonymousClass7, c00991, 8, null);
        if (objNewStreamResponse$default == obj3) {
            return obj3;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$4, reason: invalid class name */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$4", f = "LightNovelWorldProvider.kt", i = {0}, l = {HttpStatusCodesKt.HTTP_ALREADY_REPORTED}, m = "invokeSuspend", n = {"$this$coroutineScope"}, s = {"L$0"})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ ArrayList<ChapterData> $chaptersList;
        final /* synthetic */ String $chaptersUrl;
        final /* synthetic */ int $maxPage;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        final /* synthetic */ LightNovelWorldProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(int i, String str, LightNovelWorldProvider lightNovelWorldProvider, ArrayList<ChapterData> arrayList, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$maxPage = i;
            this.$chaptersUrl = str;
            this.this$0 = lightNovelWorldProvider;
            this.$chaptersList = arrayList;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = new AnonymousClass4(this.$maxPage, this.$chaptersUrl, this.this$0, this.$chaptersList, continuation);
            anonymousClass4.L$0 = obj;
            return anonymousClass4;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:11:0x0062  */
        /* JADX WARN: Code duplicated, block: B:14:0x0080 A[LOOP:1: B:12:0x007a->B:14:0x0080, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:17:0x00b5 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:21:0x00c8 A[LOOP:0: B:19:0x00c2->B:21:0x00c8, LOOP_END] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:16:0x00b3 -> B:18:0x00b6). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:11:0x0062
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r19) {
            /*
                Method dump skipped, instruction units count: 213
                To view this dump change 'Code comments level' option to 'DEBUG'
            */
            throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.LightNovelWorldProvider.AnonymousClass4.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$5, reason: invalid class name */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$5", f = "LightNovelWorldProvider.kt", i = {}, l = {224}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass5 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ LightNovelWorldProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass5(Document document, LightNovelWorldProvider lightNovelWorldProvider, Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
            this.$document = document;
            this.this$0 = lightNovelWorldProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass5 anonymousClass5 = new AnonymousClass5(this.$document, this.this$0, continuation);
            anonymousClass5.L$0 = obj;
            return anonymousClass5;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass5) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            String strAttr;
            StreamResponse streamResponse;
            String strText;
            String strText2;
            String strText3;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                StreamResponse streamResponse2 = (StreamResponse) this.L$0;
                Element elementSelectFirst = this.$document.selectFirst("p.novel-author > a");
                String string = null;
                streamResponse2.setAuthor((elementSelectFirst == null || (strText3 = elementSelectFirst.text()) == null) ? null : StringsKt.trim((CharSequence) strText3).toString());
                LightNovelWorldProvider lightNovelWorldProvider = this.this$0;
                Element elementSelectFirst2 = this.$document.selectFirst("meta[property=og:image]");
                if (elementSelectFirst2 == null || (strAttr = elementSelectFirst2.attr("content")) == null) {
                    Element elementSelectFirst3 = this.$document.selectFirst("img.novel-cover");
                    strAttr = elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null;
                }
                streamResponse2.setPosterUrl(MainAPIKt.fixUrlNull(lightNovelWorldProvider, strAttr));
                Element elementSelectFirst4 = this.$document.selectFirst("div.summary-content");
                streamResponse2.setSynopsis((elementSelectFirst4 == null || (strText2 = elementSelectFirst4.text()) == null) ? null : StringsKt.trim((CharSequence) strText2).toString());
                Elements elementsSelect = this.$document.select("div.genre-tags > span.genre-tag");
                Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                Elements elements = elementsSelect;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
                Iterator<Element> it = elements.iterator();
                while (it.hasNext()) {
                    String strText4 = it.next().text();
                    Intrinsics.checkNotNullExpressionValue(strText4, "text(...)");
                    String lowerCase = StringsKt.trim((CharSequence) strText4).toString().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (lowerCase.length() > 0) {
                        StringBuilder sb = new StringBuilder();
                        String strValueOf = String.valueOf(lowerCase.charAt(0));
                        Intrinsics.checkNotNull(strValueOf, "null cannot be cast to non-null type java.lang.String");
                        String upperCase = strValueOf.toUpperCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                        StringBuilder sbAppend = sb.append((Object) upperCase);
                        String strSubstring = lowerCase.substring(1);
                        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                        lowerCase = sbAppend.append(strSubstring).toString();
                    }
                    arrayList.add(lowerCase);
                }
                streamResponse2.setTags(arrayList);
                StreamResponse streamResponse3 = streamResponse2;
                Element elementSelectFirst5 = this.$document.selectFirst("span.status-badge");
                if (elementSelectFirst5 != null && (strText = elementSelectFirst5.text()) != null) {
                    string = StringsKt.trim((CharSequence) strText).toString();
                }
                MainAPIKt.setStatus(streamResponse3, string);
                this.L$0 = streamResponse2;
                this.label = 1;
                Object related = this.this$0.getRelated(this);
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
    public final Object getRelated(Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        final LightNovelWorldProvider lightNovelWorldProvider;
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
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String str = getMainUrl() + "/api/recommendations/";
                Requests app = MainActivity.INSTANCE.getApp();
                Map<String, String> map = this.baseHeaders;
                anonymousClass1.L$0 = this;
                anonymousClass1.label = 1;
                Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = obj2;
                lightNovelWorldProvider = this;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                lightNovelWorldProvider = (LightNovelWorldProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(obj);
            }
            List<Novel> novels = ((RelatedResponse) lightNovelWorldProvider.getMapper().readValue(((NiceResponse) obj).getText(), RelatedResponse.class)).getNovels();
            if (novels == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (final Novel novel : novels) {
                String slug = novel.getSlug();
                SearchResponse searchResponseNewSearchResponse$default = null;
                if (slug != null && (title = novel.getTitle()) != null) {
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(lightNovelWorldProvider, title, lightNovelWorldProvider.getMainUrl() + "/novel/" + slug + "/", false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.LightNovelWorldProvider$getRelated$2$1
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, novel.getCoverPath()));
                        }
                    }, 4, null);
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
        C01021 c01021;
        boolean z2;
        LightNovelWorldProvider lightNovelWorldProvider;
        String content;
        String username;
        if (continuation instanceof C01021) {
            c01021 = (C01021) continuation;
            if ((c01021.label & Integer.MIN_VALUE) != 0) {
                c01021.label -= Integer.MIN_VALUE;
            } else {
                c01021 = new C01021(continuation);
            }
        } else {
            c01021 = new C01021(continuation);
        }
        Object obj = c01021.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01021.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                String str2 = this.novelIdRequired.get(str);
                if (str2 == null) {
                    return CollectionsKt.emptyList();
                }
                String str3 = getMainUrl() + "/api/comments/?comment_type=novel&commentable_id=" + str2 + "&sort=newest&page=" + i + "&parent_only=true";
                Requests app = MainActivity.INSTANCE.getApp();
                Map<String, String> map = this.baseHeaders;
                c01021.L$0 = this;
                c01021.Z$0 = z;
                c01021.label = 1;
                Object obj2 = Requests.get$default(app, str3, map, null, null, null, false, 0, null, 0L, null, false, null, c01021, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                z2 = z;
                obj = obj2;
                lightNovelWorldProvider = this;
            } else {
                if (i2 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                z2 = c01021.Z$0;
                lightNovelWorldProvider = (LightNovelWorldProvider) c01021.L$0;
                ResultKt.throwOnFailure(obj);
            }
            List<Comment> comments = ((PostsResponse) lightNovelWorldProvider.getMapper().readValue(((NiceResponse) obj).getText(), PostsResponse.class)).getComments();
            if (comments == null) {
                return CollectionsKt.emptyList();
            }
            List<Comment> list = comments;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            for (Comment comment : list) {
                if (Intrinsics.areEqual(comment.isSpoiler(), Boxing.boxBoolean(true)) && !z2) {
                    content = "Spoiler content hidden";
                } else {
                    content = comment.getContent();
                    if (content == null) {
                        content = "";
                    }
                }
                String str4 = content;
                String createdAt = comment.getCreatedAt();
                String profileImageUrl = null;
                String strReplace$default = createdAt != null ? StringsKt.replace$default(createdAt, "T", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null) : null;
                Author author = comment.getAuthor();
                if (author == null || (username = author.getUsername()) == null) {
                    username = "User";
                }
                String str5 = username;
                LightNovelWorldProvider lightNovelWorldProvider2 = lightNovelWorldProvider;
                Author author2 = comment.getAuthor();
                if (author2 != null) {
                    profileImageUrl = author2.getProfileImageUrl();
                }
                arrayList.add(new UserReview(str4, null, str5, strReplace$default, MainAPIKt.fixUrlNull(lightNovelWorldProvider2, profileImageUrl), null, null));
            }
            return arrayList;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01001 c01001;
        if (continuation instanceof C01001) {
            c01001 = (C01001) continuation;
            if ((c01001.label & Integer.MIN_VALUE) != 0) {
                c01001.label -= Integer.MIN_VALUE;
            } else {
                c01001 = new C01001(continuation);
            }
        } else {
            c01001 = new C01001(continuation);
        }
        Object obj = c01001.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01001.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.baseHeaders;
            c01001.label = 1;
            Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, c01001, 4092, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div.chapter-text, #chapter-content, .chapter-content, #chapter-container");
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select("script, style, .ads, .ad, .advertisement, .chapter-nav").remove();
        Elements elementsSelect = elementSelectFirst.select("> p");
        Intrinsics.checkNotNull(elementsSelect);
        if (!elementsSelect.isEmpty()) {
            return CollectionsKt.joinToString$default(elementsSelect, "", null, null, 0, null, new Function1<Element, CharSequence>() { // from class: com.lagradost.quicknovel.providers.LightNovelWorldProvider.loadHtml.2
                @Override // kotlin.jvm.functions.Function1
                public final CharSequence invoke(Element element) {
                    String strOuterHtml = element.outerHtml();
                    Intrinsics.checkNotNullExpressionValue(strOuterHtml, "outerHtml(...)");
                    return strOuterHtml;
                }
            }, 30, null);
        }
        String strHtml = elementSelectFirst.html();
        Intrinsics.checkNotNull(strHtml);
        if (!StringsKt.isBlank(strHtml)) {
            return strHtml;
        }
        return null;
    }

    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;", "", "novels", "", "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;", "(Ljava/util/List;)V", "getNovels", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class SearchResponseDto {
        private final List<SearchNovel> novels;

        /* JADX WARN: Multi-variable type inference failed */
        public SearchResponseDto() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ SearchResponseDto copy$default(SearchResponseDto searchResponseDto, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = searchResponseDto.novels;
            }
            return searchResponseDto.copy(list);
        }

        public final List<SearchNovel> component1() {
            return this.novels;
        }

        public final SearchResponseDto copy(List<SearchNovel> novels) {
            return new SearchResponseDto(novels);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof SearchResponseDto) && Intrinsics.areEqual(this.novels, ((SearchResponseDto) other).novels);
        }

        public int hashCode() {
            List<SearchNovel> list = this.novels;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "SearchResponseDto(novels=" + this.novels + ")";
        }

        public SearchResponseDto(List<SearchNovel> list) {
            this.novels = list;
        }

        public /* synthetic */ SearchResponseDto(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("novels")
        public final List<SearchNovel> getNovels() {
            return this.novels;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J-\u0010\u000e\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;", "", "title", "", "slug", "coverPath", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCoverPath", "()Ljava/lang/String;", "getSlug", "getTitle", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class SearchNovel {
        private final String coverPath;
        private final String slug;
        private final String title;

        public SearchNovel() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ SearchNovel copy$default(SearchNovel searchNovel, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = searchNovel.title;
            }
            if ((i & 2) != 0) {
                str2 = searchNovel.slug;
            }
            if ((i & 4) != 0) {
                str3 = searchNovel.coverPath;
            }
            return searchNovel.copy(str, str2, str3);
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
        public final String getCoverPath() {
            return this.coverPath;
        }

        public final SearchNovel copy(String title, String slug, String coverPath) {
            return new SearchNovel(title, slug, coverPath);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SearchNovel)) {
                return false;
            }
            SearchNovel searchNovel = (SearchNovel) other;
            return Intrinsics.areEqual(this.title, searchNovel.title) && Intrinsics.areEqual(this.slug, searchNovel.slug) && Intrinsics.areEqual(this.coverPath, searchNovel.coverPath);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.slug;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.coverPath;
            return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "SearchNovel(title=" + this.title + ", slug=" + this.slug + ", coverPath=" + this.coverPath + ")";
        }

        public SearchNovel(String str, String str2, String str3) {
            this.title = str;
            this.slug = str2;
            this.coverPath = str3;
        }

        public /* synthetic */ SearchNovel(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3);
        }

        @JsonProperty("title")
        public final String getTitle() {
            return this.title;
        }

        @JsonProperty("slug")
        public final String getSlug() {
            return this.slug;
        }

        @JsonProperty("cover_path")
        public final String getCoverPath() {
            return this.coverPath;
        }
    }

    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;", "", "novels", "", "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;", "(Ljava/util/List;)V", "getNovels", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class RelatedResponse {
        private final List<Novel> novels;

        /* JADX WARN: Multi-variable type inference failed */
        public RelatedResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ RelatedResponse copy$default(RelatedResponse relatedResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = relatedResponse.novels;
            }
            return relatedResponse.copy(list);
        }

        public final List<Novel> component1() {
            return this.novels;
        }

        public final RelatedResponse copy(List<Novel> novels) {
            return new RelatedResponse(novels);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof RelatedResponse) && Intrinsics.areEqual(this.novels, ((RelatedResponse) other).novels);
        }

        public int hashCode() {
            List<Novel> list = this.novels;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "RelatedResponse(novels=" + this.novels + ")";
        }

        public RelatedResponse(List<Novel> list) {
            this.novels = list;
        }

        public /* synthetic */ RelatedResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("novels")
        public final List<Novel> getNovels() {
            return this.novels;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J-\u0010\u000e\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;", "", "title", "", "slug", "coverPath", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCoverPath", "()Ljava/lang/String;", "getSlug", "getTitle", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class Novel {
        private final String coverPath;
        private final String slug;
        private final String title;

        public Novel() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ Novel copy$default(Novel novel, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = novel.title;
            }
            if ((i & 2) != 0) {
                str2 = novel.slug;
            }
            if ((i & 4) != 0) {
                str3 = novel.coverPath;
            }
            return novel.copy(str, str2, str3);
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
        public final String getCoverPath() {
            return this.coverPath;
        }

        public final Novel copy(String title, String slug, String coverPath) {
            return new Novel(title, slug, coverPath);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Novel)) {
                return false;
            }
            Novel novel = (Novel) other;
            return Intrinsics.areEqual(this.title, novel.title) && Intrinsics.areEqual(this.slug, novel.slug) && Intrinsics.areEqual(this.coverPath, novel.coverPath);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.slug;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.coverPath;
            return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "Novel(title=" + this.title + ", slug=" + this.slug + ", coverPath=" + this.coverPath + ")";
        }

        public Novel(String str, String str2, String str3) {
            this.title = str;
            this.slug = str2;
            this.coverPath = str3;
        }

        public /* synthetic */ Novel(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3);
        }

        @JsonProperty("title")
        public final String getTitle() {
            return this.title;
        }

        @JsonProperty("slug")
        public final String getSlug() {
            return this.slug;
        }

        @JsonProperty("cover_path")
        public final String getCoverPath() {
            return this.coverPath;
        }
    }

    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;", "", "comments", "", "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;", "(Ljava/util/List;)V", "getComments", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class PostsResponse {
        private final List<Comment> comments;

        /* JADX WARN: Multi-variable type inference failed */
        public PostsResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ PostsResponse copy$default(PostsResponse postsResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = postsResponse.comments;
            }
            return postsResponse.copy(list);
        }

        public final List<Comment> component1() {
            return this.comments;
        }

        public final PostsResponse copy(List<Comment> comments) {
            return new PostsResponse(comments);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof PostsResponse) && Intrinsics.areEqual(this.comments, ((PostsResponse) other).comments);
        }

        public int hashCode() {
            List<Comment> list = this.comments;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "PostsResponse(comments=" + this.comments + ")";
        }

        public PostsResponse(List<Comment> list) {
            this.comments = list;
        }

        public /* synthetic */ PostsResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("comments")
        public final List<Comment> getComments() {
            return this.comments;
        }
    }

    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0011\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B5\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0002\u0010\tJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u000fJ>\u0010\u0015\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\bHÆ\u0001¢\u0006\u0002\u0010\u0016J\u0013\u0010\u0017\u001a\u00020\b2\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00068\u0007¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0017\u0010\u0007\u001a\u0004\u0018\u00010\b8\u0007¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u0007\u0010\u000f¨\u0006\u001c"}, d2 = {"Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;", "", "content", "", "createdAt", "author", "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;", "isSpoiler", "", "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;)V", "getAuthor", "()Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;", "getContent", "()Ljava/lang/String;", "getCreatedAt", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class Comment {
        private final Author author;
        private final String content;
        private final String createdAt;
        private final Boolean isSpoiler;

        public Comment() {
            this(null, null, null, null, 15, null);
        }

        public static /* synthetic */ Comment copy$default(Comment comment, String str, String str2, Author author, Boolean bool, int i, Object obj) {
            if ((i & 1) != 0) {
                str = comment.content;
            }
            if ((i & 2) != 0) {
                str2 = comment.createdAt;
            }
            if ((i & 4) != 0) {
                author = comment.author;
            }
            if ((i & 8) != 0) {
                bool = comment.isSpoiler;
            }
            return comment.copy(str, str2, author, bool);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getContent() {
            return this.content;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getCreatedAt() {
            return this.createdAt;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Author getAuthor() {
            return this.author;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Boolean getIsSpoiler() {
            return this.isSpoiler;
        }

        public final Comment copy(String content, String createdAt, Author author, Boolean isSpoiler) {
            return new Comment(content, createdAt, author, isSpoiler);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Comment)) {
                return false;
            }
            Comment comment = (Comment) other;
            return Intrinsics.areEqual(this.content, comment.content) && Intrinsics.areEqual(this.createdAt, comment.createdAt) && Intrinsics.areEqual(this.author, comment.author) && Intrinsics.areEqual(this.isSpoiler, comment.isSpoiler);
        }

        public int hashCode() {
            String str = this.content;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.createdAt;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            Author author = this.author;
            int iHashCode3 = (iHashCode2 + (author == null ? 0 : author.hashCode())) * 31;
            Boolean bool = this.isSpoiler;
            return iHashCode3 + (bool != null ? bool.hashCode() : 0);
        }

        public String toString() {
            return "Comment(content=" + this.content + ", createdAt=" + this.createdAt + ", author=" + this.author + ", isSpoiler=" + this.isSpoiler + ")";
        }

        public Comment(String str, String str2, Author author, Boolean bool) {
            this.content = str;
            this.createdAt = str2;
            this.author = author;
            this.isSpoiler = bool;
        }

        public /* synthetic */ Comment(String str, String str2, Author author, Boolean bool, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : author, (i & 8) != 0 ? null : bool);
        }

        @JsonProperty("content")
        public final String getContent() {
            return this.content;
        }

        @JsonProperty("created_at")
        public final String getCreatedAt() {
            return this.createdAt;
        }

        @JsonProperty("author")
        public final Author getAuthor() {
            return this.author;
        }

        @JsonProperty("is_spoiler")
        public final Boolean isSpoiler() {
            return this.isSpoiler;
        }
    }

    /* JADX INFO: compiled from: LightNovelWorldProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;", "", "username", "", "profileImageUrl", "(Ljava/lang/String;Ljava/lang/String;)V", "getProfileImageUrl", "()Ljava/lang/String;", "getUsername", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class Author {
        private final String profileImageUrl;
        private final String username;

        /* JADX WARN: Multi-variable type inference failed */
        public Author() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ Author copy$default(Author author, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = author.username;
            }
            if ((i & 2) != 0) {
                str2 = author.profileImageUrl;
            }
            return author.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUsername() {
            return this.username;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getProfileImageUrl() {
            return this.profileImageUrl;
        }

        public final Author copy(String username, String profileImageUrl) {
            return new Author(username, profileImageUrl);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Author)) {
                return false;
            }
            Author author = (Author) other;
            return Intrinsics.areEqual(this.username, author.username) && Intrinsics.areEqual(this.profileImageUrl, author.profileImageUrl);
        }

        public int hashCode() {
            String str = this.username;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.profileImageUrl;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "Author(username=" + this.username + ", profileImageUrl=" + this.profileImageUrl + ")";
        }

        public Author(String str, String str2) {
            this.username = str;
            this.profileImageUrl = str2;
        }

        public /* synthetic */ Author(String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2);
        }

        @JsonProperty("username")
        public final String getUsername() {
            return this.username;
        }

        @JsonProperty("profile_image_url")
        public final String getProfileImageUrl() {
            return this.profileImageUrl;
        }
    }
}
