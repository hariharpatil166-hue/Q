package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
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
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.helper.HttpConnection;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: NovelFireProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000h\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\b\u0018\u00002\u00020\u0001:\u0003BCDB\u0005¢\u0006\u0002\u0010\u0002J\u001c\u0010*\u001a\b\u0012\u0004\u0012\u00020+0\u00102\u0006\u0010,\u001a\u00020\u0012H\u0082@¢\u0006\u0002\u0010-J\u0016\u0010.\u001a\b\u0012\u0004\u0012\u00020/0\u00102\u0006\u00100\u001a\u000201H\u0002J\u0016\u00102\u001a\u0002032\u0006\u0010,\u001a\u00020\u0012H\u0096@¢\u0006\u0002\u0010-J\u0018\u00104\u001a\u0004\u0018\u00010\u00122\u0006\u0010,\u001a\u00020\u0012H\u0096@¢\u0006\u0002\u0010-J4\u00105\u001a\u0002062\u0006\u00107\u001a\u00020\n2\b\u00108\u001a\u0004\u0018\u00010\u00122\b\u00109\u001a\u0004\u0018\u00010\u00122\b\u0010:\u001a\u0004\u0018\u00010\u0012H\u0096@¢\u0006\u0002\u0010;J,\u0010<\u001a\b\u0012\u0004\u0012\u00020=0\u00102\u0006\u0010,\u001a\u00020\u00122\u0006\u00107\u001a\u00020\n2\u0006\u0010>\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010?J\u001c\u0010@\u001a\b\u0012\u0004\u0012\u00020/0\u00102\u0006\u0010A\u001a\u00020\u0012H\u0096@¢\u0006\u0002\u0010-R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0014\u0010\r\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR&\u0010\u000f\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00120\u00110\u0010X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0014\u0010\u0015\u001a\u00020\u0012X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R#\u0010\u0018\u001a\n \u001a*\u0004\u0018\u00010\u00190\u00198BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001d\u0010\u001e\u001a\u0004\b\u001b\u0010\u001cR\u0014\u0010\u001f\u001a\u00020\u0012X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0017R\u001a\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00120\"X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010#\u001a\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00120\"X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010$\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00120\u00110\u0010X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\u0014R&\u0010&\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00120\u00110\u0010X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b'\u0010\u0014R\u0014\u0010(\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b)\u0010\u0006¨\u0006E"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelFireProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "nextPostsMap", "Ljava/util/concurrent/ConcurrentHashMap;", "novelIdRequired", "orderBys", "getOrderBys", "tags", "getTags", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "getChapters", "Lcom/lagradost/quicknovel/ChapterData;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "dc", "Lorg/jsoup/nodes/Document;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "ChapterAjaxItem", "ChapterAjaxResponse", "ReviewResponse", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NovelFireProvider extends MainAPI {
    private final String name = "NovelFire";
    private final String mainUrl = "https://novelfire.net";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_novelfire;
    private final boolean usesCloudFlareKiller = true;
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;
    private final boolean hasReviews = true;
    private final ConcurrentHashMap<String, String> novelIdRequired = new ConcurrentHashMap<>();
    private final ConcurrentHashMap<String, String> nextPostsMap = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.NovelFireProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "status-all"), TuplesKt.to("Completed", "status-completed"), TuplesKt.to("Ongoing", "status-ongoing")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Popular", "sort-popular"), TuplesKt.to("New", "sort-new"), TuplesKt.to("Updates", "sort-latest-release")});
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", "all"), TuplesKt.to("Action", "action"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Anime", "anime"), TuplesKt.to("Arts", "arts"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Eastern", "eastern"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Fan-fiction", "fan-fiction"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Game", "game"), TuplesKt.to("Gender-bender", "gender-bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Isekai", "isekai"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Lgbt", "lgbt"), TuplesKt.to("Magic", "magic"), TuplesKt.to("Magical-realism", "magical-realism"), TuplesKt.to("Manhua", "manhua"), TuplesKt.to("Martial-arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Military", "military"), TuplesKt.to("Modern-life", "modern-life"), TuplesKt.to("Movies", "movies"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Other", "other"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Realistic-fiction", "realistic-fiction"), TuplesKt.to("Reincarnation", "reincarnation"), TuplesKt.to("Romance", "romance"), TuplesKt.to("School-life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shoujo-ai", "shoujo-ai"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Shounen-ai", "shounen-ai"), TuplesKt.to("Slice-of-life", "slice-of-life"), TuplesKt.to("Smut", "smut"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("System", "system"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Urban", "urban"), TuplesKt.to("Urban-life", "urban-life"), TuplesKt.to("Video-games", "video-games"), TuplesKt.to("War", "war"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("Yuri", "yuri")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelFireProvider$getChapters$1, reason: invalid class name */
    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelFireProvider", f = "NovelFireProvider.kt", i = {0, 0, 0, 1, 1}, l = {168, 183}, m = "getChapters", n = {"this", "url", "chaptersList", "this", "chaptersList"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1"})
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
            return NovelFireProvider.this.getChapters(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelFireProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelFireProvider", f = "NovelFireProvider.kt", i = {0, 0, 1, 1, 1, 1, 1}, l = {138, 146, 148}, m = "load", n = {"this", "url", "this", "url", "document", "infoDiv", "title"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4"})
    static final class C01341 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C01341(Continuation<? super C01341> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelFireProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelFireProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelFireProvider", f = "NovelFireProvider.kt", i = {}, l = {245}, m = "loadHtml", n = {}, s = {})
    static final class C01351 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01351(Continuation<? super C01351> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelFireProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelFireProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelFireProvider", f = "NovelFireProvider.kt", i = {0, 0}, l = {114}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01361 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01361(Continuation<? super C01361> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelFireProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelFireProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelFireProvider", f = "NovelFireProvider.kt", i = {0, 0}, l = {218}, m = "loadReviews", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01371 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01371(Continuation<? super C01371> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelFireProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelFireProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelFireProvider", f = "NovelFireProvider.kt", i = {0}, l = {254}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01381 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01381(Continuation<? super C01381> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelFireProvider.this.search(null, this);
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
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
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
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01361 c01361;
        String str4;
        final NovelFireProvider novelFireProvider;
        String str5;
        String str6 = str3;
        if (continuation instanceof C01361) {
            c01361 = (C01361) continuation;
            if ((c01361.label & Integer.MIN_VALUE) != 0) {
                c01361.label -= Integer.MIN_VALUE;
            } else {
                c01361 = new C01361(continuation);
            }
        } else {
            c01361 = new C01361(continuation);
        }
        Object obj = c01361.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01361.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str7 = str6;
            if (str7 == null || StringsKt.isBlank(str7) || Intrinsics.areEqual(str6, "All")) {
                str6 = "all";
            }
            String str8 = str2;
            String str9 = (str8 == null || StringsKt.isBlank(str8)) ? "sort-popular" : str2;
            String str10 = str;
            String str11 = (str10 == null || StringsKt.isBlank(str10)) ? "status-all" : str;
            str4 = Intrinsics.areEqual(str6, "all") ? getMainUrl() + "/all-novel?page=" + i + "&sort=" + str9 + "&status=" + str11 : getMainUrl() + "/genre-" + str6 + "/" + str9 + "/" + str11 + "/all-novel?page=" + i;
            Requests app = MainActivity.INSTANCE.getApp();
            c01361.L$0 = this;
            c01361.L$1 = str4;
            c01361.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c01361, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelFireProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01361.L$1;
            novelFireProvider = (NovelFireProvider) c01361.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("li.novel-item, div.novel-item, .novel-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a[title]");
            if (elementSelectFirst == null) {
                elementSelectFirst = element.selectFirst("a[href*='/book/'], a[href*='/novel/']");
            }
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr = elementSelectFirst.attr("href");
                String strAttr2 = elementSelectFirst.attr("title");
                Intrinsics.checkNotNull(strAttr2);
                if (!(!StringsKt.isBlank(strAttr2))) {
                    strAttr2 = null;
                }
                if (strAttr2 == null) {
                    Element elementSelectFirst2 = elementSelectFirst.selectFirst("h4.novel-title, .title, h4");
                    String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                    if (strText != null) {
                        str5 = strText;
                    }
                } else {
                    str5 = strAttr2;
                }
                Intrinsics.checkNotNull(strAttr);
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelFireProvider, str5, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelFireProvider$loadMainPage$returnValue$1$1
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
                        String strAttr3;
                        Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                        NovelFireProvider novelFireProvider2 = this.this$0;
                        Element elementSelectFirst3 = element.selectFirst("img");
                        if (elementSelectFirst3 == null || (strAttr3 = elementSelectFirst3.attr("data-src")) == null) {
                            Element elementSelectFirst4 = element.selectFirst("img");
                            strAttr3 = elementSelectFirst4 != null ? elementSelectFirst4.attr("src") : null;
                        }
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelFireProvider2, strAttr3));
                    }
                }, 4, null);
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

    /* JADX WARN: Code duplicated, block: B:44:0x0131 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C01341 c01341;
        String str2;
        Object obj;
        Object obj2;
        NovelFireProvider novelFireProvider;
        Document document;
        String strText;
        Element elementSelectFirst;
        String str3;
        String str4;
        Element element;
        String strAttr;
        if (continuation instanceof C01341) {
            c01341 = (C01341) continuation;
            if ((c01341.label & Integer.MIN_VALUE) != 0) {
                c01341.label -= Integer.MIN_VALUE;
            } else {
                c01341 = new C01341(continuation);
            }
        } else {
            c01341 = new C01341(continuation);
        }
        Object objNewStreamResponse$default = c01341.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01341.label;
        if (i != 0) {
            if (i == 1) {
                String str5 = (String) c01341.L$1;
                NovelFireProvider novelFireProvider2 = (NovelFireProvider) c01341.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                novelFireProvider = novelFireProvider2;
                obj = objNewStreamResponse$default;
                str2 = str5;
            } else if (i == 2) {
                String str6 = (String) c01341.L$4;
                Element element2 = (Element) c01341.L$3;
                document = (Document) c01341.L$2;
                String str7 = (String) c01341.L$1;
                novelFireProvider = (NovelFireProvider) c01341.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                str4 = str6;
                element = element2;
                str3 = str7;
                NovelFireProvider novelFireProvider3 = novelFireProvider;
                AnonymousClass3 anonymousClass3 = novelFireProvider.new AnonymousClass3(document, element, null);
                c01341.L$0 = null;
                c01341.L$1 = null;
                c01341.L$2 = null;
                c01341.L$3 = null;
                c01341.L$4 = null;
                c01341.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelFireProvider3, str4, str3, (List) objNewStreamResponse$default, false, anonymousClass3, c01341, 8, null);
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
        c01341.L$0 = this;
        str2 = str;
        c01341.L$1 = str2;
        c01341.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01341, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        novelFireProvider = this;
        document = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst2 = document.selectFirst("div.novel-info");
        Element elementSelectFirst3 = document.selectFirst("h1.novel-title");
        if (elementSelectFirst3 == null || (strText = elementSelectFirst3.text()) == null) {
            strText = (elementSelectFirst2 == null || (elementSelectFirst = elementSelectFirst2.selectFirst("h1")) == null) ? null : elementSelectFirst.text();
            if (strText == null) {
                strText = "";
            }
        }
        Element elementSelectFirst4 = document.selectFirst("#novelId");
        if (elementSelectFirst4 != null && (strAttr = elementSelectFirst4.attr("value")) != null) {
            novelFireProvider.novelIdRequired.put(str2, strAttr);
        }
        c01341.L$0 = novelFireProvider;
        c01341.L$1 = str2;
        c01341.L$2 = document;
        c01341.L$3 = elementSelectFirst2;
        c01341.L$4 = strText;
        c01341.label = 2;
        Object chapters = novelFireProvider.getChapters(str2, c01341);
        if (chapters == obj2) {
            return obj2;
        }
        str3 = str2;
        objNewStreamResponse$default = chapters;
        str4 = strText;
        element = elementSelectFirst2;
        NovelFireProvider novelFireProvider4 = novelFireProvider;
        AnonymousClass3 anonymousClass4 = novelFireProvider.new AnonymousClass3(document, element, null);
        c01341.L$0 = null;
        c01341.L$1 = null;
        c01341.L$2 = null;
        c01341.L$3 = null;
        c01341.L$4 = null;
        c01341.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelFireProvider4, str4, str3, (List) objNewStreamResponse$default, false, anonymousClass4, c01341, 8, null);
        if (objNewStreamResponse$default == obj2) {
            return obj2;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelFireProvider$load$3, reason: invalid class name */
    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelFireProvider$load$3", f = "NovelFireProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        final /* synthetic */ Element $infoDiv;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(Document document, Element element, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$document = document;
            this.$infoDiv = element;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = NovelFireProvider.this.new AnonymousClass3(this.$document, this.$infoDiv, continuation);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            String strAttr;
            String strText;
            String strText2;
            Element elementSelectFirst;
            Element elementSelectFirst2;
            Element elementSelectFirst3;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            NovelFireProvider novelFireProvider = NovelFireProvider.this;
            Element elementSelectFirst4 = this.$document.selectFirst("div.fixed-img img");
            String strText3 = null;
            if (elementSelectFirst4 == null || (strAttr = elementSelectFirst4.attr("data-src")) == null) {
                Element elementSelectFirst5 = this.$document.selectFirst("div.fixed-img img");
                strAttr = elementSelectFirst5 != null ? elementSelectFirst5.attr("src") : null;
            }
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelFireProvider, strAttr));
            Element elementSelectFirst6 = this.$document.selectFirst("div.summary .content");
            if (elementSelectFirst6 == null || (strText = elementSelectFirst6.text()) == null) {
                Element elementSelectFirst7 = this.$document.selectFirst("div.summary");
                strText = elementSelectFirst7 != null ? elementSelectFirst7.text() : null;
            }
            streamResponse.setSynopsis(strText);
            Element element = this.$infoDiv;
            if (element == null || (elementSelectFirst3 = element.selectFirst("div.author span")) == null || (strText2 = elementSelectFirst3.text()) == null) {
                Element element2 = this.$infoDiv;
                strText2 = (element2 == null || (elementSelectFirst = element2.selectFirst("div.author a")) == null) ? null : elementSelectFirst.text();
            }
            streamResponse.setAuthor(strText2);
            Elements elementsSelect = this.$document.select("div.categories ul li a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            Elements elements = elementsSelect;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
            Iterator<Element> it = elements.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().text());
            }
            streamResponse.setTags(arrayList);
            StreamResponse streamResponse2 = streamResponse;
            Element element3 = this.$infoDiv;
            if (element3 != null && (elementSelectFirst2 = element3.selectFirst("div.header-stats span:nth-child(1) strong")) != null) {
                strText3 = elementSelectFirst2.text();
            }
            MainAPIKt.setStatus(streamResponse2, strText3);
            streamResponse.setRelated(NovelFireProvider.this.getRelated(this.$document));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:29:0x010f A[Catch: Exception -> 0x0150, TryCatch #0 {Exception -> 0x0150, blocks: (B:27:0x00f7, B:29:0x010f, B:30:0x0115, B:32:0x011b, B:35:0x0128, B:38:0x012f), top: B:62:0x00f7 }] */
    /* JADX WARN: Code duplicated, block: B:32:0x011b A[Catch: Exception -> 0x0150, TryCatch #0 {Exception -> 0x0150, blocks: (B:27:0x00f7, B:29:0x010f, B:30:0x0115, B:32:0x011b, B:35:0x0128, B:38:0x012f), top: B:62:0x00f7 }] */
    /* JADX WARN: Code duplicated, block: B:46:0x0190 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:47:0x0191  */
    /* JADX WARN: Code duplicated, block: B:51:0x01b3  */
    /* JADX WARN: Code duplicated, block: B:56:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:58:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:71:0x01c2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:73:0x01ad A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:84:? A[RETURN, SYNTHETIC] */
    public final Object getChapters(String str, Continuation<? super List<ChapterData>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        ArrayList arrayList;
        Object obj;
        NovelFireProvider novelFireProvider;
        String str2;
        List list;
        NovelFireProvider novelFireProvider2;
        Object obj2;
        List list2;
        Object obj3;
        Object obj4;
        NovelFireProvider novelFireProvider3;
        List<ChapterAjaxItem> data;
        String title;
        String url;
        String strAttr;
        Element elementSelectFirst;
        String strText;
        String str3 = str;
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
        Object obj5 = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj5);
            String strSubstringAfterLast$default = StringsKt.substringAfterLast$default(StringsKt.removeSuffix(str3, (CharSequence) "/"), "/", (String) null, 2, (Object) null);
            ArrayList arrayList2 = new ArrayList();
            try {
                Requests app = MainActivity.INSTANCE.getApp();
                String str4 = getMainUrl() + "/listChapterDataAjax";
                Map mapMapOf = MapsKt.mapOf(TuplesKt.to("slug", strSubstringAfterLast$default));
                Map mapMapOf2 = MapsKt.mapOf(TuplesKt.to("X-Requested-With", "XMLHttpRequest"), TuplesKt.to(HttpConnection.CONTENT_TYPE, "application/x-www-form-urlencoded; charset=UTF-8"));
                anonymousClass1.L$0 = this;
                anonymousClass1.L$1 = str3;
                anonymousClass1.L$2 = arrayList2;
                anonymousClass1.label = 1;
                arrayList = arrayList2;
                try {
                    Object objPost$default = Requests.post$default(app, str4, mapMapOf2, null, null, null, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 65500, null);
                    obj = coroutine_suspended;
                    if (objPost$default == obj) {
                        return obj;
                    }
                    novelFireProvider2 = this;
                    obj2 = objPost$default;
                    list2 = arrayList;
                    data = ((ChapterAjaxResponse) novelFireProvider2.getMapper().readValue(((NiceResponse) obj2).getText(), ChapterAjaxResponse.class)).getData();
                    if (data != null) {
                        return list2;
                    }
                    for (ChapterAjaxItem chapterAjaxItem : data) {
                        title = chapterAjaxItem.getTitle();
                        if (title != null) {
                            list2.add(MainAPIKt.newChapterData$default(novelFireProvider2, StringsKt.trim((CharSequence) title).toString(), MainAPIKt.fixUrl(novelFireProvider2, url), false, null, 12, null));
                        }
                    }
                    return list2;
                } catch (Exception unused) {
                    obj = coroutine_suspended;
                    novelFireProvider = this;
                    str2 = str3;
                    list = arrayList;
                    Requests app2 = MainActivity.INSTANCE.getApp();
                    anonymousClass1.L$0 = novelFireProvider;
                    anonymousClass1.L$1 = list;
                    anonymousClass1.L$2 = null;
                    anonymousClass1.label = 2;
                    obj3 = obj;
                    obj4 = Requests.get$default(app2, str2, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                    if (obj4 == obj3) {
                        return obj3;
                    }
                    novelFireProvider3 = novelFireProvider;
                    obj5 = obj4;
                    Elements elementsSelect = ((NiceResponse) obj5).getDocument().select("ul.chapter-list li a");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                    for (Element element : elementsSelect) {
                        strAttr = element.attr("href");
                        if (strAttr == null) {
                            Intrinsics.checkNotNull(strAttr);
                            elementSelectFirst = element.selectFirst(".chapter-title");
                            if (elementSelectFirst != null) {
                                strText = element.text();
                            } else {
                                strText = element.text();
                            }
                            NovelFireProvider novelFireProvider4 = novelFireProvider3;
                            Intrinsics.checkNotNull(strText);
                            list.add(MainAPIKt.newChapterData$default(novelFireProvider4, StringsKt.trim((CharSequence) strText).toString(), MainAPIKt.fixUrl(novelFireProvider4, strAttr), false, null, 12, null));
                        }
                    }
                    return list;
                }
            } catch (Exception unused2) {
                arrayList = arrayList2;
                obj = coroutine_suspended;
            }
        } else {
            if (i == 1) {
                list = (List) anonymousClass1.L$2;
                String str5 = (String) anonymousClass1.L$1;
                NovelFireProvider novelFireProvider5 = (NovelFireProvider) anonymousClass1.L$0;
                try {
                    ResultKt.throwOnFailure(obj5);
                    novelFireProvider2 = novelFireProvider5;
                    obj = coroutine_suspended;
                    list2 = list;
                    str3 = str5;
                    obj2 = obj5;
                    try {
                        data = ((ChapterAjaxResponse) novelFireProvider2.getMapper().readValue(((NiceResponse) obj2).getText(), ChapterAjaxResponse.class)).getData();
                        if (data != null) {
                            return list2;
                        }
                        while (r4.hasNext()) {
                            title = chapterAjaxItem.getTitle();
                            if (title != null && (url = chapterAjaxItem.getUrl()) != null) {
                                list2.add(MainAPIKt.newChapterData$default(novelFireProvider2, StringsKt.trim((CharSequence) title).toString(), MainAPIKt.fixUrl(novelFireProvider2, url), false, null, 12, null));
                            }
                        }
                        return list2;
                    } catch (Exception unused3) {
                        str2 = str3;
                        list = list2;
                        novelFireProvider = novelFireProvider2;
                        Requests app3 = MainActivity.INSTANCE.getApp();
                        anonymousClass1.L$0 = novelFireProvider;
                        anonymousClass1.L$1 = list;
                        anonymousClass1.L$2 = null;
                        anonymousClass1.label = 2;
                        obj3 = obj;
                        obj4 = Requests.get$default(app3, str2, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                        if (obj4 == obj3) {
                            return obj3;
                        }
                        novelFireProvider3 = novelFireProvider;
                        obj5 = obj4;
                        Elements elementsSelect2 = ((NiceResponse) obj5).getDocument().select("ul.chapter-list li a");
                        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                        while (r2.hasNext()) {
                            strAttr = element.attr("href");
                            if (strAttr == null) {
                                Intrinsics.checkNotNull(strAttr);
                                elementSelectFirst = element.selectFirst(".chapter-title");
                                if (elementSelectFirst != null) {
                                    strText = element.text();
                                } else {
                                    strText = element.text();
                                }
                                NovelFireProvider novelFireProvider6 = novelFireProvider3;
                                Intrinsics.checkNotNull(strText);
                                list.add(MainAPIKt.newChapterData$default(novelFireProvider6, StringsKt.trim((CharSequence) strText).toString(), MainAPIKt.fixUrl(novelFireProvider6, strAttr), false, null, 12, null));
                            }
                        }
                        return list;
                    }
                } catch (Exception unused4) {
                    str2 = str5;
                    novelFireProvider = novelFireProvider5;
                    obj = coroutine_suspended;
                    Requests app4 = MainActivity.INSTANCE.getApp();
                    anonymousClass1.L$0 = novelFireProvider;
                    anonymousClass1.L$1 = list;
                    anonymousClass1.L$2 = null;
                    anonymousClass1.label = 2;
                    obj3 = obj;
                    obj4 = Requests.get$default(app4, str2, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                    if (obj4 == obj3) {
                        return obj3;
                    }
                    novelFireProvider3 = novelFireProvider;
                    obj5 = obj4;
                    Elements elementsSelect3 = ((NiceResponse) obj5).getDocument().select("ul.chapter-list li a");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
                    while (r2.hasNext()) {
                        strAttr = element.attr("href");
                        if (strAttr == null) {
                            Intrinsics.checkNotNull(strAttr);
                            elementSelectFirst = element.selectFirst(".chapter-title");
                            if (elementSelectFirst != null) {
                                strText = element.text();
                            } else {
                                strText = element.text();
                            }
                            NovelFireProvider novelFireProvider7 = novelFireProvider3;
                            Intrinsics.checkNotNull(strText);
                            list.add(MainAPIKt.newChapterData$default(novelFireProvider7, StringsKt.trim((CharSequence) strText).toString(), MainAPIKt.fixUrl(novelFireProvider7, strAttr), false, null, 12, null));
                        }
                    }
                    return list;
                }
            }
            if (i != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            list = (List) anonymousClass1.L$1;
            novelFireProvider3 = (NovelFireProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(obj5);
        }
        Elements elementsSelect4 = ((NiceResponse) obj5).getDocument().select("ul.chapter-list li a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
        while (r2.hasNext()) {
            strAttr = element.attr("href");
            if (strAttr == null) {
                Intrinsics.checkNotNull(strAttr);
                elementSelectFirst = element.selectFirst(".chapter-title");
                if (elementSelectFirst != null || (strText = elementSelectFirst.text()) == null) {
                    strText = element.text();
                }
                NovelFireProvider novelFireProvider8 = novelFireProvider3;
                Intrinsics.checkNotNull(strText);
                list.add(MainAPIKt.newChapterData$default(novelFireProvider8, StringsKt.trim((CharSequence) strText).toString(), MainAPIKt.fixUrl(novelFireProvider8, strAttr), false, null, 12, null));
            }
        }
        return list;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<SearchResponse> getRelated(Document dc) {
        Elements elementsSelect = dc.select("div.section-body > ul.novel-list > li");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst2 = element.selectFirst("h5");
                String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelFireProvider$getRelated$1$1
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
                            String strAttr2;
                            Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                            NovelFireProvider novelFireProvider = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            if (elementSelectFirst3 == null || (strAttr2 = elementSelectFirst3.attr("data-src")) == null) {
                                Element elementSelectFirst4 = element.selectFirst("img");
                                strAttr2 = elementSelectFirst4 != null ? elementSelectFirst4.attr("src") : null;
                            }
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelFireProvider, strAttr2));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadReviews(String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) throws Throwable {
        C01371 c01371;
        NovelFireProvider novelFireProvider;
        String str2 = str;
        if (continuation instanceof C01371) {
            c01371 = (C01371) continuation;
            if ((c01371.label & Integer.MIN_VALUE) != 0) {
                c01371.label -= Integer.MIN_VALUE;
            } else {
                c01371 = new C01371(continuation);
            }
        } else {
            c01371 = new C01371(continuation);
        }
        Object obj = c01371.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01371.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                String str3 = this.novelIdRequired.get(str2);
                if (str3 == null) {
                    return CollectionsKt.emptyList();
                }
                String str4 = getMainUrl() + "/action/ajax/reviews?posts_id=" + str3 + "&page=" + i;
                Requests app = MainActivity.INSTANCE.getApp();
                c01371.L$0 = this;
                c01371.L$1 = str2;
                c01371.label = 1;
                obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c01371, 4094, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                novelFireProvider = this;
            } else {
                if (i2 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str2 = (String) c01371.L$1;
                novelFireProvider = (NovelFireProvider) c01371.L$0;
                ResultKt.throwOnFailure(obj);
            }
            ReviewResponse reviewResponse = (ReviewResponse) novelFireProvider.getMapper().readValue(((NiceResponse) obj).getText(), ReviewResponse.class);
            String nextPosts = reviewResponse.getNextPosts();
            if (nextPosts != null) {
                novelFireProvider.nextPostsMap.put(str2, nextPosts);
            }
            String content = reviewResponse.getContent();
            if (content == null) {
                content = "";
            }
            Elements elementsSelect = Jsoup.parse(content).select("li.review-item");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            ArrayList arrayList = new ArrayList();
            for (Element element : elementsSelect) {
                Element elementSelectFirst = element.selectFirst("div.review-content");
                Object userReview = null;
                String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    Element elementSelectFirst2 = element.selectFirst("div.user-name");
                    String strText2 = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                    if (strText2 == null) {
                        strText2 = "User";
                    } else {
                        Intrinsics.checkNotNull(strText2);
                    }
                    String str5 = strText2;
                    Element elementSelectFirst3 = element.selectFirst("div.user-avatar img");
                    String strAttr = elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null;
                    Element elementSelectFirst4 = element.selectFirst("span.review-time");
                    userReview = new UserReview(strText, null, str5, elementSelectFirst4 != null ? elementSelectFirst4.text() : null, MainAPIKt.fixUrlNull(novelFireProvider, strAttr), null, null);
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

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01351 c01351;
        if (continuation instanceof C01351) {
            c01351 = (C01351) continuation;
            if ((c01351.label & Integer.MIN_VALUE) != 0) {
                c01351.label -= Integer.MIN_VALUE;
            } else {
                c01351 = new C01351(continuation);
            }
        } else {
            c01351 = new C01351(continuation);
        }
        Object obj = c01351.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01351.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01351.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01351, 4094, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div.chapter-content");
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select("script, style, div.ad-container, .ads").remove();
        return elementSelectFirst.html();
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0104 A[PHI: r5
      0x0104: PHI (r5v6 java.lang.String) = (r5v5 java.lang.String), (r5v11 java.lang.String) binds: [B:28:0x00f1, B:33:0x0101] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01381 c01381;
        final NovelFireProvider novelFireProvider;
        if (continuation instanceof C01381) {
            c01381 = (C01381) continuation;
            if ((c01381.label & Integer.MIN_VALUE) != 0) {
                c01381.label -= Integer.MIN_VALUE;
            } else {
                c01381 = new C01381(continuation);
            }
        } else {
            c01381 = new C01381(continuation);
        }
        Object obj = c01381.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01381.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String strEncode = Uri.encode(StringsKt.trim((CharSequence) str).toString());
            Intrinsics.checkNotNullExpressionValue(strEncode, "encode(...)");
            String str2 = getMainUrl() + "/search?keyword=" + StringsKt.replace$default(strEncode, "%20", "+", false, 4, (Object) null);
            Requests app = MainActivity.INSTANCE.getApp();
            c01381.L$0 = this;
            c01381.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01381, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelFireProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelFireProvider = (NovelFireProvider) c01381.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("li.novel-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a[title]");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (elementSelectFirst != null) {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strAttr = elementSelectFirst.attr("href");
                String strAttr2 = elementSelectFirst.attr("title");
                Intrinsics.checkNotNull(strAttr2);
                if (strAttr2.length() <= 0) {
                    strAttr2 = null;
                }
                if (strAttr2 == null) {
                    Element elementSelectFirst2 = element.selectFirst("h4.novel-title");
                    strAttr2 = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                    if (strAttr2 != null) {
                        Intrinsics.checkNotNull(strAttr);
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelFireProvider, strAttr2, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelFireProvider$search$2$1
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
                                String strAttr3;
                                Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                                NovelFireProvider novelFireProvider2 = this.this$0;
                                Element elementSelectFirst3 = element.selectFirst("img");
                                if (elementSelectFirst3 == null || (strAttr3 = elementSelectFirst3.attr("data-src")) == null) {
                                    Element elementSelectFirst4 = element.selectFirst("img");
                                    strAttr3 = elementSelectFirst4 != null ? elementSelectFirst4.attr("src") : null;
                                }
                                newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelFireProvider2, strAttr3));
                            }
                        }, 4, null);
                    }
                } else {
                    Intrinsics.checkNotNull(strAttr);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelFireProvider, strAttr2, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelFireProvider$search$2$1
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
                            String strAttr3;
                            Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                            NovelFireProvider novelFireProvider2 = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            if (elementSelectFirst3 == null || (strAttr3 = elementSelectFirst3.attr("data-src")) == null) {
                                Element elementSelectFirst4 = element.selectFirst("img");
                                strAttr3 = elementSelectFirst4 != null ? elementSelectFirst4.attr("src") : null;
                            }
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelFireProvider2, strAttr3));
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelFireProvider$ChapterAjaxResponse;", "", "data", "", "Lcom/lagradost/quicknovel/providers/NovelFireProvider$ChapterAjaxItem;", "(Ljava/util/List;)V", "getData", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChapterAjaxResponse {
        private final List<ChapterAjaxItem> data;

        /* JADX WARN: Multi-variable type inference failed */
        public ChapterAjaxResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ChapterAjaxResponse copy$default(ChapterAjaxResponse chapterAjaxResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = chapterAjaxResponse.data;
            }
            return chapterAjaxResponse.copy(list);
        }

        public final List<ChapterAjaxItem> component1() {
            return this.data;
        }

        public final ChapterAjaxResponse copy(List<ChapterAjaxItem> data) {
            return new ChapterAjaxResponse(data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ChapterAjaxResponse) && Intrinsics.areEqual(this.data, ((ChapterAjaxResponse) other).data);
        }

        public int hashCode() {
            List<ChapterAjaxItem> list = this.data;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "ChapterAjaxResponse(data=" + this.data + ")";
        }

        public ChapterAjaxResponse(List<ChapterAjaxItem> list) {
            this.data = list;
        }

        public /* synthetic */ ChapterAjaxResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("data")
        public final List<ChapterAjaxItem> getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelFireProvider$ChapterAjaxItem;", "", "title", "", "url", "(Ljava/lang/String;Ljava/lang/String;)V", "getTitle", "()Ljava/lang/String;", "getUrl", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChapterAjaxItem {
        private final String title;
        private final String url;

        /* JADX WARN: Multi-variable type inference failed */
        public ChapterAjaxItem() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ ChapterAjaxItem copy$default(ChapterAjaxItem chapterAjaxItem, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = chapterAjaxItem.title;
            }
            if ((i & 2) != 0) {
                str2 = chapterAjaxItem.url;
            }
            return chapterAjaxItem.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        public final ChapterAjaxItem copy(String title, String url) {
            return new ChapterAjaxItem(title, url);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ChapterAjaxItem)) {
                return false;
            }
            ChapterAjaxItem chapterAjaxItem = (ChapterAjaxItem) other;
            return Intrinsics.areEqual(this.title, chapterAjaxItem.title) && Intrinsics.areEqual(this.url, chapterAjaxItem.url);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.url;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "ChapterAjaxItem(title=" + this.title + ", url=" + this.url + ")";
        }

        public ChapterAjaxItem(String str, String str2) {
            this.title = str;
            this.url = str2;
        }

        public /* synthetic */ ChapterAjaxItem(String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2);
        }

        @JsonProperty("title")
        public final String getTitle() {
            return this.title;
        }

        @JsonProperty("url")
        public final String getUrl() {
            return this.url;
        }
    }

    /* JADX INFO: compiled from: NovelFireProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelFireProvider$ReviewResponse;", "", "content", "", "nextPosts", "(Ljava/lang/String;Ljava/lang/String;)V", "getContent", "()Ljava/lang/String;", "getNextPosts", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ReviewResponse {
        private final String content;
        private final String nextPosts;

        /* JADX WARN: Multi-variable type inference failed */
        public ReviewResponse() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ ReviewResponse copy$default(ReviewResponse reviewResponse, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = reviewResponse.content;
            }
            if ((i & 2) != 0) {
                str2 = reviewResponse.nextPosts;
            }
            return reviewResponse.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getContent() {
            return this.content;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getNextPosts() {
            return this.nextPosts;
        }

        public final ReviewResponse copy(String content, String nextPosts) {
            return new ReviewResponse(content, nextPosts);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ReviewResponse)) {
                return false;
            }
            ReviewResponse reviewResponse = (ReviewResponse) other;
            return Intrinsics.areEqual(this.content, reviewResponse.content) && Intrinsics.areEqual(this.nextPosts, reviewResponse.nextPosts);
        }

        public int hashCode() {
            String str = this.content;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.nextPosts;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "ReviewResponse(content=" + this.content + ", nextPosts=" + this.nextPosts + ")";
        }

        public ReviewResponse(String str, String str2) {
            this.content = str;
            this.nextPosts = str2;
        }

        public /* synthetic */ ReviewResponse(String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2);
        }

        @JsonProperty("content")
        public final String getContent() {
            return this.content;
        }

        @JsonProperty("next_posts")
        public final String getNextPosts() {
            return this.nextPosts;
        }
    }
}
