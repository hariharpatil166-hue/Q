package com.lagradost.quicknovel.providers;

import android.util.Log;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.core.util.Separators;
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
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;

/* JADX INFO: compiled from: ShanghaiFantasyProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\u0006\u0010\u001e\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001fJ\u0018\u0010 \u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u001e\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001fJ4\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\b2\b\u0010$\u001a\u0004\u0018\u00010\u000e2\b\u0010%\u001a\u0004\u0018\u00010\u000e2\b\u0010&\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u0010'J\u001c\u0010(\u001a\b\u0012\u0004\u0012\u00020)0\f2\u0006\u0010*\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010\u001fJ\u0010\u0010+\u001a\u00020\u000e2\u0006\u0010,\u001a\u00020\u000eH\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0016\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0013R\u0014\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u000e0\fX\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0010¨\u0006-"}, d2 = {"Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainCategories", "", "Lkotlin/Pair;", "", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "name", "getName", "tagList", "tags", "getTags", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "unescapeHtmlText", "escaped", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class ShanghaiFantasyProvider extends MainAPI {
    private final List<Pair<String, String>> mainCategories;
    private final List<String> tagList;
    private final List<Pair<String, String>> tags;
    private final String name = "Shanghai Fantasy";
    private final String mainUrl = "https://shanghaifantasy.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_shanghaifantasy;
    private final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: ShanghaiFantasyProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider", f = "ShanghaiFantasyProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {162, 197, 224}, m = "load", n = {"this", "url", "this", "url", "name", "cover", NotificationCompat.CATEGORY_STATUS, "author", "genresList", "synopsis", "category", "chaptersList", "pageNo", "maxPageChapters"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "I$0", "I$1"})
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ShanghaiFantasyProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ShanghaiFantasyProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider", f = "ShanghaiFantasyProvider.kt", i = {0, 0, 1, 1, 2, 2, 2, 2, 2}, l = {234, 246, 256}, m = "loadHtml", n = {"this", "url", "this", "url", "this", "url", "workCategory", "pageNo", "maxPageChapters"}, s = {"L$0", "L$1", "L$0", "L$1", "L$0", "L$1", "L$2", "I$0", "I$1"})
    static final class C01791 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C01791(Continuation<? super C01791> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ShanghaiFantasyProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ShanghaiFantasyProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider", f = "ShanghaiFantasyProvider.kt", i = {0, 0}, l = {133}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01801 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01801(Continuation<? super C01801> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ShanghaiFantasyProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ShanghaiFantasyProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider", f = "ShanghaiFantasyProvider.kt", i = {0}, l = {149}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01811 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01811(Continuation<? super C01811> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ShanghaiFantasyProvider.this.search(null, this);
        }
    }

    public ShanghaiFantasyProvider() {
        List<String> listListOf = CollectionsKt.listOf((Object[]) new String[]{"'70s", "1960s", "1970s", "1970s Setting", "1980", "1980s", "1990s", "1V1", "70's Setting", "80s Setting", "Abandoned", "Abandoned Child", "ABO", "Abuse", "abuse scum", "Abuse Scumbag", "Abusive Characters", "Action", "Adopted Children", "Adorable Baby", "Adult", "Adventure", "Age Gap", "All Chapters Unlocked", "All Walks of Life", "Alpha Male", "Alpha/Beta/Omega/", "Alternate History", "Alternate World", "Amnesia", "Ancient", "Ancient and Modern Times", "Ancient China", "Ancient Farming", "Ancient Romance", "ancient style", "Ancient Times", "Angst", "Antagonist", "Apocalypse", "Arranged Marriage", "Artist (Painter)", "Awaken", "beast world", "Beastmen", "Beautiful Female Lead", "Beautiful protagonist", "BG", "Bickering Couple", "big brother", "BL", "Book Transmigration", "Both Pure", "Broken Mirror Reunion", "Building a Fortune", "Building Fortune", "Business", "Business management", "Bussiness", "Campus", "Campus Romance", "Cannon Fodder", "Capitalist Heiress", "Career Development", "Career Woman", "celebrity", "CEO", "Character Growth", "Charming Protagonist", "Chasing wife", "Child", "Childcare", "Childhood Love", "Childhood Sweethearts", "Chubby MC", "Cold-Hearted Prince", "College Life", "Comedy", "coming-of-age", "Competition", "contemporary", "Contract Marriage", "Cooking", "Countryside", "Court Marquis", "Court Nobility", "Crematorium Arc", "Crime", "Crime Fiction", "Crime Investigation", "Criminal", "Criminal Investigation", "cross-class encounters", "Crossing", "Cultivation", "Cunning Beauty", "Cute Babies", "cute baby", "Cute Child", "Cute Children", "Cute Protagonist", "Daily life", "Daily life with the Army", "Dark Villain", "Defying Fate", "Delicate Beauty", "Demons", "Depression", "Devoted Love", "Dimensional Space", "Disguise", "Divorce", "Divorced", "domi", "Doting Brother", "Doting Husband", "Doting Love Interest", "doting wife", "Double Purity", "Drama", "Dual Male Leads", "Easy", "Ecchi", "Elite", "Emperor", "Emptying Supplies", "Enemies to Lovers", "Ensemble Cast", "Ensemble Cast of Cannon Fodders", "Entertainment", "Entertainment Industry", "Era", "Era Farming", "Era novel", "Everyday Life", "Ex-Lovers", "Face-Slapping", "Face-Slapping Drama", "Face-Slapping Fiction", "Fake Daughter", "Fake Marriage", "fake vs. real", "fake vs. real daughter", "fake vs. real heiress", "Familial Love", "Family", "family affairs", "Family Bonds", "Family conflict", "Family Doting", "Family Drama", "Family Life", "family matters", "Famine Survival", "Famine Years", "Fanfiction", "Fanfiction (BL - Boys' Love/Yuri)", "Fantasy", "Fantasy Romance", "Farming", "Farming life", "Female Dominated", "Female Lead", "Female Protagonist", "Flash Marriage", "Flirtatious Beauty", "Food", "Forced Love", "Forced Marriage", "Forced Marriage & Possession", "forced plunder", "Fortune", "Frail Heroine", "FREE NOVEL‼️", "Friendship", "funny light", "Funny MC", "Game", "Game World", "Gender Bender", "General", "Getting Rich", "Ghost", "Girls Love", "Golden Finger", "Gourmet Food", "Group Favorite", "Group Pampering", "Growth System", "handsome male lead", "Harem", "HE", "Healing", "Heartwarming", "Heartwarming Daily Life", "Heaven’s Chosen", "Hidden Identity", "Hidden Marriage", "Historical", "Historical Era", "Historical Fiction", "Historical Romance", "Horror", "Humor", "Industry Elite", "Inner Courtyard Schemes", "Inspirational", "Interstellar", "Isekai", "Josei", "Just Sweetness", "large age gap", "Lazy", "Light Family Feuds", "Light Mystery", "Light Political Intrigue", "light romance", "Light-hearted", "Lighthearted", "Little Black Room", "Live Streaming", "Livestream", "livestreaming", "Lost Memory", "love", "Love After Marriage", "Love and Hate", "love as a battlefield", "love at first sight", "Love Later", "Love-hate relationship", "Lucky Charm", "Lucky Koi", "Lucky Protagonist", "Magic", "magical space", "male", "Male Protagonist", "Marriage", "Marriage Before Love", "Marriage First", "Martial Arts", "Match Made in Heaven", "Matriarchal Society", "Mature", "Mecha", "medical skills", "Medicine", "Medicine and Poison", "Melodrama", "Metaphysics", "Military", "Military Husband", "Military Island", "Military Life", "Military Marriage", "Military Romance", "Military Wedding", "Military Wife", "mind reading", "Misunderstanding", "Misunderstandings", "Modern", "Modern Day", "Modern Fantasy", "Modern Romance", "Modern/Contemporary", "Money Depreciation", "Motivational", "Mpreg", "Multiple Children", "Multiple Male Lead", "murder", "mutant", "Mutual Devotion", "Mutual Purity", "Mystery", "mystical face-slapping", "Mythical Beasts", "Mythology", "No CP", "No Rekindling of Old Flames", "No Schemes", "Non-human", "Obsessive Gong", "Obsessive love", "Office", "officialdom", "Older Love Interests", "omegaverse", "palace fighting", "Palace Struggles", "Pampering Wife", "Past Life", "Perfect Match", "Period Fiction", "Period Novel", "planes", "Plot Divergence", "Points Mall", "Poor Protagonist", "poor to powerful", "Poor to rich", "Popularity", "Possessive Love", "Possessive Male Lead", "Power Couple", "Power Fantasy", "Powerful Protagonist", "pregnancy", "Present Life", "President ML", "princess", "Protective Male Lead", "Psychological", "pursuing love", "Quick transmigration", "quick wear", "raising a baby", "Raising Children", "Real Daughter", "rebellion", "Rebirth", "Reborn", "Redemption", "Refreshing Fiction", "reincarnation", "Remarriage", "Reunion", "Revenge", "Revenge Drama", "Rich CEO", "Rich Family", "Rich President", "Rivalry", "Romance", "Romance of the Republic of China", "Romantic Comedy", "Royal Family", "Royalty", "Rural", "Rural life", "Ruthless Crown Prince", "Salted fish", "SameSexMarriage", "Schemes and Conspiracies", "Scheming Female Lead", "School Life", "Sci-fi", "Scum Abuse", "Scumbag Husband", "Second Chance", "Second Marriage", "Secret Crush", "Secret Identity", "Secret Love", "sect", "Seductive", "seinen", "Serious Drama", "Short Story", "Shoujo", "Shoujo Ai", "Shounen", "Shounen Ai", "Showbiz", "Sickly Beauty Shou", "Side Character Rise", "Slice", "Slice of Life", "Slight Magical Ability", "Slow Burn", "slow romance", "Slow-burn Romance", "smart couple", "Smut", "Space", "Space Ability", "Space Spirit", "Special Love", "Spirit Demons", "spoil", "Spoiled", "Spoiling Wife", "spy", "Starry Sky", "Stepmother", "stockpiling", "stolen", "Streaming", "strong", "Strong Female Lead", "Strong Love Interest", "strong pampering", "Student Life", "Studying", "Supernatural", "supporting characters", "Supporting Female Character", "Survival", "Suspense", "Swapped Baby", "Sweet", "Sweet Doting", "Sweet Love", "Sweet Pampering", "sweet pet", "Sweet Revenge", "Sweet Romance", "Sweet Story", "SweetNovel", "system", "System Fantasy", "System Transmigration", "Taciturn Rugged Man", "Thriller", "Time Travel", "Top-Notch Relatives", "Tragedy", "Transformation", "Transmigration", "transmigration into a novel", "Transmigration into Books", "Transmigration to the 1970s", "Traveling through space", "Traveling through time", "Treasure Appraisal", "Underdog Triumph", "Uniform Romance", "Unlimited Flow", "Unrequited Love", "Urban", "urban life", "urban realism", "Urban romance", "Vampires", "Village Life", "Villain", "war", "Weak to Strong", "wealthy characters", "Wealthy Families", "Wealthy Family", "Wealthy Male Lead", "Wealthy/Powerful Male Lead", "White Moonlight", "Wife-Chasing Crematorium", "Wish Fulfillment Novel", "Workplace", "Wuxia", "Xianxia", "Xuanhuan", "yandere", "Yandere Character", "Yandere Male Leads", "Yaoi", "Younger Love Interest", "Youth", "Yuri", "Zombie"});
        this.tagList = listListOf;
        List listListOf2 = CollectionsKt.listOf(TuplesKt.to("All", ""));
        List<String> list = listListOf;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (String str : list) {
            arrayList.add(TuplesKt.to(str, StringsKt.replace$default(str, Separators.DEFAULT_ROOT_VALUE_SEPARATOR, "+", false, 4, (Object) null)));
        }
        this.tags = CollectionsKt.plus((Collection) listListOf2, (Iterable) arrayList);
        this.mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Completed", "Completed"), TuplesKt.to("Draft", "Draft"), TuplesKt.to("Dropped", "Dropped"), TuplesKt.to("Hiatus", "Hiatus"), TuplesKt.to("Ongoing", "Ongoing")});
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
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    private final String unescapeHtmlText(String escaped) {
        String strText = Jsoup.parse(escaped).text();
        Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
        return strText;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01801 c01801;
        String str4;
        final ShanghaiFantasyProvider shanghaiFantasyProvider;
        String permalink;
        String str5 = str3;
        if (continuation instanceof C01801) {
            c01801 = (C01801) continuation;
            if ((c01801.label & Integer.MIN_VALUE) != 0) {
                c01801.label -= Integer.MIN_VALUE;
            } else {
                c01801 = new C01801(continuation);
            }
        } else {
            c01801 = new C01801(continuation);
        }
        Object obj = c01801.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01801.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            Log.d("ShanghaiFantasy", "loadMainPage raw params: page=" + i + ", mainCategory=" + str + ", orderBy=" + str2 + ", tag=" + str5);
            String str6 = str5;
            String str7 = "";
            if (str6 == null || str6.length() == 0 || StringsKt.equals(str5, "all", true) || StringsKt.equals(str5, "null", true) || StringsKt.equals(str5, "none", true)) {
                str5 = "";
            }
            String str8 = str;
            if (str8 != null && str8.length() != 0 && !StringsKt.equals(str, "all", true) && !StringsKt.equals(str, "null", true) && !StringsKt.equals(str, "none", true)) {
                str7 = str;
            }
            str4 = getMainUrl() + "/wp-json/fiction/v1/novels/?novelstatus=" + str7 + "&term=" + str5 + "&page=" + i + "&orderby=&order=&query=";
            Log.d("ShanghaiFantasy", "loadMainPage URL: " + str4);
            Requests app = MainActivity.INSTANCE.getApp();
            c01801.L$0 = this;
            c01801.L$1 = str4;
            c01801.label = 1;
            Object obj2 = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c01801, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            shanghaiFantasyProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01801.L$1;
            shanghaiFantasyProvider = (ShanghaiFantasyProvider) c01801.L$0;
            ResultKt.throwOnFailure(obj);
        }
        String text = ((NiceResponse) obj).getText();
        ObjectMapper mapper = shanghaiFantasyProvider.mapper;
        Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
        Iterable<ShanghaiFantasyNovel> iterable = (Iterable) mapper.readValue(text, new TypeReference<List<? extends ShanghaiFantasyNovel>>() { // from class: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadMainPage$$inlined$readValue$1
        });
        ArrayList arrayList = new ArrayList();
        for (final ShanghaiFantasyNovel shanghaiFantasyNovel : iterable) {
            String title = shanghaiFantasyNovel.getTitle();
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (title != null && (permalink = shanghaiFantasyNovel.getPermalink()) != null) {
                ShanghaiFantasyProvider shanghaiFantasyProvider2 = shanghaiFantasyProvider;
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(shanghaiFantasyProvider2, shanghaiFantasyProvider.unescapeHtmlText(title), MainAPIKt.fixUrl(shanghaiFantasyProvider2, permalink), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadMainPage$novels$1$1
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
                        Object novelImage = shanghaiFantasyNovel.getNovelImage();
                        newSearchResponse.setPosterUrl(novelImage instanceof String ? MainAPIKt.fixUrlNull(shanghaiFantasyProvider, (String) novelImage) : null);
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
        C01811 c01811;
        final ShanghaiFantasyProvider shanghaiFantasyProvider;
        String permalink;
        if (continuation instanceof C01811) {
            c01811 = (C01811) continuation;
            if ((c01811.label & Integer.MIN_VALUE) != 0) {
                c01811.label -= Integer.MIN_VALUE;
            } else {
                c01811 = new C01811(continuation);
            }
        } else {
            c01811 = new C01811(continuation);
        }
        Object obj = c01811.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01811.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = getMainUrl() + "/wp-json/fiction/v1/novels/?novelstatus=&term=&page=1&orderby=&order=&query=" + URLEncoder.encode(str, "UTF-8");
            Requests app = MainActivity.INSTANCE.getApp();
            c01811.L$0 = this;
            c01811.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01811, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            shanghaiFantasyProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            shanghaiFantasyProvider = (ShanghaiFantasyProvider) c01811.L$0;
            ResultKt.throwOnFailure(obj);
        }
        String text = ((NiceResponse) obj).getText();
        ObjectMapper mapper = shanghaiFantasyProvider.mapper;
        Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
        Iterable<ShanghaiFantasyNovel> iterable = (Iterable) mapper.readValue(text, new TypeReference<List<? extends ShanghaiFantasyNovel>>() { // from class: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$search$$inlined$readValue$1
        });
        ArrayList arrayList = new ArrayList();
        for (final ShanghaiFantasyNovel shanghaiFantasyNovel : iterable) {
            String title = shanghaiFantasyNovel.getTitle();
            SearchResponse searchResponseNewSearchResponse$default = null;
            if (title != null && (permalink = shanghaiFantasyNovel.getPermalink()) != null) {
                ShanghaiFantasyProvider shanghaiFantasyProvider2 = shanghaiFantasyProvider;
                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(shanghaiFantasyProvider2, shanghaiFantasyProvider.unescapeHtmlText(title), MainAPIKt.fixUrl(shanghaiFantasyProvider2, permalink), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$search$2$1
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
                        Object novelImage = shanghaiFantasyNovel.getNovelImage();
                        newSearchResponse.setPosterUrl(novelImage instanceof String ? MainAPIKt.fixUrlNull(shanghaiFantasyProvider, (String) novelImage) : null);
                    }
                }, 4, null);
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:103:0x0304  */
    /* JADX WARN: Code duplicated, block: B:111:0x0324  */
    /* JADX WARN: Code duplicated, block: B:114:0x0349  */
    /* JADX WARN: Code duplicated, block: B:118:0x0388  */
    /* JADX WARN: Code duplicated, block: B:120:0x03b7 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:122:0x03b9  */
    /* JADX WARN: Code duplicated, block: B:124:0x0311 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:127:0x02fe A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:98:0x02cc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:99:0x02cd  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r1v16 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6, types: [int] */
    /* JADX WARN: Type inference failed for: r5v15 */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference failed for: r5v9, types: [int] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:99:0x02cd -> B:100:0x02e0). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.lagradost.quicknovel.MainAPI
    public java.lang.Object load(java.lang.String r41, kotlin.coroutines.Continuation<? super com.lagradost.quicknovel.LoadResponse> r42) {
        /*
            Method dump skipped, instruction units count: 994
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider.load(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: ShanghaiFantasyProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$load$2", f = "ShanghaiFantasyProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $cover;
        final /* synthetic */ List<String> $genresList;
        final /* synthetic */ ReleaseStatus $status;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, String str3, List<String> list, ReleaseStatus releaseStatus, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$cover = str;
            this.$synopsis = str2;
            this.$author = str3;
            this.$genresList = list;
            this.$status = releaseStatus;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = ShanghaiFantasyProvider.this.new AnonymousClass2(this.$cover, this.$synopsis, this.$author, this.$genresList, this.$status, continuation);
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
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(ShanghaiFantasyProvider.this, this.$cover));
            streamResponse.setSynopsis(this.$synopsis);
            streamResponse.setAuthor(this.$author);
            streamResponse.setTags(this.$genresList);
            streamResponse.setStatus(this.$status);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:58:0x01d3 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:59:0x01d4  */
    /* JADX WARN: Code duplicated, block: B:63:0x01ff A[Catch: Exception -> 0x022b, TryCatch #1 {Exception -> 0x022b, blocks: (B:60:0x01db, B:61:0x01f9, B:63:0x01ff, B:69:0x0220, B:66:0x0212), top: B:84:0x01db }] */
    /* JADX WARN: Code duplicated, block: B:71:0x0225  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:86:0x020f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:87:0x0212 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:88:? A[LOOP:0: B:61:0x01f9->B:88:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:59:0x01d4 -> B:84:0x01db). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.lagradost.quicknovel.MainAPI
    public java.lang.Object loadHtml(java.lang.String r42, kotlin.coroutines.Continuation<? super java.lang.String> r43) {
        /*
            Method dump skipped, instruction units count: 616
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.ShanghaiFantasyProvider.loadHtml(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
