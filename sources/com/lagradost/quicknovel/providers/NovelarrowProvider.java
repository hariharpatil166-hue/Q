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
import java.util.Collection;
import java.util.List;
import java.util.Locale;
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
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: NovelarrowProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u000f\u0018\u00002\u00020\u0001:\n<=>?@ABCDEB\u0005¢\u0006\u0002\u0010\u0002J\u001c\u0010#\u001a\b\u0012\u0004\u0012\u00020$0\u000e2\u0006\u0010%\u001a\u00020\u0010H\u0082@¢\u0006\u0002\u0010&J\u0016\u0010'\u001a\b\u0012\u0004\u0012\u00020(0\u000e2\u0006\u0010)\u001a\u00020*H\u0002J\u0018\u0010+\u001a\u0004\u0018\u00010,2\u0006\u0010-\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010&J\u0018\u0010.\u001a\u0004\u0018\u00010\u00102\u0006\u0010-\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010&J4\u0010/\u001a\u0002002\u0006\u00101\u001a\u00020\n2\b\u00102\u001a\u0004\u0018\u00010\u00102\b\u00103\u001a\u0004\u0018\u00010\u00102\b\u00104\u001a\u0004\u0018\u00010\u0010H\u0096@¢\u0006\u0002\u00105J,\u00106\u001a\b\u0012\u0004\u0012\u0002070\u000e2\u0006\u0010-\u001a\u00020\u00102\u0006\u00101\u001a\u00020\n2\u0006\u00108\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u00109J\u001c\u0010:\u001a\b\u0012\u0004\u0012\u00020(0\u000e2\u0006\u0010;\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010&R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR&\u0010\r\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R#\u0010\u0016\u001a\n \u0018*\u0004\u0018\u00010\u00170\u00178BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001b\u0010\u001c\u001a\u0004\b\u0019\u0010\u001aR\u0014\u0010\u001d\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0015R&\u0010\u001f\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0012R\u0014\u0010!\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u0006¨\u0006F"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "tags", "getTags", "usesCloudFlareKiller", "getUsesCloudFlareKiller", "getChapters", "Lcom/lagradost/quicknovel/ChapterData;", "slug", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "dc", "Lorg/jsoup/nodes/Document;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "ChapterInfo", "ChapterItemWrapper", "ChapterResponse", "ChaptersResponse", "ChaptersResponseNested", "DisqusUser", "MainPageResponse", "NovelInfo", "ReviewItem", "ReviewResponse", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NovelarrowProvider extends MainAPI {
    private final String name = "Novel Arrow";
    private final String mainUrl = "https://novelarrow.com";
    private final boolean hasMainPage = true;
    private final boolean usesCloudFlareKiller = true;
    private final int iconId = R.drawable.icon_novelarrow;
    private final boolean hasReviews = true;

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.NovelarrowProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Popular this week", "POPULAR"), TuplesKt.to("Last updated", ""), TuplesKt.to("Recently added", "NEW"), TuplesKt.to("Top (most viewed)", "ALL_TIME"), TuplesKt.to("Top rated", "RATING"), TuplesKt.to("Most chapters", "CHAPTERS")});
    private final List<Pair<String, String>> tags = CollectionsKt.plus((Collection) CollectionsKt.listOf(TuplesKt.to("All", "")), (Iterable) CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Action", "action"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Adventurei", "adventurei"), TuplesKt.to("Anime & Comics", "anime & comics"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Eastern", "eastern"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Fan-fiction", "fan-fiction"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Game", "game"), TuplesKt.to("Gender Bender", "gender bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Isekai", "isekai"), TuplesKt.to("Josei", "josei"), TuplesKt.to("LGBT+", "lgbt+"), TuplesKt.to("LitRPG", "litrpg"), TuplesKt.to("Magic", "magic"), TuplesKt.to("Magical Realism", "magical realism"), TuplesKt.to("Martial Arts", "martial arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Military", "military"), TuplesKt.to("Modern Life", "modern life"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Other", "other"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Realistic", "realistic"), TuplesKt.to("Reincarnation", "reincarnation"), TuplesKt.to("Romance", "romance"), TuplesKt.to("Romancel", "romancel"), TuplesKt.to("School Life", "school life"), TuplesKt.to("Sci-Fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shoujo Ai", "shoujo ai"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Shounen Ai", "shounen ai"), TuplesKt.to("Slice of Life", "slice of life"), TuplesKt.to("Smut", "smut"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("System", "system"), TuplesKt.to("Thriller", "thriller"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Urban", "urban"), TuplesKt.to("Video Games", "video games"), TuplesKt.to("War", "war"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("Yuri", "yuri")}));

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelarrowProvider$getChapters$1, reason: invalid class name */
    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelarrowProvider", f = "NovelarrowProvider.kt", i = {0, 0}, l = {144}, m = "getChapters", n = {"this", "slug"}, s = {"L$0", "L$1"})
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
            return NovelarrowProvider.this.getChapters(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelarrowProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelarrowProvider", f = "NovelarrowProvider.kt", i = {0, 0, 1, 1, 1, 1}, l = {170, 178, 180}, m = "load", n = {"this", "url", "this", "url", "document", "title"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3"})
    static final class C01501 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C01501(Continuation<? super C01501> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelarrowProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelarrowProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelarrowProvider", f = "NovelarrowProvider.kt", i = {0, 0}, l = {241, 256}, m = "loadHtml", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01511 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01511(Continuation<? super C01511> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelarrowProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelarrowProvider", f = "NovelarrowProvider.kt", i = {0, 0, 0, 0, 1, 1}, l = {115, 130}, m = "loadMainPage", n = {"this", "cleanCategory", "apiUrl", "page", "this", "url"}, s = {"L$0", "L$1", "L$2", "I$0", "L$0", "L$1"})
    static final class C01521 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C01521(Continuation<? super C01521> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelarrowProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelarrowProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelarrowProvider", f = "NovelarrowProvider.kt", i = {0, 0}, l = {211}, m = "loadReviews", n = {"this", "showSpoilers"}, s = {"L$0", "Z$0"})
    static final class C01531 extends ContinuationImpl {
        Object L$0;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C01531(Continuation<? super C01531> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelarrowProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelarrowProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelarrowProvider", f = "NovelarrowProvider.kt", i = {0}, l = {265}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01541 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01541(Continuation<? super C01541> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelarrowProvider.this.search(null, this);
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
    public boolean getUsesCloudFlareKiller() {
        return this.usesCloudFlareKiller;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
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

    /* JADX WARN: Code duplicated, block: B:101:0x016c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:104:0x0120 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x0113 A[Catch: Exception -> 0x017e, TryCatch #1 {Exception -> 0x017e, blocks: (B:42:0x00fb, B:44:0x0113, B:45:0x0120, B:47:0x0126, B:55:0x016c, B:50:0x0134, B:53:0x013b, B:56:0x0170, B:58:0x0177, B:57:0x0173), top: B:90:0x00fb }] */
    /* JADX WARN: Code duplicated, block: B:47:0x0126 A[Catch: Exception -> 0x017e, TryCatch #1 {Exception -> 0x017e, blocks: (B:42:0x00fb, B:44:0x0113, B:45:0x0120, B:47:0x0126, B:55:0x016c, B:50:0x0134, B:53:0x013b, B:56:0x0170, B:58:0x0177, B:57:0x0173), top: B:90:0x00fb }] */
    /* JADX WARN: Code duplicated, block: B:49:0x0132  */
    /* JADX WARN: Code duplicated, block: B:57:0x0173 A[Catch: Exception -> 0x017e, TryCatch #1 {Exception -> 0x017e, blocks: (B:42:0x00fb, B:44:0x0113, B:45:0x0120, B:47:0x0126, B:55:0x016c, B:50:0x0134, B:53:0x013b, B:56:0x0170, B:58:0x0177, B:57:0x0173), top: B:90:0x00fb }] */
    /* JADX WARN: Code duplicated, block: B:65:0x01d4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:66:0x01d5  */
    /* JADX WARN: Code duplicated, block: B:70:0x01fa  */
    /* JADX WARN: Code duplicated, block: B:72:0x0208  */
    /* JADX WARN: Code duplicated, block: B:73:0x020f  */
    /* JADX WARN: Code duplicated, block: B:75:0x0212  */
    /* JADX WARN: Code duplicated, block: B:76:0x0214  */
    /* JADX WARN: Code duplicated, block: B:78:0x021f  */
    /* JADX WARN: Code duplicated, block: B:79:0x0226  */
    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    /* JADX WARN: Code duplicated, block: B:82:0x022b  */
    /* JADX WARN: Code duplicated, block: B:97:0x024a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:0x01f4 A[SYNTHETIC] */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01521 c01521;
        Object obj;
        String str4;
        final NovelarrowProvider novelarrowProvider;
        Object obj2;
        NovelarrowProvider novelarrowProvider2;
        String str5;
        String str6;
        String str7;
        Object obj3;
        List<NovelInfo> items;
        ArrayList arrayListEmptyList;
        ArrayList arrayList;
        final String novelId;
        String novelName;
        SearchResponse searchResponseNewSearchResponse$default;
        ArrayList arrayList2;
        Element elementSelectFirst;
        String strAttr;
        Element elementSelectFirst2;
        String strText;
        Object objNewSearchResponse$default;
        int i2 = i;
        String str8 = str;
        String str9 = str3;
        if (continuation instanceof C01521) {
            c01521 = (C01521) continuation;
            if ((c01521.label & Integer.MIN_VALUE) != 0) {
                c01521.label -= Integer.MIN_VALUE;
            } else {
                c01521 = new C01521(continuation);
            }
        } else {
            c01521 = new C01521(continuation);
        }
        Object obj4 = c01521.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c01521.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj4);
            String str10 = str9;
            if (str10 == null || StringsKt.isBlank(str10) || Intrinsics.areEqual(str9, "All")) {
                str9 = "ALL";
            }
            String str11 = str8;
            if (str11 == null || StringsKt.isBlank(str11) || Intrinsics.areEqual(str8, "All")) {
                str8 = "POPULAR";
            }
            String str12 = getMainUrl() + "/api-web/novels?limit=20&page=" + i2 + "&status=all&sort=" + str8 + "&genre=" + str9;
            try {
                Requests app = MainActivity.INSTANCE.getApp();
                c01521.L$0 = this;
                c01521.L$1 = str8;
                c01521.L$2 = str12;
                c01521.I$0 = i2;
                c01521.label = 1;
                obj = coroutine_suspended;
                try {
                    obj2 = Requests.get$default(app, str12, null, null, null, null, false, 0, null, 0L, null, false, null, c01521, 4094, null);
                    if (obj2 == obj) {
                        return obj;
                    }
                    novelarrowProvider2 = this;
                    str4 = str8;
                    str5 = str12;
                    items = ((MainPageResponse) novelarrowProvider2.getMapper().readValue(((NiceResponse) obj2).getText(), MainPageResponse.class)).getItems();
                    if (items != null) {
                        arrayListEmptyList = CollectionsKt.emptyList();
                    } else {
                        arrayList = new ArrayList();
                        for (NovelInfo novelInfo : items) {
                            novelId = novelInfo.getNovelId();
                            if (novelId == null) {
                                searchResponseNewSearchResponse$default = null;
                            } else {
                                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelarrowProvider2, novelName, novelarrowProvider2.getMainUrl() + "/novel/" + novelId, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$1$1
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
                                        newSearchResponse.setPosterUrl("https://images.novelarrow.com/novel_164_245/" + novelId + ".jpg");
                                    }
                                }, 4, null);
                            }
                            if (searchResponseNewSearchResponse$default != null) {
                                arrayList.add(searchResponseNewSearchResponse$default);
                            }
                        }
                        arrayListEmptyList = arrayList;
                    }
                    return new HeadMainPageResponse(str5, arrayListEmptyList);
                } catch (Exception unused) {
                    str4 = str8;
                    novelarrowProvider = this;
                    str6 = novelarrowProvider.getMainUrl() + "/novels/latest?page=" + i2 + "&sort=" + str4;
                    Requests app2 = MainActivity.INSTANCE.getApp();
                    c01521.L$0 = novelarrowProvider;
                    c01521.L$1 = str6;
                    str7 = null;
                    c01521.L$2 = null;
                    c01521.label = 2;
                    obj3 = Requests.get$default(app2, str6, null, null, null, null, false, 0, null, 0L, null, false, null, c01521, 4094, null);
                    if (obj3 == obj) {
                        return obj;
                    }
                    obj4 = obj3;
                    Elements elementsSelect = ((NiceResponse) obj4).getDocument().select("article");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                    arrayList2 = new ArrayList();
                    for (final Element element : elementsSelect) {
                        elementSelectFirst = element.selectFirst("a");
                        if (elementSelectFirst != null) {
                            strAttr = elementSelectFirst.attr("href");
                        } else {
                            strAttr = str7;
                        }
                        if (strAttr == null) {
                            objNewSearchResponse$default = str7;
                        } else {
                            Intrinsics.checkNotNull(strAttr);
                            elementSelectFirst2 = element.selectFirst("h2, .title");
                            if (elementSelectFirst2 != null) {
                                strText = elementSelectFirst2.text();
                            } else {
                                strText = str7;
                            }
                            if (strText == null) {
                                objNewSearchResponse$default = str7;
                            } else {
                                Intrinsics.checkNotNull(strText);
                                NovelarrowProvider novelarrowProvider3 = novelarrowProvider;
                                objNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelarrowProvider3, strText, MainAPIKt.fixUrl(novelarrowProvider3, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$2$1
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
                                        NovelarrowProvider novelarrowProvider4 = this.this$0;
                                        Element elementSelectFirst3 = element.selectFirst("img");
                                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelarrowProvider4, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                                    }
                                }, 4, null);
                            }
                        }
                        if (objNewSearchResponse$default != null) {
                            arrayList2.add(objNewSearchResponse$default);
                        }
                    }
                    return new HeadMainPageResponse(str6, arrayList2);
                }
            } catch (Exception unused2) {
                obj = coroutine_suspended;
            }
        } else {
            if (i3 == 1) {
                i2 = c01521.I$0;
                str5 = (String) c01521.L$2;
                str4 = (String) c01521.L$1;
                NovelarrowProvider novelarrowProvider4 = (NovelarrowProvider) c01521.L$0;
                try {
                    ResultKt.throwOnFailure(obj4);
                    obj2 = obj4;
                    obj = coroutine_suspended;
                    novelarrowProvider2 = novelarrowProvider4;
                    try {
                        items = ((MainPageResponse) novelarrowProvider2.getMapper().readValue(((NiceResponse) obj2).getText(), MainPageResponse.class)).getItems();
                        if (items != null) {
                            arrayListEmptyList = CollectionsKt.emptyList();
                        } else {
                            arrayList = new ArrayList();
                            while (r6.hasNext()) {
                                novelId = novelInfo.getNovelId();
                                if (novelId == null && (novelName = novelInfo.getNovelName()) != null) {
                                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelarrowProvider2, novelName, novelarrowProvider2.getMainUrl() + "/novel/" + novelId, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$1$1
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
                                            newSearchResponse.setPosterUrl("https://images.novelarrow.com/novel_164_245/" + novelId + ".jpg");
                                        }
                                    }, 4, null);
                                } else {
                                    searchResponseNewSearchResponse$default = null;
                                }
                                if (searchResponseNewSearchResponse$default != null) {
                                    arrayList.add(searchResponseNewSearchResponse$default);
                                }
                            }
                            arrayListEmptyList = arrayList;
                        }
                        return new HeadMainPageResponse(str5, arrayListEmptyList);
                    } catch (Exception unused3) {
                        novelarrowProvider = novelarrowProvider2;
                        str6 = novelarrowProvider.getMainUrl() + "/novels/latest?page=" + i2 + "&sort=" + str4;
                        Requests app3 = MainActivity.INSTANCE.getApp();
                        c01521.L$0 = novelarrowProvider;
                        c01521.L$1 = str6;
                        str7 = null;
                        c01521.L$2 = null;
                        c01521.label = 2;
                        obj3 = Requests.get$default(app3, str6, null, null, null, null, false, 0, null, 0L, null, false, null, c01521, 4094, null);
                        if (obj3 == obj) {
                            return obj;
                        }
                        obj4 = obj3;
                        Elements elementsSelect2 = ((NiceResponse) obj4).getDocument().select("article");
                        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                        arrayList2 = new ArrayList();
                        while (r4.hasNext()) {
                            elementSelectFirst = element.selectFirst("a");
                            if (elementSelectFirst != null) {
                                strAttr = elementSelectFirst.attr("href");
                            } else {
                                strAttr = str7;
                            }
                            if (strAttr == null) {
                                objNewSearchResponse$default = str7;
                            } else {
                                Intrinsics.checkNotNull(strAttr);
                                elementSelectFirst2 = element.selectFirst("h2, .title");
                                if (elementSelectFirst2 != null) {
                                    strText = elementSelectFirst2.text();
                                } else {
                                    strText = str7;
                                }
                                if (strText == null) {
                                    objNewSearchResponse$default = str7;
                                } else {
                                    Intrinsics.checkNotNull(strText);
                                    NovelarrowProvider novelarrowProvider5 = novelarrowProvider;
                                    objNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelarrowProvider5, strText, MainAPIKt.fixUrl(novelarrowProvider5, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$2$1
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
                                            NovelarrowProvider novelarrowProvider6 = this.this$0;
                                            Element elementSelectFirst3 = element.selectFirst("img");
                                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelarrowProvider6, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                                        }
                                    }, 4, null);
                                }
                            }
                            if (objNewSearchResponse$default != null) {
                                arrayList2.add(objNewSearchResponse$default);
                            }
                        }
                        return new HeadMainPageResponse(str6, arrayList2);
                    }
                } catch (Exception unused4) {
                    novelarrowProvider = novelarrowProvider4;
                    obj = coroutine_suspended;
                    str6 = novelarrowProvider.getMainUrl() + "/novels/latest?page=" + i2 + "&sort=" + str4;
                    Requests app4 = MainActivity.INSTANCE.getApp();
                    c01521.L$0 = novelarrowProvider;
                    c01521.L$1 = str6;
                    str7 = null;
                    c01521.L$2 = null;
                    c01521.label = 2;
                    obj3 = Requests.get$default(app4, str6, null, null, null, null, false, 0, null, 0L, null, false, null, c01521, 4094, null);
                    if (obj3 == obj) {
                        return obj;
                    }
                    obj4 = obj3;
                    Elements elementsSelect3 = ((NiceResponse) obj4).getDocument().select("article");
                    Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
                    arrayList2 = new ArrayList();
                    while (r4.hasNext()) {
                        elementSelectFirst = element.selectFirst("a");
                        if (elementSelectFirst != null) {
                            strAttr = elementSelectFirst.attr("href");
                        } else {
                            strAttr = str7;
                        }
                        if (strAttr == null) {
                            objNewSearchResponse$default = str7;
                        } else {
                            Intrinsics.checkNotNull(strAttr);
                            elementSelectFirst2 = element.selectFirst("h2, .title");
                            if (elementSelectFirst2 != null) {
                                strText = elementSelectFirst2.text();
                            } else {
                                strText = str7;
                            }
                            if (strText == null) {
                                objNewSearchResponse$default = str7;
                            } else {
                                Intrinsics.checkNotNull(strText);
                                NovelarrowProvider novelarrowProvider6 = novelarrowProvider;
                                objNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelarrowProvider6, strText, MainAPIKt.fixUrl(novelarrowProvider6, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$2$1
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
                                        NovelarrowProvider novelarrowProvider7 = this.this$0;
                                        Element elementSelectFirst3 = element.selectFirst("img");
                                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelarrowProvider7, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                                    }
                                }, 4, null);
                            }
                        }
                        if (objNewSearchResponse$default != null) {
                            arrayList2.add(objNewSearchResponse$default);
                        }
                    }
                    return new HeadMainPageResponse(str6, arrayList2);
                }
            }
            if (i3 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str6 = (String) c01521.L$1;
            novelarrowProvider = (NovelarrowProvider) c01521.L$0;
            ResultKt.throwOnFailure(obj4);
            str7 = null;
        }
        Elements elementsSelect4 = ((NiceResponse) obj4).getDocument().select("article");
        Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
        arrayList2 = new ArrayList();
        while (r4.hasNext()) {
            elementSelectFirst = element.selectFirst("a");
            if (elementSelectFirst != null) {
                strAttr = elementSelectFirst.attr("href");
            } else {
                strAttr = str7;
            }
            if (strAttr == null) {
                objNewSearchResponse$default = str7;
            } else {
                Intrinsics.checkNotNull(strAttr);
                elementSelectFirst2 = element.selectFirst("h2, .title");
                if (elementSelectFirst2 != null) {
                    strText = elementSelectFirst2.text();
                } else {
                    strText = str7;
                }
                if (strText == null) {
                    objNewSearchResponse$default = str7;
                } else {
                    Intrinsics.checkNotNull(strText);
                    NovelarrowProvider novelarrowProvider7 = novelarrowProvider;
                    objNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelarrowProvider7, strText, MainAPIKt.fixUrl(novelarrowProvider7, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$2$1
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
                            NovelarrowProvider novelarrowProvider8 = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelarrowProvider8, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
                        }
                    }, 4, null);
                }
            }
            if (objNewSearchResponse$default != null) {
                arrayList2.add(objNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(str6, arrayList2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:34:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:54:0x0152 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:0x00e6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public final Object getChapters(String str, Continuation<? super List<ChapterData>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        NovelarrowProvider novelarrowProvider;
        List<ChapterInfo> listEmptyList;
        List<ChapterInfo> items;
        ArrayList arrayList;
        ChapterData chapterDataNewChapterData$default;
        String chapterName;
        String chapterId;
        String str2 = str;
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
            Requests app = MainActivity.INSTANCE.getApp();
            String str3 = getMainUrl() + "/api-web/novels/" + str2 + "/chapters?sort=asc";
            anonymousClass1.L$0 = this;
            anonymousClass1.L$1 = str2;
            anonymousClass1.label = 1;
            Object obj2 = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            novelarrowProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str2 = (String) anonymousClass1.L$1;
            novelarrowProvider = (NovelarrowProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(obj);
        }
        NiceResponse niceResponse = (NiceResponse) obj;
        try {
            try {
                items = ((ChaptersResponse) novelarrowProvider.getMapper().readValue(niceResponse.getText(), ChaptersResponse.class)).getItems();
                if (items == null) {
                    items = CollectionsKt.emptyList();
                }
            } catch (Exception unused) {
                listEmptyList = CollectionsKt.emptyList();
                items = listEmptyList;
            }
        } catch (Exception unused2) {
            List<List<ChapterInfo>> items2 = ((ChaptersResponseNested) novelarrowProvider.getMapper().readValue(niceResponse.getText(), ChaptersResponseNested.class)).getItems();
            if (items2 == null || (listEmptyList = CollectionsKt.flatten(items2)) == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            items = listEmptyList;
            arrayList = new ArrayList();
            for (ChapterInfo chapterInfo : items) {
                chapterDataNewChapterData$default = null;
                if (!Intrinsics.areEqual(chapterInfo.getPremium(), Boxing.boxBoolean(true))) {
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(novelarrowProvider, chapterName, novelarrowProvider.getMainUrl() + "/chapter/" + str2 + "/" + chapterId, false, null, 12, null);
                }
                if (chapterDataNewChapterData$default != null) {
                    arrayList.add(chapterDataNewChapterData$default);
                }
            }
            return arrayList;
        }
        arrayList = new ArrayList();
        while (r4.hasNext()) {
            chapterDataNewChapterData$default = null;
            if (!Intrinsics.areEqual(chapterInfo.getPremium(), Boxing.boxBoolean(true)) && !Intrinsics.areEqual(chapterInfo.getPlatinum(), Boxing.boxBoolean(true)) && (chapterName = chapterInfo.getChapterName()) != null && (chapterId = chapterInfo.getChapterId()) != null) {
                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(novelarrowProvider, chapterName, novelarrowProvider.getMainUrl() + "/chapter/" + str2 + "/" + chapterId, false, null, 12, null);
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0145 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C01501 c01501;
        String str2;
        Object obj;
        Object obj2;
        NovelarrowProvider novelarrowProvider;
        String strAttr;
        Continuation continuation2;
        String str3;
        String str4;
        Document document;
        if (continuation instanceof C01501) {
            c01501 = (C01501) continuation;
            if ((c01501.label & Integer.MIN_VALUE) != 0) {
                c01501.label -= Integer.MIN_VALUE;
            } else {
                c01501 = new C01501(continuation);
            }
        } else {
            c01501 = new C01501(continuation);
        }
        Object objNewStreamResponse$default = c01501.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01501.label;
        if (i != 0) {
            if (i == 1) {
                String str5 = (String) c01501.L$1;
                NovelarrowProvider novelarrowProvider2 = (NovelarrowProvider) c01501.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj2 = coroutine_suspended;
                novelarrowProvider = novelarrowProvider2;
                obj = objNewStreamResponse$default;
                str2 = str5;
            } else if (i == 2) {
                String str6 = (String) c01501.L$3;
                Document document2 = (Document) c01501.L$2;
                str3 = (String) c01501.L$1;
                novelarrowProvider = (NovelarrowProvider) c01501.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str4 = str6;
                document = document2;
                obj2 = coroutine_suspended;
                continuation2 = null;
                AnonymousClass2 anonymousClass2 = novelarrowProvider.new AnonymousClass2(document, continuation2);
                c01501.L$0 = continuation2;
                c01501.L$1 = continuation2;
                c01501.L$2 = continuation2;
                c01501.L$3 = continuation2;
                c01501.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelarrowProvider, str4, str3, (List) objNewStreamResponse$default, false, anonymousClass2, c01501, 8, null);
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
        c01501.L$0 = this;
        str2 = str;
        c01501.L$1 = str2;
        c01501.label = 1;
        obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01501, 4094, null);
        obj2 = coroutine_suspended;
        if (obj == obj2) {
            return obj2;
        }
        novelarrowProvider = this;
        Document document3 = ((NiceResponse) obj).getDocument();
        Element elementSelectFirst = document3.selectFirst("meta[name=og:novel:novel_name]");
        if (elementSelectFirst == null || (strAttr = elementSelectFirst.attr("content")) == null) {
            Element elementSelectFirst2 = document3.selectFirst("meta[property=og:novel:novel_name]");
            strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("content") : null;
            if (strAttr == null) {
                Element elementSelectFirst3 = document3.selectFirst("title");
                strAttr = elementSelectFirst3 != null ? elementSelectFirst3.text() : null;
                if (strAttr == null) {
                    Element elementSelectFirst4 = document3.selectFirst("h1");
                    strAttr = elementSelectFirst4 != null ? elementSelectFirst4.text() : null;
                    if (strAttr == null) {
                        return null;
                    }
                }
            }
        }
        continuation2 = null;
        String strSubstringAfterLast$default = StringsKt.substringAfterLast$default(StringsKt.removeSuffix(str2, (CharSequence) "/"), "/", (String) null, 2, (Object) null);
        c01501.L$0 = novelarrowProvider;
        c01501.L$1 = str2;
        c01501.L$2 = document3;
        c01501.L$3 = strAttr;
        c01501.label = 2;
        Object chapters = novelarrowProvider.getChapters(strSubstringAfterLast$default, c01501);
        if (chapters == obj2) {
            return obj2;
        }
        str3 = str2;
        objNewStreamResponse$default = chapters;
        str4 = strAttr;
        document = document3;
        AnonymousClass2 anonymousClass3 = novelarrowProvider.new AnonymousClass2(document, continuation2);
        c01501.L$0 = continuation2;
        c01501.L$1 = continuation2;
        c01501.L$2 = continuation2;
        c01501.L$3 = continuation2;
        c01501.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(novelarrowProvider, str4, str3, (List) objNewStreamResponse$default, false, anonymousClass3, c01501, 8, null);
        if (objNewStreamResponse$default == obj2) {
            return obj2;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelarrowProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelarrowProvider$load$2", f = "NovelarrowProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Document document, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$document = document;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = NovelarrowProvider.this.new AnonymousClass2(this.$document, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            List<String> listListOf;
            String strAttr;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            NovelarrowProvider novelarrowProvider = NovelarrowProvider.this;
            Element elementSelectFirst = this.$document.selectFirst("meta[property=og:image]");
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelarrowProvider, elementSelectFirst != null ? elementSelectFirst.attr("content") : null));
            Element elementSelectFirst2 = this.$document.selectFirst("meta[name=description]");
            streamResponse.setSynopsis(elementSelectFirst2 != null ? elementSelectFirst2.attr("content") : null);
            Element elementSelectFirst3 = this.$document.selectFirst("meta[name=author]");
            streamResponse.setAuthor(elementSelectFirst3 != null ? elementSelectFirst3.attr("content") : null);
            Element elementSelectFirst4 = this.$document.selectFirst("meta[name=category]");
            if (elementSelectFirst4 == null || (strAttr = elementSelectFirst4.attr("content")) == null) {
                listListOf = null;
            } else {
                String lowerCase = StringsKt.trim((CharSequence) strAttr).toString().toLowerCase(Locale.ROOT);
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
                listListOf = CollectionsKt.listOf(lowerCase);
            }
            streamResponse.setTags(listListOf);
            StreamResponse streamResponse2 = streamResponse;
            Element elementSelectFirst5 = this.$document.selectFirst("meta[name=og:novel:status]");
            MainAPIKt.setStatus(streamResponse2, elementSelectFirst5 != null ? elementSelectFirst5.attr("content") : null);
            streamResponse.setRelated(NovelarrowProvider.this.getRelated(this.$document));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<SearchResponse> getRelated(Document dc) {
        Elements elementsSelect = dc.select("aside.classic-detail-aside > section.mt-5 > div.site-panel > div > a.group");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            String strAttr = element.attr("href");
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst = element.selectFirst("> div.font-extrabold");
                String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    NovelarrowProvider novelarrowProvider = this;
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelarrowProvider, strText, MainAPIKt.fixUrl(novelarrowProvider, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelarrowProvider$getRelated$1$1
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
                            NovelarrowProvider novelarrowProvider2 = this.this$0;
                            Element elementSelectFirst2 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(novelarrowProvider2, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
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

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadReviews(String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) throws Throwable {
        C01531 c01531;
        boolean z2;
        NovelarrowProvider novelarrowProvider;
        String content;
        String name;
        UserReview userReview;
        if (continuation instanceof C01531) {
            c01531 = (C01531) continuation;
            if ((c01531.label & Integer.MIN_VALUE) != 0) {
                c01531.label -= Integer.MIN_VALUE;
            } else {
                c01531 = new C01531(continuation);
            }
        } else {
            c01531 = new C01531(continuation);
        }
        Object obj = c01531.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01531.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                String str2 = getMainUrl() + "/api-web/novels/" + StringsKt.substringAfterLast$default(StringsKt.removeSuffix(str, (CharSequence) "/"), "/", (String) null, 2, (Object) null) + "/comments?page=" + i + "&limit=10&sort=most-liked&scope=novel";
                Requests app = MainActivity.INSTANCE.getApp();
                c01531.L$0 = this;
                c01531.Z$0 = z;
                c01531.label = 1;
                obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01531, 4094, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                z2 = z;
                novelarrowProvider = this;
            } else {
                if (i2 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                z2 = c01531.Z$0;
                novelarrowProvider = (NovelarrowProvider) c01531.L$0;
                ResultKt.throwOnFailure(obj);
            }
            List<ReviewItem> items = ((ReviewResponse) novelarrowProvider.getMapper().readValue(((NiceResponse) obj).getText(), ReviewResponse.class)).getItems();
            if (items == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (ReviewItem reviewItem : items) {
                if ((z2 || !Intrinsics.areEqual(reviewItem.isSpoiler(), Boxing.boxBoolean(true))) && (content = reviewItem.getContent()) != null) {
                    String strText = Jsoup.parse(content).text();
                    Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                    DisqusUser disqusUser = reviewItem.getDisqusUser();
                    if (disqusUser == null || (name = disqusUser.getName()) == null) {
                        name = "User";
                    }
                    String str3 = name;
                    String createdDate = reviewItem.getCreatedDate();
                    NovelarrowProvider novelarrowProvider2 = novelarrowProvider;
                    DisqusUser disqusUser2 = reviewItem.getDisqusUser();
                    userReview = new UserReview(strText, null, str3, createdDate, MainAPIKt.fixUrlNull(novelarrowProvider2, disqusUser2 != null ? disqusUser2.getAvatarUrl() : null), null, null);
                } else {
                    userReview = null;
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

    /* JADX WARN: Code duplicated, block: B:51:0x0158  */
    /* JADX WARN: Code duplicated, block: B:52:0x015d  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01511 c01511;
        Object obj;
        Object obj2;
        Object obj3;
        NovelarrowProvider novelarrowProvider;
        ChapterInfo chapterInfo;
        String str2 = str;
        if (continuation instanceof C01511) {
            c01511 = (C01511) continuation;
            if ((c01511.label & Integer.MIN_VALUE) != 0) {
                c01511.label -= Integer.MIN_VALUE;
            } else {
                c01511 = new C01511(continuation);
            }
        } else {
            c01511 = new C01511(continuation);
        }
        Object obj4 = c01511.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01511.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj4);
                List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.substringAfter$default(str2, "/chapter/", (String) null, 2, (Object) null), new String[]{"/"}, false, 0, 6, (Object) null);
                String str3 = (String) CollectionsKt.getOrNull(listSplit$default, 0);
                if (str3 == null) {
                    str3 = "";
                }
                String str4 = (String) CollectionsKt.getOrNull(listSplit$default, 1);
                String str5 = getMainUrl() + "/api-web/novels/" + str3 + "/chapters/" + (str4 != null ? str4 : "");
                Requests app = MainActivity.INSTANCE.getApp();
                Map mapMapOf = MapsKt.mapOf(TuplesKt.to("Accept", "application/json"), TuplesKt.to("x-track-reading-progress", "false"));
                c01511.L$0 = this;
                c01511.L$1 = str2;
                c01511.label = 1;
                obj = coroutine_suspended;
                try {
                    obj3 = Requests.get$default(app, str5, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c01511, 4092, null);
                    if (obj3 == obj) {
                        return obj;
                    }
                    novelarrowProvider = this;
                } catch (Exception unused) {
                }
            } else {
                if (i == 1) {
                    str2 = (String) c01511.L$1;
                    NovelarrowProvider novelarrowProvider2 = (NovelarrowProvider) c01511.L$0;
                    ResultKt.throwOnFailure(obj4);
                    novelarrowProvider = novelarrowProvider2;
                    obj3 = obj4;
                    obj = coroutine_suspended;
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj4);
                    obj2 = null;
                }
                Element elementSelectFirst = ((NiceResponse) obj4).getDocument().selectFirst(".site-reading-copy");
                return elementSelectFirst != null ? elementSelectFirst.html() : obj2;
            }
            coroutine_suspended = ChapterResponse.class;
            ChapterItemWrapper item = ((ChapterResponse) novelarrowProvider.getMapper().readValue(((NiceResponse) obj3).getText(), (Class) coroutine_suspended)).getItem();
            String chapterContent = (item == null || (chapterInfo = item.getChapterInfo()) == null) ? null : chapterInfo.getChapterContent();
            String str6 = chapterContent;
            if (str6 != null && !StringsKt.isBlank(str6)) {
                return chapterContent;
            }
        } catch (Exception unused2) {
            obj = coroutine_suspended;
        }
        String str7 = str2;
        Requests app2 = MainActivity.INSTANCE.getApp();
        obj2 = null;
        c01511.L$0 = null;
        c01511.L$1 = null;
        c01511.label = 2;
        Object obj5 = Requests.get$default(app2, str7, null, null, null, null, false, 0, null, 0L, null, false, null, c01511, 4094, null);
        if (obj5 == obj) {
            return obj;
        }
        obj4 = obj5;
        Element elementSelectFirst2 = ((NiceResponse) obj4).getDocument().selectFirst(".site-reading-copy");
        if (elementSelectFirst2 != null) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01541 c01541;
        NovelarrowProvider novelarrowProvider;
        String novelName;
        if (continuation instanceof C01541) {
            c01541 = (C01541) continuation;
            if ((c01541.label & Integer.MIN_VALUE) != 0) {
                c01541.label -= Integer.MIN_VALUE;
            } else {
                c01541 = new C01541(continuation);
            }
        } else {
            c01541 = new C01541(continuation);
        }
        Object obj = c01541.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01541.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String mainUrl = getMainUrl();
                String strEncode = Uri.encode(StringsKt.trim((CharSequence) str).toString());
                Intrinsics.checkNotNullExpressionValue(strEncode, "encode(...)");
                String str2 = mainUrl + "/api-web/novels?limit=10&page=1&status=all&sort=SEARCH_KEYWORD&genre=ALL&keyword=" + StringsKt.replace$default(strEncode, "%20", "+", false, 4, (Object) null);
                Requests app = MainActivity.INSTANCE.getApp();
                c01541.L$0 = this;
                c01541.label = 1;
                obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01541, 4094, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                novelarrowProvider = this;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                novelarrowProvider = (NovelarrowProvider) c01541.L$0;
                ResultKt.throwOnFailure(obj);
            }
            List<NovelInfo> items = ((MainPageResponse) novelarrowProvider.getMapper().readValue(((NiceResponse) obj).getText(), MainPageResponse.class)).getItems();
            if (items == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (NovelInfo novelInfo : items) {
                final String novelId = novelInfo.getNovelId();
                SearchResponse searchResponseNewSearchResponse$default = null;
                if (novelId != null && (novelName = novelInfo.getNovelName()) != null) {
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(novelarrowProvider, novelName, novelarrowProvider.getMainUrl() + "/novel/" + novelId, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelarrowProvider$search$2$1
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
                            newSearchResponse.setPosterUrl("https://images.novelarrow.com/novel_164_245/" + novelId + ".jpg");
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

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;", "", "items", "", "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;", "(Ljava/util/List;)V", "getItems", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class MainPageResponse {
        private final List<NovelInfo> items;

        /* JADX WARN: Multi-variable type inference failed */
        public MainPageResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ MainPageResponse copy$default(MainPageResponse mainPageResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = mainPageResponse.items;
            }
            return mainPageResponse.copy(list);
        }

        public final List<NovelInfo> component1() {
            return this.items;
        }

        public final MainPageResponse copy(List<NovelInfo> items) {
            return new MainPageResponse(items);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof MainPageResponse) && Intrinsics.areEqual(this.items, ((MainPageResponse) other).items);
        }

        public int hashCode() {
            List<NovelInfo> list = this.items;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "MainPageResponse(items=" + this.items + ")";
        }

        public MainPageResponse(List<NovelInfo> list) {
            this.items = list;
        }

        public /* synthetic */ MainPageResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("items")
        public final List<NovelInfo> getItems() {
            return this.items;
        }
    }

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;", "", "novelName", "", "novelId", "(Ljava/lang/String;Ljava/lang/String;)V", "getNovelId", "()Ljava/lang/String;", "getNovelName", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class NovelInfo {
        private final String novelId;
        private final String novelName;

        /* JADX WARN: Multi-variable type inference failed */
        public NovelInfo() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ NovelInfo copy$default(NovelInfo novelInfo, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = novelInfo.novelName;
            }
            if ((i & 2) != 0) {
                str2 = novelInfo.novelId;
            }
            return novelInfo.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getNovelName() {
            return this.novelName;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getNovelId() {
            return this.novelId;
        }

        public final NovelInfo copy(String novelName, String novelId) {
            return new NovelInfo(novelName, novelId);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NovelInfo)) {
                return false;
            }
            NovelInfo novelInfo = (NovelInfo) other;
            return Intrinsics.areEqual(this.novelName, novelInfo.novelName) && Intrinsics.areEqual(this.novelId, novelInfo.novelId);
        }

        public int hashCode() {
            String str = this.novelName;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.novelId;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "NovelInfo(novelName=" + this.novelName + ", novelId=" + this.novelId + ")";
        }

        public NovelInfo(String str, String str2) {
            this.novelName = str;
            this.novelId = str2;
        }

        public /* synthetic */ NovelInfo(String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2);
        }

        @JsonProperty("novel_name")
        public final String getNovelName() {
            return this.novelName;
        }

        @JsonProperty("novel_id")
        public final String getNovelId() {
            return this.novelId;
        }
    }

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;", "", "items", "", "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;", "(Ljava/util/List;)V", "getItems", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChaptersResponse {
        private final List<ChapterInfo> items;

        /* JADX WARN: Multi-variable type inference failed */
        public ChaptersResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ChaptersResponse copy$default(ChaptersResponse chaptersResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = chaptersResponse.items;
            }
            return chaptersResponse.copy(list);
        }

        public final List<ChapterInfo> component1() {
            return this.items;
        }

        public final ChaptersResponse copy(List<ChapterInfo> items) {
            return new ChaptersResponse(items);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ChaptersResponse) && Intrinsics.areEqual(this.items, ((ChaptersResponse) other).items);
        }

        public int hashCode() {
            List<ChapterInfo> list = this.items;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "ChaptersResponse(items=" + this.items + ")";
        }

        public ChaptersResponse(List<ChapterInfo> list) {
            this.items = list;
        }

        public /* synthetic */ ChaptersResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("items")
        public final List<ChapterInfo> getItems() {
            return this.items;
        }
    }

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0016\b\u0002\u0010\u0002\u001a\u0010\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0017\u0010\b\u001a\u0010\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003HÆ\u0003J!\u0010\t\u001a\u00020\u00002\u0016\b\u0002\u0010\u0002\u001a\u0010\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R!\u0010\u0002\u001a\u0010\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;", "", "items", "", "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;", "(Ljava/util/List;)V", "getItems", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChaptersResponseNested {
        private final List<List<ChapterInfo>> items;

        /* JADX WARN: Multi-variable type inference failed */
        public ChaptersResponseNested() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ChaptersResponseNested copy$default(ChaptersResponseNested chaptersResponseNested, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = chaptersResponseNested.items;
            }
            return chaptersResponseNested.copy(list);
        }

        public final List<List<ChapterInfo>> component1() {
            return this.items;
        }

        public final ChaptersResponseNested copy(List<? extends List<ChapterInfo>> items) {
            return new ChaptersResponseNested(items);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ChaptersResponseNested) && Intrinsics.areEqual(this.items, ((ChaptersResponseNested) other).items);
        }

        public int hashCode() {
            List<List<ChapterInfo>> list = this.items;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "ChaptersResponseNested(items=" + this.items + ")";
        }

        /* JADX WARN: Multi-variable type inference failed */
        public ChaptersResponseNested(List<? extends List<ChapterInfo>> list) {
            this.items = list;
        }

        public /* synthetic */ ChaptersResponseNested(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("items")
        public final List<List<ChapterInfo>> getItems() {
            return this.items;
        }
    }

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;", "", "item", "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;", "(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;)V", "getItem", "()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChapterResponse {
        private final ChapterItemWrapper item;

        /* JADX WARN: Multi-variable type inference failed */
        public ChapterResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ ChapterResponse copy$default(ChapterResponse chapterResponse, ChapterItemWrapper chapterItemWrapper, int i, Object obj) {
            if ((i & 1) != 0) {
                chapterItemWrapper = chapterResponse.item;
            }
            return chapterResponse.copy(chapterItemWrapper);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final ChapterItemWrapper getItem() {
            return this.item;
        }

        public final ChapterResponse copy(ChapterItemWrapper item) {
            return new ChapterResponse(item);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ChapterResponse) && Intrinsics.areEqual(this.item, ((ChapterResponse) other).item);
        }

        public int hashCode() {
            ChapterItemWrapper chapterItemWrapper = this.item;
            if (chapterItemWrapper == null) {
                return 0;
            }
            return chapterItemWrapper.hashCode();
        }

        public String toString() {
            return "ChapterResponse(item=" + this.item + ")";
        }

        public ChapterResponse(ChapterItemWrapper chapterItemWrapper) {
            this.item = chapterItemWrapper;
        }

        public /* synthetic */ ChapterResponse(ChapterItemWrapper chapterItemWrapper, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : chapterItemWrapper);
        }

        @JsonProperty("item")
        public final ChapterItemWrapper getItem() {
            return this.item;
        }
    }

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0010"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;", "", "chapterInfo", "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;", "(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;)V", "getChapterInfo", "()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChapterItemWrapper {
        private final ChapterInfo chapterInfo;

        /* JADX WARN: Multi-variable type inference failed */
        public ChapterItemWrapper() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ ChapterItemWrapper copy$default(ChapterItemWrapper chapterItemWrapper, ChapterInfo chapterInfo, int i, Object obj) {
            if ((i & 1) != 0) {
                chapterInfo = chapterItemWrapper.chapterInfo;
            }
            return chapterItemWrapper.copy(chapterInfo);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final ChapterInfo getChapterInfo() {
            return this.chapterInfo;
        }

        public final ChapterItemWrapper copy(ChapterInfo chapterInfo) {
            return new ChapterItemWrapper(chapterInfo);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ChapterItemWrapper) && Intrinsics.areEqual(this.chapterInfo, ((ChapterItemWrapper) other).chapterInfo);
        }

        public int hashCode() {
            ChapterInfo chapterInfo = this.chapterInfo;
            if (chapterInfo == null) {
                return 0;
            }
            return chapterInfo.hashCode();
        }

        public String toString() {
            return "ChapterItemWrapper(chapterInfo=" + this.chapterInfo + ")";
        }

        public ChapterItemWrapper(ChapterInfo chapterInfo) {
            this.chapterInfo = chapterInfo;
        }

        public /* synthetic */ ChapterItemWrapper(ChapterInfo chapterInfo, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : chapterInfo);
        }

        @JsonProperty("chapterInfo")
        public final ChapterInfo getChapterInfo() {
            return this.chapterInfo;
        }
    }

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0015\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001BA\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\tJ\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\u000fJ\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\u000fJ\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003JJ\u0010\u0017\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u00062\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\b\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0017\u0010\u0005\u001a\u0004\u0018\u00010\u00068\u0007¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u000e\u0010\u000fR\u0017\u0010\u0007\u001a\u0004\u0018\u00010\u00068\u0007¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u0011\u0010\u000f¨\u0006\u001e"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;", "", "chapterId", "", "chapterName", "platinum", "", "premium", "chapterContent", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;)V", "getChapterContent", "()Ljava/lang/String;", "getChapterId", "getChapterName", "getPlatinum", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "getPremium", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ChapterInfo {
        private final String chapterContent;
        private final String chapterId;
        private final String chapterName;
        private final Boolean platinum;
        private final Boolean premium;

        public ChapterInfo() {
            this(null, null, null, null, null, 31, null);
        }

        public static /* synthetic */ ChapterInfo copy$default(ChapterInfo chapterInfo, String str, String str2, Boolean bool, Boolean bool2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = chapterInfo.chapterId;
            }
            if ((i & 2) != 0) {
                str2 = chapterInfo.chapterName;
            }
            String str4 = str2;
            if ((i & 4) != 0) {
                bool = chapterInfo.platinum;
            }
            Boolean bool3 = bool;
            if ((i & 8) != 0) {
                bool2 = chapterInfo.premium;
            }
            Boolean bool4 = bool2;
            if ((i & 16) != 0) {
                str3 = chapterInfo.chapterContent;
            }
            return chapterInfo.copy(str, str4, bool3, bool4, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getChapterId() {
            return this.chapterId;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getChapterName() {
            return this.chapterName;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Boolean getPlatinum() {
            return this.platinum;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Boolean getPremium() {
            return this.premium;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getChapterContent() {
            return this.chapterContent;
        }

        public final ChapterInfo copy(String chapterId, String chapterName, Boolean platinum, Boolean premium, String chapterContent) {
            return new ChapterInfo(chapterId, chapterName, platinum, premium, chapterContent);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ChapterInfo)) {
                return false;
            }
            ChapterInfo chapterInfo = (ChapterInfo) other;
            return Intrinsics.areEqual(this.chapterId, chapterInfo.chapterId) && Intrinsics.areEqual(this.chapterName, chapterInfo.chapterName) && Intrinsics.areEqual(this.platinum, chapterInfo.platinum) && Intrinsics.areEqual(this.premium, chapterInfo.premium) && Intrinsics.areEqual(this.chapterContent, chapterInfo.chapterContent);
        }

        public int hashCode() {
            String str = this.chapterId;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.chapterName;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            Boolean bool = this.platinum;
            int iHashCode3 = (iHashCode2 + (bool == null ? 0 : bool.hashCode())) * 31;
            Boolean bool2 = this.premium;
            int iHashCode4 = (iHashCode3 + (bool2 == null ? 0 : bool2.hashCode())) * 31;
            String str3 = this.chapterContent;
            return iHashCode4 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "ChapterInfo(chapterId=" + this.chapterId + ", chapterName=" + this.chapterName + ", platinum=" + this.platinum + ", premium=" + this.premium + ", chapterContent=" + this.chapterContent + ")";
        }

        public ChapterInfo(String str, String str2, Boolean bool, Boolean bool2, String str3) {
            this.chapterId = str;
            this.chapterName = str2;
            this.platinum = bool;
            this.premium = bool2;
            this.chapterContent = str3;
        }

        @JsonProperty("chapter_id")
        public final String getChapterId() {
            return this.chapterId;
        }

        @JsonProperty("chapter_name")
        public final String getChapterName() {
            return this.chapterName;
        }

        public /* synthetic */ ChapterInfo(String str, String str2, Boolean bool, Boolean bool2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? false : bool, (i & 8) != 0 ? false : bool2, (i & 16) != 0 ? null : str3);
        }

        @JsonProperty("platinum_content")
        public final Boolean getPlatinum() {
            return this.platinum;
        }

        @JsonProperty("premium_content")
        public final Boolean getPremium() {
            return this.premium;
        }

        @JsonProperty("chapter_content")
        public final String getChapterContent() {
            return this.chapterContent;
        }
    }

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;", "", "items", "", "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;", "(Ljava/util/List;)V", "getItems", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ReviewResponse {
        private final List<ReviewItem> items;

        /* JADX WARN: Multi-variable type inference failed */
        public ReviewResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ReviewResponse copy$default(ReviewResponse reviewResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = reviewResponse.items;
            }
            return reviewResponse.copy(list);
        }

        public final List<ReviewItem> component1() {
            return this.items;
        }

        public final ReviewResponse copy(List<ReviewItem> items) {
            return new ReviewResponse(items);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof ReviewResponse) && Intrinsics.areEqual(this.items, ((ReviewResponse) other).items);
        }

        public int hashCode() {
            List<ReviewItem> list = this.items;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "ReviewResponse(items=" + this.items + ")";
        }

        public ReviewResponse(List<ReviewItem> list) {
            this.items = list;
        }

        public /* synthetic */ ReviewResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("items")
        public final List<ReviewItem> getItems() {
            return this.items;
        }
    }

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0012\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B5\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\tJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u000fJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0007HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J>\u0010\u0015\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u0016J\u0013\u0010\u0017\u001a\u00020\u00052\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0015\u0010\b\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u00078\u0007¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0017\u0010\u0004\u001a\u0004\u0018\u00010\u00058\u0007¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u0004\u0010\u000f¨\u0006\u001c"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;", "", "content", "", "isSpoiler", "", "disqusUser", "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;", "createdDate", "(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;)V", "getContent", "()Ljava/lang/String;", "getCreatedDate", "getDisqusUser", "()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class ReviewItem {
        private final String content;
        private final String createdDate;
        private final DisqusUser disqusUser;
        private final Boolean isSpoiler;

        public ReviewItem() {
            this(null, null, null, null, 15, null);
        }

        public static /* synthetic */ ReviewItem copy$default(ReviewItem reviewItem, String str, Boolean bool, DisqusUser disqusUser, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = reviewItem.content;
            }
            if ((i & 2) != 0) {
                bool = reviewItem.isSpoiler;
            }
            if ((i & 4) != 0) {
                disqusUser = reviewItem.disqusUser;
            }
            if ((i & 8) != 0) {
                str2 = reviewItem.createdDate;
            }
            return reviewItem.copy(str, bool, disqusUser, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getContent() {
            return this.content;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Boolean getIsSpoiler() {
            return this.isSpoiler;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final DisqusUser getDisqusUser() {
            return this.disqusUser;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getCreatedDate() {
            return this.createdDate;
        }

        public final ReviewItem copy(String content, Boolean isSpoiler, DisqusUser disqusUser, String createdDate) {
            return new ReviewItem(content, isSpoiler, disqusUser, createdDate);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ReviewItem)) {
                return false;
            }
            ReviewItem reviewItem = (ReviewItem) other;
            return Intrinsics.areEqual(this.content, reviewItem.content) && Intrinsics.areEqual(this.isSpoiler, reviewItem.isSpoiler) && Intrinsics.areEqual(this.disqusUser, reviewItem.disqusUser) && Intrinsics.areEqual(this.createdDate, reviewItem.createdDate);
        }

        public int hashCode() {
            String str = this.content;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            Boolean bool = this.isSpoiler;
            int iHashCode2 = (iHashCode + (bool == null ? 0 : bool.hashCode())) * 31;
            DisqusUser disqusUser = this.disqusUser;
            int iHashCode3 = (iHashCode2 + (disqusUser == null ? 0 : disqusUser.hashCode())) * 31;
            String str2 = this.createdDate;
            return iHashCode3 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "ReviewItem(content=" + this.content + ", isSpoiler=" + this.isSpoiler + ", disqusUser=" + this.disqusUser + ", createdDate=" + this.createdDate + ")";
        }

        public ReviewItem(String str, Boolean bool, DisqusUser disqusUser, String str2) {
            this.content = str;
            this.isSpoiler = bool;
            this.disqusUser = disqusUser;
            this.createdDate = str2;
        }

        public /* synthetic */ ReviewItem(String str, Boolean bool, DisqusUser disqusUser, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : bool, (i & 4) != 0 ? null : disqusUser, (i & 8) != 0 ? null : str2);
        }

        @JsonProperty("content")
        public final String getContent() {
            return this.content;
        }

        @JsonProperty("isSpoiler")
        public final Boolean isSpoiler() {
            return this.isSpoiler;
        }

        @JsonProperty("disqusUser")
        public final DisqusUser getDisqusUser() {
            return this.disqusUser;
        }

        @JsonProperty("created_date")
        public final String getCreatedDate() {
            return this.createdDate;
        }
    }

    /* JADX INFO: compiled from: NovelarrowProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;", "", "name", "", "avatarUrl", "(Ljava/lang/String;Ljava/lang/String;)V", "getAvatarUrl", "()Ljava/lang/String;", "getName", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class DisqusUser {
        private final String avatarUrl;
        private final String name;

        /* JADX WARN: Multi-variable type inference failed */
        public DisqusUser() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ DisqusUser copy$default(DisqusUser disqusUser, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = disqusUser.name;
            }
            if ((i & 2) != 0) {
                str2 = disqusUser.avatarUrl;
            }
            return disqusUser.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getAvatarUrl() {
            return this.avatarUrl;
        }

        public final DisqusUser copy(String name, String avatarUrl) {
            return new DisqusUser(name, avatarUrl);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof DisqusUser)) {
                return false;
            }
            DisqusUser disqusUser = (DisqusUser) other;
            return Intrinsics.areEqual(this.name, disqusUser.name) && Intrinsics.areEqual(this.avatarUrl, disqusUser.avatarUrl);
        }

        public int hashCode() {
            String str = this.name;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.avatarUrl;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "DisqusUser(name=" + this.name + ", avatarUrl=" + this.avatarUrl + ")";
        }

        public DisqusUser(String str, String str2) {
            this.name = str;
            this.avatarUrl = str2;
        }

        public /* synthetic */ DisqusUser(String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2);
        }

        @JsonProperty("name")
        public final String getName() {
            return this.name;
        }

        @JsonProperty("avatarUrl")
        public final String getAvatarUrl() {
            return this.avatarUrl;
        }
    }
}
