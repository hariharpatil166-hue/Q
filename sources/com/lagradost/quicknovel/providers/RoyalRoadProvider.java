package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.JsonPointer;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.nicehttp.ResponseParser;
import com.lagradost.quicknovel.ChapterData;
import com.lagradost.quicknovel.ErrorLoadingException;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.LoadResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.UserReview;
import com.lagradost.quicknovel.common.R;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: RoyalRoadProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u00002\u00020\u0001:\u0001<B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%H\u0002J\u0016\u0010&\u001a\u00020'2\u0006\u0010(\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010)J\u0018\u0010*\u001a\u0004\u0018\u00010\u00102\u0006\u0010(\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010)J4\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\n2\b\u0010.\u001a\u0004\u0018\u00010\u00102\b\u0010/\u001a\u0004\u0018\u00010\u00102\b\u00100\u001a\u0004\u0018\u00010\u0010H\u0096@¢\u0006\u0002\u00101J \u00102\u001a\n\u0012\u0004\u0012\u000203\u0018\u00010\u00162\b\u00104\u001a\u0004\u0018\u00010\nH\u0082@¢\u0006\u0002\u00105J,\u00106\u001a\b\u0012\u0004\u0012\u0002070\u00162\u0006\u0010(\u001a\u00020\u00102\u0006\u0010-\u001a\u00020\n2\u0006\u00108\u001a\u00020\u0004H\u0097@¢\u0006\u0002\u00109J\u001c\u0010:\u001a\b\u0012\u0004\u0012\u0002030\u00162\u0006\u0010;\u001a\u00020\u0010H\u0096@¢\u0006\u0002\u0010)R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0014\u0010\r\u001a\u00020\nX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0014\u0010\u000f\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0012R&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0014\u0010\u001a\u001a\u00020\u001bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001dR&\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0019¨\u0006="}, d2 = {"Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "rateLimitTime", "", "getRateLimitTime", "()J", "tags", "getTags", "addAuthorNotes", "", "chapter", "Lorg/jsoup/nodes/Element;", "document", "Lorg/jsoup/nodes/Document;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "id", "(Ljava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "RelatedData", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class RoyalRoadProvider extends MainAPI {
    private final String name = "Royal Road";
    private final int iconId = R.drawable.icon_royalroad;
    private final String mainUrl = "https://www.royalroad.com";
    private final long rateLimitTime = 500;
    private final boolean hasMainPage = true;
    private final int iconBackgroundId = R.color.royalRoadColor;
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Best Rated", "best-rated"), TuplesKt.to("Ongoing", "active-popular"), TuplesKt.to("Completed", "complete"), TuplesKt.to("Popular this week", "weekly-popular"), TuplesKt.to("Latest Updates", "latest-updates"), TuplesKt.to("New Releases", "new-releases"), TuplesKt.to("Trending", "trending"), TuplesKt.to("Rising Stars", "rising-stars"), TuplesKt.to("Writathon", "writathon")});
    private final List<Pair<String, String>> tags = CollectionsKt.plus((Collection) CollectionsKt.listOf(TuplesKt.to("All", "")), (Iterable) CollectionsKt.sortedWith(CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("War and Military", "war_and_military"), TuplesKt.to("Low Fantasy", "low_fantasy"), TuplesKt.to("High Fantasy", "high_fantasy"), TuplesKt.to("Mythos", "mythos"), TuplesKt.to("Martial Arts", "martial_arts"), TuplesKt.to("Secret Identity", "secret_identity"), TuplesKt.to("Cyberpunk", "cyberpunk"), TuplesKt.to("Virtual Reality", "virtual_reality"), TuplesKt.to("Time Loop", "loop"), TuplesKt.to("Space Opera", "space_opera"), TuplesKt.to("First Contact", "first_contact"), TuplesKt.to("Grimdark", "grimdark"), TuplesKt.to("Strong Lead", "strong_lead"), TuplesKt.to("Time Travel", "time_travel"), TuplesKt.to("Ruling Class", "ruling_class"), TuplesKt.to("Action", "action"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Contemporary", "contemporary"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Romance", "romance"), TuplesKt.to("Satire", "satire"), TuplesKt.to("Sci-fi", "sci_fi"), TuplesKt.to("Hard Sci-fi", "hard_sci-fi"), TuplesKt.to("Soft Sci-fi", "soft_sci-fi"), TuplesKt.to("LitRPG", "litrpg"), TuplesKt.to("Magic", "magic"), TuplesKt.to("GameLit", "gamelit"), TuplesKt.to("Male Lead", "male_lead"), TuplesKt.to("Female Lead", "female_lead"), TuplesKt.to("Portal Fantasy / Isekai", "summoned_hero"), TuplesKt.to("Reincarnation", "reincarnation"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Gender Bender", "gender_bender"), TuplesKt.to("Anti-Hero Lead", "anti-hero_lead"), TuplesKt.to("Progression", "progression"), TuplesKt.to("Strategy", "strategy"), TuplesKt.to("Short Story", "one_shot"), TuplesKt.to("Tragedy", "tragedy")}), new Comparator() { // from class: com.lagradost.quicknovel.providers.RoyalRoadProvider$special$$inlined$sortedBy$1
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            return ComparisonsKt.compareValues((String) ((Pair) t).getFirst(), (String) ((Pair) t2).getFirst());
        }
    }));
    private final boolean hasReviews = true;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RoyalRoadProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: RoyalRoadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RoyalRoadProvider", f = "RoyalRoadProvider.kt", i = {0, 0}, l = {264, 282}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return RoyalRoadProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RoyalRoadProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RoyalRoadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RoyalRoadProvider", f = "RoyalRoadProvider.kt", i = {0}, l = {371}, m = "loadHtml", n = {"this"}, s = {"L$0"})
    static final class C01741 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01741(Continuation<? super C01741> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return RoyalRoadProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RoyalRoadProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RoyalRoadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RoyalRoadProvider", f = "RoyalRoadProvider.kt", i = {0, 0, 0}, l = {215}, m = "loadMainPage", n = {"this", "orderBy", "url"}, s = {"L$0", "L$1", "L$2"})
    static final class C01751 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C01751(Continuation<? super C01751> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return RoyalRoadProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RoyalRoadProvider$loadRelated$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RoyalRoadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RoyalRoadProvider", f = "RoyalRoadProvider.kt", i = {0}, l = {187}, m = "loadRelated", n = {"this"}, s = {"L$0"})
    static final class C01761 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01761(Continuation<? super C01761> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return RoyalRoadProvider.this.loadRelated(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RoyalRoadProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RoyalRoadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RoyalRoadProvider", f = "RoyalRoadProvider.kt", i = {0, 0}, l = {105}, m = "loadReviews", n = {"this", "showSpoilers"}, s = {"L$0", "Z$0"})
    static final class C01771 extends ContinuationImpl {
        Object L$0;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C01771(Continuation<? super C01771> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return RoyalRoadProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RoyalRoadProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RoyalRoadProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RoyalRoadProvider", f = "RoyalRoadProvider.kt", i = {0}, l = {245}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01781 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01781(Continuation<? super C01781> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return RoyalRoadProvider.this.search(null, this);
        }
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

    @Override // com.lagradost.quicknovel.MainAPI
    public long getRateLimitTime() {
        return this.rateLimitTime;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasReviews() {
        return this.hasReviews;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0211  */
    /* JADX WARN: Code duplicated, block: B:102:0x0213  */
    /* JADX WARN: Code duplicated, block: B:108:0x0222 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:110:0x00af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:113:0x0176 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:115:0x013b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:39:0x0102  */
    /* JADX WARN: Code duplicated, block: B:41:0x0105  */
    /* JADX WARN: Code duplicated, block: B:42:0x010c  */
    /* JADX WARN: Code duplicated, block: B:44:0x010f  */
    /* JADX WARN: Code duplicated, block: B:45:0x0116  */
    /* JADX WARN: Code duplicated, block: B:48:0x011a  */
    /* JADX WARN: Code duplicated, block: B:49:0x011f  */
    /* JADX WARN: Code duplicated, block: B:51:0x0122  */
    /* JADX WARN: Code duplicated, block: B:52:0x012c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:53:0x012e  */
    /* JADX WARN: Code duplicated, block: B:56:0x0141  */
    /* JADX WARN: Code duplicated, block: B:58:0x015b  */
    /* JADX WARN: Code duplicated, block: B:59:0x0173  */
    /* JADX WARN: Code duplicated, block: B:63:0x017f  */
    /* JADX WARN: Code duplicated, block: B:65:0x0183  */
    /* JADX WARN: Code duplicated, block: B:66:0x018a  */
    /* JADX WARN: Code duplicated, block: B:68:0x018d  */
    /* JADX WARN: Code duplicated, block: B:69:0x0194  */
    /* JADX WARN: Code duplicated, block: B:74:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:79:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:87:0x01e3  */
    /* JADX WARN: Code duplicated, block: B:89:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:90:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:92:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:93:0x01fc  */
    /* JADX WARN: Code duplicated, block: B:98:0x0208  */
    /* JADX WARN: Code duplicated, block: B:99:0x020e  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadReviews(String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) throws Throwable {
        C01771 c01771;
        boolean z2;
        Object obj;
        RoyalRoadProvider royalRoadProvider;
        int i2;
        Integer numLoadReviews$lambda$4$parseScore;
        Element elementSelectFirst;
        String strAttr;
        Elements elementsSelect;
        int size;
        ArrayList arrayList;
        ArrayList arrayList2;
        Iterator<Element> it;
        Elements elementsSelect2;
        Integer numLoadReviews$lambda$4$parseScore2;
        Pair pair;
        Element elementSelectFirst2;
        Element elementSelectFirst3;
        String strText;
        String strText2;
        SimpleDateFormat simpleDateFormat;
        Date date;
        String string;
        Element elementSelectFirst4;
        String strHtml;
        UserReview userReview;
        Element elementSelectFirst5;
        String strAttr2;
        Element elementSelectFirst6;
        Element elementSelectFirst7;
        Element elementSelectFirst8;
        Elements elementsSelect3;
        if (continuation instanceof C01771) {
            c01771 = (C01771) continuation;
            if ((c01771.label & Integer.MIN_VALUE) != 0) {
                c01771.label -= Integer.MIN_VALUE;
            } else {
                c01771 = new C01771(continuation);
            }
        } else {
            c01771 = new C01771(continuation);
        }
        Object obj2 = c01771.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c01771.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj2);
            Requests app = MainActivity.INSTANCE.getApp();
            c01771.L$0 = this;
            z2 = z;
            c01771.Z$0 = z2;
            c01771.label = 1;
            obj = Requests.get$default(app, str + "?sorting=top&reviews=" + i, null, null, null, null, false, 0, null, 0L, null, false, null, c01771, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            royalRoadProvider = this;
        } else {
            if (i3 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            boolean z3 = c01771.Z$0;
            RoyalRoadProvider royalRoadProvider2 = (RoyalRoadProvider) c01771.L$0;
            ResultKt.throwOnFailure(obj2);
            obj = obj2;
            z2 = z3;
            royalRoadProvider = royalRoadProvider2;
        }
        Elements elementsSelect4 = ((NiceResponse) obj).getDocument().select("div.reviews-container > div.review");
        Intrinsics.checkNotNull(elementsSelect4);
        ArrayList arrayList3 = new ArrayList();
        for (Element element : elementsSelect4) {
            Element elementSelectFirst9 = element.selectFirst("> div.review-right-content");
            Element elementSelectFirst10 = element.selectFirst("> div.review-side");
            Element elementSelectFirst11 = elementSelectFirst10 != null ? elementSelectFirst10.selectFirst("> div.scores > div") : null;
            if (elementSelectFirst11 == null || (elementSelectFirst8 = elementSelectFirst11.selectFirst("> div.overall-score-container")) == null || (elementsSelect3 = elementSelectFirst8.select("> div")) == null) {
                i2 = 1;
            } else {
                i2 = 1;
                Element element2 = elementsSelect3.get(1);
                String strAttr3 = element2 != null ? element2.attr("aria-label") : null;
                numLoadReviews$lambda$4$parseScore = loadReviews$lambda$4$parseScore(strAttr3);
                if (elementSelectFirst10 != null) {
                    elementSelectFirst = elementSelectFirst10.selectFirst("> div.avatar-container-general > img");
                } else {
                    elementSelectFirst = null;
                }
                if (elementSelectFirst != null) {
                    strAttr = elementSelectFirst.attr("src");
                } else {
                    strAttr = null;
                }
                if (elementSelectFirst11 != null) {
                    elementsSelect = elementSelectFirst11.select("> div.advanced-score");
                } else {
                    elementsSelect = null;
                }
                if (elementsSelect != null) {
                    size = elementsSelect.size();
                } else {
                    size = 0;
                }
                if (size <= 0) {
                    arrayList = new ArrayList();
                } else if (elementsSelect != null) {
                    arrayList2 = new ArrayList();
                    it = elementsSelect.iterator();
                    while (it.hasNext()) {
                        elementsSelect2 = it.next().select("> div");
                        numLoadReviews$lambda$4$parseScore2 = loadReviews$lambda$4$parseScore(elementsSelect2.get(i2).attr("aria-label"));
                        if (numLoadReviews$lambda$4$parseScore2 != null) {
                            pair = new Pair(Boxing.boxInt(numLoadReviews$lambda$4$parseScore2.intValue()), elementsSelect2.get(0).text());
                        } else {
                            pair = null;
                        }
                        if (pair != null) {
                            arrayList2.add(pair);
                        }
                    }
                    arrayList = arrayList2;
                } else {
                    arrayList = null;
                }
                if (elementSelectFirst9 != null) {
                    elementSelectFirst2 = elementSelectFirst9.selectFirst("> div.review-header");
                } else {
                    elementSelectFirst2 = null;
                }
                if (elementSelectFirst2 != null) {
                    elementSelectFirst3 = elementSelectFirst2.selectFirst("> div.review-meta");
                } else {
                    elementSelectFirst3 = null;
                }
                if (elementSelectFirst2 != null || (elementSelectFirst7 = elementSelectFirst2.selectFirst("> div > div > h4")) == null) {
                    strText = null;
                } else {
                    strText = elementSelectFirst7.text();
                }
                if (elementSelectFirst3 != null || (elementSelectFirst6 = elementSelectFirst3.selectFirst("> span > a")) == null) {
                    strText2 = null;
                } else {
                    strText2 = elementSelectFirst6.text();
                }
                simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd");
                if (elementSelectFirst3 != null || (elementSelectFirst5 = elementSelectFirst3.selectFirst("> span > a > time")) == null || (strAttr2 = elementSelectFirst5.attr("unixtime")) == null) {
                    date = null;
                } else {
                    Intrinsics.checkNotNull(strAttr2);
                    date = new Date(Long.parseLong(strAttr2) * ((long) 1000));
                }
                if (date != null) {
                    string = simpleDateFormat.format(date).toString();
                } else {
                    string = null;
                }
                if (elementSelectFirst9 != null) {
                    elementSelectFirst4 = elementSelectFirst9.selectFirst("> div.review-content");
                } else {
                    elementSelectFirst4 = null;
                }
                if (!z2 && elementSelectFirst4 != null) {
                    elementSelectFirst4.removeClass("spoiler");
                }
                if (elementSelectFirst4 != null) {
                    strHtml = elementSelectFirst4.html();
                } else {
                    strHtml = null;
                }
                if (strHtml == null) {
                    userReview = null;
                } else {
                    userReview = new UserReview(strHtml, strText, strText2, string, MainAPIKt.fixUrlNull(royalRoadProvider, strAttr), numLoadReviews$lambda$4$parseScore, arrayList);
                }
                if (userReview != null) {
                    arrayList3.add(userReview);
                }
            }
            numLoadReviews$lambda$4$parseScore = loadReviews$lambda$4$parseScore(strAttr3);
            if (elementSelectFirst10 != null) {
                elementSelectFirst = elementSelectFirst10.selectFirst("> div.avatar-container-general > img");
            } else {
                elementSelectFirst = null;
            }
            if (elementSelectFirst != null) {
                strAttr = elementSelectFirst.attr("src");
            } else {
                strAttr = null;
            }
            if (elementSelectFirst11 != null) {
                elementsSelect = elementSelectFirst11.select("> div.advanced-score");
            } else {
                elementsSelect = null;
            }
            if (elementsSelect != null) {
                size = elementsSelect.size();
            } else {
                size = 0;
            }
            if (size <= 0) {
                arrayList = new ArrayList();
            } else if (elementsSelect != null) {
                arrayList2 = new ArrayList();
                it = elementsSelect.iterator();
                while (it.hasNext()) {
                    elementsSelect2 = it.next().select("> div");
                    numLoadReviews$lambda$4$parseScore2 = loadReviews$lambda$4$parseScore(elementsSelect2.get(i2).attr("aria-label"));
                    if (numLoadReviews$lambda$4$parseScore2 != null) {
                        pair = new Pair(Boxing.boxInt(numLoadReviews$lambda$4$parseScore2.intValue()), elementsSelect2.get(0).text());
                    } else {
                        pair = null;
                    }
                    if (pair != null) {
                        arrayList2.add(pair);
                    }
                }
                arrayList = arrayList2;
            } else {
                arrayList = null;
            }
            if (elementSelectFirst9 != null) {
                elementSelectFirst2 = elementSelectFirst9.selectFirst("> div.review-header");
            } else {
                elementSelectFirst2 = null;
            }
            if (elementSelectFirst2 != null) {
                elementSelectFirst3 = elementSelectFirst2.selectFirst("> div.review-meta");
            } else {
                elementSelectFirst3 = null;
            }
            if (elementSelectFirst2 != null) {
                strText = null;
            } else {
                strText = null;
            }
            if (elementSelectFirst3 != null) {
                strText2 = null;
            } else {
                strText2 = null;
            }
            simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd");
            if (elementSelectFirst3 != null) {
                date = null;
            } else {
                date = null;
            }
            if (date != null) {
                string = simpleDateFormat.format(date).toString();
            } else {
                string = null;
            }
            if (elementSelectFirst9 != null) {
                elementSelectFirst4 = elementSelectFirst9.selectFirst("> div.review-content");
            } else {
                elementSelectFirst4 = null;
            }
            if (!z2) {
                elementSelectFirst4.removeClass("spoiler");
            }
            if (elementSelectFirst4 != null) {
                strHtml = elementSelectFirst4.html();
            } else {
                strHtml = null;
            }
            if (strHtml == null) {
                userReview = null;
            } else {
                userReview = new UserReview(strHtml, strText, strText2, string, MainAPIKt.fixUrlNull(royalRoadProvider, strAttr), numLoadReviews$lambda$4$parseScore, arrayList);
            }
            if (userReview != null) {
                arrayList3.add(userReview);
            }
        }
        return arrayList3;
    }

    private static final Integer loadReviews$lambda$4$parseScore(String str) {
        String strReplace$default;
        Float floatOrNull;
        if (str == null || (strReplace$default = StringsKt.replace$default(str, "stars", "", false, 4, (Object) null)) == null || (floatOrNull = StringsKt.toFloatOrNull(strReplace$default)) == null) {
            return null;
        }
        return Integer.valueOf((int) (floatOrNull.floatValue() * 200));
    }

    /* JADX INFO: compiled from: RoyalRoadProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0015\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001BM\u0012\n\b\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0001\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\u0002\u0010\u000bJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0012J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\nHÆ\u0003¢\u0006\u0002\u0010\u000fJV\u0010\u001d\u001a\u00020\u00002\n\b\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0003\u0010\t\u001a\u0004\u0018\u00010\nHÆ\u0001¢\u0006\u0002\u0010\u001eJ\u0013\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\"\u001a\u00020\nHÖ\u0001J\t\u0010#\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0015\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u000e\u0010\u000fR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0013\u001a\u0004\b\u0011\u0010\u0012R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\rR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\rR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\r¨\u0006$"}, d2 = {"Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;", "", "synopsis", "", "overallScore", "", "cover", "title", "url", "id", "", "(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V", "getCover", "()Ljava/lang/String;", "getId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getOverallScore", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getSynopsis", "getTitle", "getUrl", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class RelatedData {
        private final String cover;
        private final Integer id;
        private final Double overallScore;
        private final String synopsis;
        private final String title;
        private final String url;

        public static /* synthetic */ RelatedData copy$default(RelatedData relatedData, String str, Double d, String str2, String str3, String str4, Integer num, int i, Object obj) {
            if ((i & 1) != 0) {
                str = relatedData.synopsis;
            }
            if ((i & 2) != 0) {
                d = relatedData.overallScore;
            }
            Double d2 = d;
            if ((i & 4) != 0) {
                str2 = relatedData.cover;
            }
            String str5 = str2;
            if ((i & 8) != 0) {
                str3 = relatedData.title;
            }
            String str6 = str3;
            if ((i & 16) != 0) {
                str4 = relatedData.url;
            }
            String str7 = str4;
            if ((i & 32) != 0) {
                num = relatedData.id;
            }
            return relatedData.copy(str, d2, str5, str6, str7, num);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getSynopsis() {
            return this.synopsis;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Double getOverallScore() {
            return this.overallScore;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getCover() {
            return this.cover;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final Integer getId() {
            return this.id;
        }

        public final RelatedData copy(@JsonProperty("synopsis") String synopsis, @JsonProperty("overallScore") Double overallScore, @JsonProperty("cover") String cover, @JsonProperty("title") String title, @JsonProperty("url") String url, @JsonProperty("id") Integer id) {
            return new RelatedData(synopsis, overallScore, cover, title, url, id);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof RelatedData)) {
                return false;
            }
            RelatedData relatedData = (RelatedData) other;
            return Intrinsics.areEqual(this.synopsis, relatedData.synopsis) && Intrinsics.areEqual((Object) this.overallScore, (Object) relatedData.overallScore) && Intrinsics.areEqual(this.cover, relatedData.cover) && Intrinsics.areEqual(this.title, relatedData.title) && Intrinsics.areEqual(this.url, relatedData.url) && Intrinsics.areEqual(this.id, relatedData.id);
        }

        public int hashCode() {
            String str = this.synopsis;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            Double d = this.overallScore;
            int iHashCode2 = (iHashCode + (d == null ? 0 : d.hashCode())) * 31;
            String str2 = this.cover;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.title;
            int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.url;
            int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
            Integer num = this.id;
            return iHashCode5 + (num != null ? num.hashCode() : 0);
        }

        public String toString() {
            return "RelatedData(synopsis=" + this.synopsis + ", overallScore=" + this.overallScore + ", cover=" + this.cover + ", title=" + this.title + ", url=" + this.url + ", id=" + this.id + ")";
        }

        public RelatedData(@JsonProperty("synopsis") String str, @JsonProperty("overallScore") Double d, @JsonProperty("cover") String str2, @JsonProperty("title") String str3, @JsonProperty("url") String str4, @JsonProperty("id") Integer num) {
            this.synopsis = str;
            this.overallScore = d;
            this.cover = str2;
            this.title = str3;
            this.url = str4;
            this.id = num;
        }

        public final String getSynopsis() {
            return this.synopsis;
        }

        public final Double getOverallScore() {
            return this.overallScore;
        }

        public final String getCover() {
            return this.cover;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getUrl() {
            return this.url;
        }

        public final Integer getId() {
            return this.id;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public final Object loadRelated(Integer num, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01761 c01761;
        final RoyalRoadProvider royalRoadProvider;
        String url;
        if (continuation instanceof C01761) {
            c01761 = (C01761) continuation;
            if ((c01761.label & Integer.MIN_VALUE) != 0) {
                c01761.label -= Integer.MIN_VALUE;
            } else {
                c01761 = new C01761(continuation);
            }
        } else {
            c01761 = new C01761(continuation);
        }
        Object obj = c01761.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01761.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                if (num == null) {
                    return null;
                }
                Requests app = MainActivity.INSTANCE.getApp();
                String str = getMainUrl() + "/fictions/similar?fictionId=" + num;
                c01761.L$0 = this;
                c01761.label = 1;
                Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01761, 4094, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = obj2;
                royalRoadProvider = this;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                royalRoadProvider = (RoyalRoadProvider) c01761.L$0;
                ResultKt.throwOnFailure(obj);
            }
            NiceResponse niceResponse = (NiceResponse) obj;
            ResponseParser parser = niceResponse.getParser();
            Intrinsics.checkNotNull(parser);
            Object[] objArr = (Object[]) parser.parse(niceResponse.getText(), Reflection.getOrCreateKotlinClass(RelatedData[].class));
            ArrayList arrayList = new ArrayList();
            for (Object obj3 : objArr) {
                final RelatedData relatedData = (RelatedData) obj3;
                RoyalRoadProvider royalRoadProvider2 = royalRoadProvider;
                String title = relatedData.getTitle();
                SearchResponse searchResponseNewSearchResponse$default = (title == null || (url = relatedData.getUrl()) == null) ? null : MainAPIKt.newSearchResponse$default(royalRoadProvider2, title, url, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.RoyalRoadProvider$loadRelated$2$1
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
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, relatedData.getCover()));
                    }
                }, 4, null);
                if (searchResponseNewSearchResponse$default != null) {
                    arrayList.add(searchResponseNewSearchResponse$default);
                }
            }
            return arrayList;
        } catch (Throwable th) {
            MainAPIKt.logError(th);
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01751 c01751;
        String str4;
        final RoyalRoadProvider royalRoadProvider;
        final String str5 = str2;
        if (continuation instanceof C01751) {
            c01751 = (C01751) continuation;
            if ((c01751.label & Integer.MIN_VALUE) != 0) {
                c01751.label -= Integer.MIN_VALUE;
            } else {
                c01751 = new C01751(continuation);
            }
        } else {
            c01751 = new C01751(continuation);
        }
        Object obj = c01751.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01751.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String mainUrl = getMainUrl();
            String str6 = "";
            if (str3 != null && !Intrinsics.areEqual(str3, "")) {
                str6 = "&genre=" + str3;
            }
            String str7 = mainUrl + "/fictions/" + str5 + "?page=" + i + str6;
            if (i > 1 && ArraysKt.contains(new String[]{"trending", "rising-stars"}, str5)) {
                return new HeadMainPageResponse(str7, new ArrayList());
            }
            Requests app = MainActivity.INSTANCE.getApp();
            c01751.L$0 = this;
            c01751.L$1 = str5;
            c01751.L$2 = str7;
            c01751.label = 1;
            obj = Requests.get$default(app, str7, null, null, null, null, false, 0, null, 0L, null, false, null, c01751, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str7;
            royalRoadProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01751.L$2;
            str5 = (String) c01751.L$1;
            royalRoadProvider = (RoyalRoadProvider) c01751.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.fiction-list-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            final Element elementSelectFirst = element.selectFirst("> div");
            SearchResponse searchResponseNewSearchResponse$default = null;
            Element elementSelectFirst2 = elementSelectFirst != null ? elementSelectFirst.selectFirst("> h2.fiction-title > a") : null;
            String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
            if (strText != null) {
                Intrinsics.checkNotNull(strText);
                String strAttr = elementSelectFirst2.attr("href");
                Intrinsics.checkNotNull(strAttr);
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(royalRoadProvider, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.RoyalRoadProvider$loadMainPage$returnValue$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ Unit invoke(SearchResponse searchResponse) {
                        invoke2(searchResponse);
                        return Unit.INSTANCE;
                    }

                    /* JADX WARN: Code restructure failed: missing block: B:33:0x0034, code lost:
                    
                        r1 = null;
                     */
                    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                    /*
                        Code decompiled incorrectly, please refer to instructions dump.
                        To view partially-correct code enable 'Show inconsistent code' option in preferences
                    */
                    public final void invoke2(com.lagradost.quicknovel.SearchResponse r5) {
                        /*
                            r4 = this;
                            java.lang.String r0 = "$this$newSearchResponse"
                            kotlin.jvm.internal.Intrinsics.checkNotNullParameter(r5, r0)
                            r0 = 0
                            java.lang.String r1 = r1     // Catch: java.lang.Throwable -> L33
                            java.lang.String r2 = "latest-updates"
                            boolean r1 = kotlin.jvm.internal.Intrinsics.areEqual(r1, r2)     // Catch: java.lang.Throwable -> L33
                            if (r1 == 0) goto L1f
                            org.jsoup.nodes.Element r1 = r2     // Catch: java.lang.Throwable -> L33
                            java.lang.String r2 = "> ul.list-unstyled > li.list-item > a > span"
                            org.jsoup.nodes.Element r1 = r1.selectFirst(r2)     // Catch: java.lang.Throwable -> L33
                            if (r1 == 0) goto L33
                            java.lang.String r1 = r1.text()     // Catch: java.lang.Throwable -> L33
                            goto L34
                        L1f:
                            org.jsoup.nodes.Element r1 = r3     // Catch: java.lang.Throwable -> L33
                            java.lang.String r2 = "div.stats > div.col-sm-6 > span"
                            org.jsoup.select.Elements r1 = r1.select(r2)     // Catch: java.lang.Throwable -> L33
                            r2 = 4
                            java.lang.Object r1 = r1.get(r2)     // Catch: java.lang.Throwable -> L33
                            org.jsoup.nodes.Element r1 = (org.jsoup.nodes.Element) r1     // Catch: java.lang.Throwable -> L33
                            java.lang.String r1 = r1.text()     // Catch: java.lang.Throwable -> L33
                            goto L34
                        L33:
                            r1 = r0
                        L34:
                            r5.setLatestChapter(r1)
                            org.jsoup.nodes.Element r1 = r2
                            java.lang.String r2 = "> div.stats"
                            org.jsoup.nodes.Element r1 = r1.selectFirst(r2)
                            if (r1 == 0) goto L76
                            java.lang.String r2 = "> div"
                            org.jsoup.select.Elements r1 = r1.select(r2)
                            if (r1 == 0) goto L76
                            r2 = 1
                            java.lang.Object r1 = r1.get(r2)
                            org.jsoup.nodes.Element r1 = (org.jsoup.nodes.Element) r1
                            if (r1 == 0) goto L76
                            java.lang.String r2 = "> span"
                            org.jsoup.nodes.Element r1 = r1.selectFirst(r2)
                            if (r1 == 0) goto L76
                            java.lang.String r2 = "title"
                            java.lang.String r1 = r1.attr(r2)
                            if (r1 == 0) goto L76
                            java.lang.Float r1 = kotlin.text.StringsKt.toFloatOrNull(r1)
                            if (r1 == 0) goto L76
                            float r1 = r1.floatValue()
                            r2 = 200(0xc8, float:2.8E-43)
                            float r2 = (float) r2
                            float r1 = r1 * r2
                            int r1 = (int) r1
                            java.lang.Integer r1 = java.lang.Integer.valueOf(r1)
                            goto L77
                        L76:
                            r1 = r0
                        L77:
                            r5.setRating(r1)
                            com.lagradost.quicknovel.providers.RoyalRoadProvider r1 = r4
                            com.lagradost.quicknovel.MainAPI r1 = (com.lagradost.quicknovel.MainAPI) r1
                            org.jsoup.nodes.Element r2 = r3
                            java.lang.String r3 = "> figure > a > img"
                            org.jsoup.nodes.Element r2 = r2.selectFirst(r3)
                            if (r2 == 0) goto L8e
                            java.lang.String r0 = "src"
                            java.lang.String r0 = r2.attr(r0)
                        L8e:
                            java.lang.String r0 = com.lagradost.quicknovel.MainAPIKt.fixUrlNull(r1, r0)
                            r5.setPosterUrl(r0)
                            return
                        */
                        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.RoyalRoadProvider$loadMainPage$returnValue$1$1.invoke2(com.lagradost.quicknovel.SearchResponse):void");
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
        C01781 c01781;
        final RoyalRoadProvider royalRoadProvider;
        if (continuation instanceof C01781) {
            c01781 = (C01781) continuation;
            if ((c01781.label & Integer.MIN_VALUE) != 0) {
                c01781.label -= Integer.MIN_VALUE;
            } else {
                c01781 = new C01781(continuation);
            }
        } else {
            c01781 = new C01781(continuation);
        }
        Object obj = c01781.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01781.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = getMainUrl() + "/fictions/search?title=" + str;
            c01781.L$0 = this;
            c01781.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01781, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            royalRoadProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            royalRoadProvider = (RoyalRoadProvider) c01781.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.fiction-list-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            final Element elementSelectFirst = element.selectFirst("> div.search-content");
            SearchResponse searchResponseNewSearchResponse$default = null;
            Element elementSelectFirst2 = elementSelectFirst != null ? elementSelectFirst.selectFirst("> h2.fiction-title > a") : null;
            String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
            if (strText != null) {
                Intrinsics.checkNotNull(strText);
                String strAttr = elementSelectFirst2.attr("href");
                Intrinsics.checkNotNull(strAttr);
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(royalRoadProvider, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.RoyalRoadProvider$search$2$1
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
                        Elements elementsSelect2;
                        Element element2;
                        Element elementSelectFirst3;
                        String strAttr2;
                        Float floatOrNull;
                        Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                        RoyalRoadProvider royalRoadProvider2 = this.this$0;
                        Element elementSelectFirst4 = element.selectFirst("> figure.text-center > a > img");
                        Integer numValueOf = null;
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(royalRoadProvider2, elementSelectFirst4 != null ? elementSelectFirst4.attr("src") : null));
                        Element elementSelectFirst5 = elementSelectFirst.selectFirst("> div.stats");
                        if (elementSelectFirst5 != null && (elementsSelect2 = elementSelectFirst5.select("> div")) != null && (element2 = elementsSelect2.get(1)) != null && (elementSelectFirst3 = element2.selectFirst("> span")) != null && (strAttr2 = elementSelectFirst3.attr("title")) != null && (floatOrNull = StringsKt.toFloatOrNull(strAttr2)) != null) {
                            numValueOf = Integer.valueOf((int) (floatOrNull.floatValue() * 200));
                        }
                        newSearchResponse.setRating(numValueOf);
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        String str2;
        RoyalRoadProvider royalRoadProvider;
        ChapterData chapterDataNewChapterData$default;
        Element elementSelectFirst;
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
        Object objNewStreamResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i != 0) {
            if (i == 1) {
                String str3 = (String) anonymousClass1.L$1;
                RoyalRoadProvider royalRoadProvider2 = (RoyalRoadProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj = coroutine_suspended;
                str2 = str3;
                royalRoadProvider = royalRoadProvider2;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
            }
        }
        ResultKt.throwOnFailure(objNewStreamResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = str;
        anonymousClass1.label = 1;
        Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj = coroutine_suspended;
        if (obj2 == obj) {
            return obj;
        }
        str2 = str;
        objNewStreamResponse$default = obj2;
        royalRoadProvider = this;
        NiceResponse niceResponse = (NiceResponse) objNewStreamResponse$default;
        Document document = niceResponse.getDocument();
        Element elementSelectFirst2 = document.selectFirst("h1.font-white");
        String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
        if (strText == null) {
            throw new ErrorLoadingException("Name not found for '" + str2 + "'");
        }
        Integer intOrNull = StringsKt.toIntOrNull(StringsKt.substringBefore$default(StringsKt.substringAfter$default(niceResponse.getText(), "window.fictionId = ", (String) null, 2, (Object) null), ";", (String) null, 2, (Object) null));
        Elements elementsSelect = document.select("div.portlet-body > table > tbody > tr");
        Intrinsics.checkNotNull(elementsSelect);
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            String strAttr = element.attr("data-url");
            if (strAttr == null) {
                chapterDataNewChapterData$default = null;
            } else {
                Intrinsics.checkNotNull(strAttr);
                final Elements elementsSelect2 = element.select("> td");
                Intrinsics.checkNotNull(elementsSelect2);
                Element element2 = (Element) CollectionsKt.getOrNull(elementsSelect2, 0);
                String strText2 = (element2 == null || (elementSelectFirst = element2.selectFirst("> a")) == null) ? null : elementSelectFirst.text();
                if (strText2 == null) {
                    chapterDataNewChapterData$default = null;
                } else {
                    Intrinsics.checkNotNull(strText2);
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(royalRoadProvider, strText2, strAttr, false, new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.providers.RoyalRoadProvider$load$data$1$1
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
                            Element elementSelectFirst3 = elementsSelect2.get(1).selectFirst("> a > time");
                            newChapterData.setDateOfRelease(elementSelectFirst3 != null ? elementSelectFirst3.text() : null);
                        }
                    }, 4, null);
                }
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        AnonymousClass2 anonymousClass2 = royalRoadProvider.new AnonymousClass2(intOrNull, document, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 2;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(royalRoadProvider, strText, str2, arrayList, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.RoyalRoadProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: RoyalRoadProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.RoyalRoadProvider$load$2", f = "RoyalRoadProvider.kt", i = {0}, l = {283}, m = "invokeSuspend", n = {"$this$newStreamResponse"}, s = {"L$0"})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        final /* synthetic */ Integer $fictionId;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Integer num, Document document, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$fictionId = num;
            this.$document = document;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = RoyalRoadProvider.this.new AnonymousClass2(this.$fictionId, this.$document, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            StreamResponse streamResponse;
            StreamResponse streamResponse2;
            String strJoinToString$default;
            String strText;
            String strReplace$default;
            String strReplace$default2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                StreamResponse streamResponse3 = (StreamResponse) this.L$0;
                this.L$0 = streamResponse3;
                this.L$1 = streamResponse3;
                this.label = 1;
                Object objLoadRelated = RoyalRoadProvider.this.loadRelated(this.$fictionId, this);
                if (objLoadRelated == coroutine_suspended) {
                    return coroutine_suspended;
                }
                streamResponse = streamResponse3;
                obj = objLoadRelated;
                streamResponse2 = streamResponse;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                streamResponse = (StreamResponse) this.L$1;
                streamResponse2 = (StreamResponse) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            streamResponse.setRelated((List) obj);
            for (Element element : this.$document.select("div.col-md-8 > div.margin-bottom-10 > span.label")) {
                if (element.hasText() && MainAPIKt.setStatus(streamResponse2, element.text())) {
                    break;
                }
            }
            Elements elementsSelect = this.$document.select("ul.list-unstyled").get(1).select("> li");
            Intrinsics.checkNotNull(elementsSelect);
            Element element2 = (Element) CollectionsKt.getOrNull(elementsSelect, 1);
            Integer numBoxInt = null;
            streamResponse2.setViews((element2 == null || (strText = element2.text()) == null || (strReplace$default = StringsKt.replace$default(strText, ",", "", false, 4, (Object) null)) == null || (strReplace$default2 = StringsKt.replace$default(strReplace$default, ".", "", false, 4, (Object) null)) == null) ? null : Boxing.boxInt(Integer.parseInt(strReplace$default2)));
            Element elementSelectFirst = this.$document.selectFirst("div.fic-header > div > .cover-art-container > img");
            streamResponse2.setPosterUrl(elementSelectFirst != null ? elementSelectFirst.attr("src") : null);
            Elements elementsSelect2 = this.$document.select("div.description > div");
            Elements elementsSelect3 = elementsSelect2.select("> p");
            if (elementsSelect3.isEmpty() && elementsSelect2.hasText()) {
                String strText2 = elementsSelect2.text();
                Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                strJoinToString$default = StringsKt.replace$default(strText2, "\n", "\n\n", false, 4, (Object) null);
            } else {
                Intrinsics.checkNotNull(elementsSelect3);
                strJoinToString$default = CollectionsKt.joinToString$default(elementsSelect3, "\n\n", null, null, 0, null, new Function1<Element, CharSequence>() { // from class: com.lagradost.quicknovel.providers.RoyalRoadProvider.load.2.1
                    @Override // kotlin.jvm.functions.Function1
                    public final CharSequence invoke(Element element3) {
                        String strText3 = element3.text();
                        Intrinsics.checkNotNullExpressionValue(strText3, "text(...)");
                        return strText3;
                    }
                }, 30, null);
            }
            streamResponse2.setSynopsis(strJoinToString$default);
            Element elementSelectFirst2 = this.$document.selectFirst("h4.font-white > span > a");
            streamResponse2.setAuthor(elementSelectFirst2 != null ? elementSelectFirst2.text() : null);
            Element elementSelectFirst3 = this.$document.selectFirst("span.font-red-sunglo");
            String strAttr = elementSelectFirst3 != null ? elementSelectFirst3.attr("data-content") : null;
            Elements elementsSelect4 = this.$document.select("span.tags > a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
            Elements elements = elementsSelect4;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
            Iterator<Element> it = elements.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().text());
            }
            streamResponse2.setTags(arrayList);
            if (strAttr != null) {
                try {
                    String strSubstring = strAttr.substring(0, StringsKt.indexOf$default((CharSequence) strAttr, JsonPointer.SEPARATOR, 0, false, 6, (Object) null));
                    Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                    if (strSubstring != null) {
                        numBoxInt = Boxing.boxInt((int) (Float.parseFloat(strSubstring) * 200));
                    }
                } catch (Exception unused) {
                }
            }
            streamResponse2.setRating(numBoxInt);
            Unit unit = Unit.INSTANCE;
            return Unit.INSTANCE;
        }
    }

    private final void addAuthorNotes(Element chapter, Document document) {
        Element elementSelectFirst;
        Element elementSelectFirst2;
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        Elements elementsSelect = document.select("div.author-note");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        for (Element element : elementsSelect) {
            Element elementParent = element.parent();
            if (elementParent != null) {
                Intrinsics.checkNotNull(elementParent);
                Element elementParent2 = elementParent.parent();
                if (elementParent2 != null) {
                    Intrinsics.checkNotNull(elementParent2);
                    Element elementParent3 = chapter.parent();
                    if (elementParent3 != null) {
                        Intrinsics.checkNotNull(elementParent3);
                        if (Intrinsics.areEqual(elementParent2, elementParent3)) {
                            boolean z = elementParent.elementSiblingIndex() < chapter.elementSiblingIndex();
                            String strHtml = element.html();
                            Intrinsics.checkNotNull(strHtml);
                            if (!(!StringsKt.isBlank(strHtml))) {
                                strHtml = null;
                            }
                            if (strHtml != null) {
                                if (z) {
                                    sb.append(strHtml);
                                } else {
                                    sb2.append(strHtml);
                                }
                            }
                        }
                    }
                }
            }
        }
        if (sb.length() > 0 && (elementSelectFirst2 = Jsoup.parse(StringsKt.trimIndent("\n                <div class=\"qnauthornotecontainer\">\n                    <div class=\"qnauthornote\">" + ((Object) sb) + "</div>\n                    <div class=\"qnauthornoteseparator\"><p>━━━━━━━━━━━━━━━━━━━━</p><p>&nbsp;</p></div>\n                </div>\n                ")).selectFirst("div")) != null) {
            chapter.prependChild(elementSelectFirst2);
        }
        if (sb2.length() <= 0 || (elementSelectFirst = Jsoup.parse(StringsKt.trimIndent("\n                <div class=\"qnauthornotecontainer\">\n                    <div class=\"qnauthornoteseparator\"><p>&nbsp;</p><p>━━━━━━━━━━━━━━━━━━━━</p></div>\n                    <div class=\"qnauthornote\">" + ((Object) sb2) + "</div>\n                </div>\n                ")).selectFirst("div")) == null) {
            return;
        }
        chapter.appendChild(elementSelectFirst);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01741 c01741;
        RoyalRoadProvider royalRoadProvider;
        if (continuation instanceof C01741) {
            c01741 = (C01741) continuation;
            if ((c01741.label & Integer.MIN_VALUE) != 0) {
                c01741.label -= Integer.MIN_VALUE;
            } else {
                c01741 = new C01741(continuation);
            }
        } else {
            c01741 = new C01741(continuation);
        }
        Object obj = c01741.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01741.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01741.L$0 = this;
            c01741.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01741, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            royalRoadProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            royalRoadProvider = (RoyalRoadProvider) c01741.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Document document = ((NiceResponse) obj).getDocument();
        Elements elementsSelect = document.select("style");
        Regex regex = new Regex("^\\s*(\\..*)\\s*\\{", RegexOption.MULTILINE);
        Element elementSelectFirst = document.selectFirst("div.chapter-content");
        if (elementSelectFirst == null) {
            return null;
        }
        royalRoadProvider.addAuthorNotes(elementSelectFirst, document);
        Intrinsics.checkNotNull(elementsSelect);
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            String string = it.next().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            Iterator it2 = Regex.findAll$default(regex, string, 0, 2, null).iterator();
            while (it2.hasNext()) {
                String str2 = ((MatchResult) it2.next()).getGroupValues().get(1);
                if (str2.length() > 0) {
                    elementSelectFirst.select(str2).remove();
                }
            }
        }
        return elementSelectFirst.html();
    }
}
