package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import androidx.core.text.util.LocalePreferences;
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
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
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
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Element;

/* JADX INFO: compiled from: NovelBuddyProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010%\u001a\u00020\u00042\u0006\u0010&\u001a\u00020\u0004H\u0002J\u0016\u0010'\u001a\u00020(2\u0006\u0010&\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010)J\u0018\u0010*\u001a\u0004\u0018\u00010\u00042\u0006\u0010&\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010)J4\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\u00102\b\u0010.\u001a\u0004\u0018\u00010\u00042\b\u0010/\u001a\u0004\u0018\u00010\u00042\b\u00100\u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u00101J\u001c\u00102\u001a\b\u0012\u0004\u0012\u0002030\u001f2\u0006\u00104\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010)R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u001b\u0010\u0005\u001a\u00020\u00068BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\t\u0010\n\u001a\u0004\b\u0007\u0010\bR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0010X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R#\u0010\u0016\u001a\n \u0018*\u0004\u0018\u00010\u00170\u00178BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001b\u0010\n\u001a\u0004\b\u0019\u0010\u001aR\u0014\u0010\u001c\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0015R&\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040 0\u001fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"R&\u0010#\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040 0\u001fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b$\u0010\"¨\u00065"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "apiUrl", "", "fwnRegex", "Lkotlin/text/Regex;", "getFwnRegex", "()Lkotlin/text/Regex;", "fwnRegex$delegate", "Lkotlin/Lazy;", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "name", "getName", "orderBys", "", "Lkotlin/Pair;", "getOrderBys", "()Ljava/util/List;", "tags", "getTags", "fixUrl", "url", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NovelBuddyProvider extends MainAPI {
    private final String name = "NovelBuddy";
    private final String mainUrl = "https://novelbuddy.me";
    private final String apiUrl = "https://api.novelbuddy.me";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_novelbuddy;

    /* JADX INFO: renamed from: fwnRegex$delegate, reason: from kotlin metadata */
    private final Lazy fwnRegex = LazyKt.lazy(new Function0<Regex>() { // from class: com.lagradost.quicknovel.providers.NovelBuddyProvider$fwnRegex$2
        @Override // kotlin.jvm.functions.Function0
        public final Regex invoke() {
            return new Regex("(?:𝐟|ᵮ|𝑓|𝒇|𝒻|𝓯|𝔣|𝕗|𝖿|𝗳|𝙛|𝚏|ꬵ|ꞙ|ẝ|𝖋|ⓕ|ｆ|ƒ|ḟ|ʃ|բ|ᶠ|⒡|ſ|ꊰ|ʄ|∱|ᶂ|𝘧|\\bf)(?:𝚛|ꭇ|ᣴ|ℾ|𝚪|𝛤|𝜞|𝝘|𝞒|Ⲅ|Г|Ꮁ|ᒥ|ꭈ|ⲅ|ꮁ|ⓡ|ｒ|ŕ|ṙ|ř|ȑ|ȓ|ṛ|ṝ|ŗ|г|Ր|ɾ|ᥬ|ṟ|ɍ|ʳ|⒭|ɼ|ѓ|ᴦ|ᶉ|𝐫|𝑟|𝒓|𝓇|repr|rarr|𝔯|𝕣|𝖗|𝗋|𝗿|𝘳|𝙧|ᵲ|ґ|ᵣ|r)(?:ə|ә|ⅇ|ꬲ|ꞓ|⋴|𝛆|𝛜|𝜀|𝜖|𝜺||𝝴|𝞊|𝞮|𝟄|ⲉ|ꮛ|𐐩|Ꞓ|Ⲉ|⍷|𝑒|𝓮|𝕖|𝖊|𝘦|𝗲|𝚎|𝙚|𝒆|𝔢|𝖾|𝐞|Ҿ|ҿ|ⓔ|ｅ|⒠|è|ᧉ|é|ᶒ|ê|ɘ|ἔ|ề|ế|ễ|૯|ǝ|є|ε|ē|ҽ|ɛ|ể|ẽ|ḕ|ḗ|ĕ|ė|ë|ẻ|ě|ȅ|ȇ|ẹ|ệ|ȩ|ɇ|ę|ḝ|ḙ|ḛ|℮|е|ԑ|ѐ|ӗ|ᥱ|ё|ἐ|ἑ|ἒ|ἓ|ἕ|ℯ|e)(?:ⓛ|ｌ|ŀ|ĺ|ľ|ḷ|ḹ|ḷ|ļ|Ӏ|ℓ|ḽ|ḻ|ł|ﾚ|ɭ|ƚ|ɫ|ⱡ|\\||\\\\|Ɩ|⒧|ʅ|ǀ|ו|ן|Ι|І|｜|ᶩ|ӏ|𝓘|𝕀|𝖨|𝗜|𝘐|𝐥|𝑙|𝒍|𝓁|𝔩|𝕝|𝖑|ލ|𝗅|𝗹|ލ|𝗅|𝗹|𝘭|l)(?:.?(?:𝝌|ｃ|ⅽ|𝐜|𝑐|𝒄|𝒸|𝓬|𝔠|𝕔|𝖈|𝖈|𝗰|𝘤|𝙘|𝚌|🇨|🇨|ᥴ|ᒼ|ⅽ|c)(?:ం|ం|ം|ං|૦|௦|۵|ℴ|𝒐|𝒐|𝒐|ꬽ|𝝄|𝛔|𝜎|𝝈|𝞂|ჿ|𝚘|০|୦|ዐ|𝗈|𝞼|ဝ|ⲟ|𝙤|၀|𐐬|𝔬|𐓪|𝓸|🇴|⍤|○|ϙ|🅾|𝒪|𝖮|𝟢|𝟶|𝙾|o|𝗼|𝕠|𝜊|𝐨|𝝾|𝞸|ᐤ|ⓞ|ѳ|᧐|ᥲ|ð|ｏ|ఠ|ᦞ|Փ|ò|ө|ӧ|ó|º|ō|ô|ǒ|ȏ|ŏ|ồ|ȭ|ṏ|ὄ|ṑ|ṓ|ȯ|ȫ|๏|ᴏ|ő|ö|ѻ|о|ዐ|ǭ|ȱ|০|୦|٥|౦|告知|๐|໐|ο|օ|ᴑ|०|੦|ỏ|ơ|ờ|ớ|ỡ|ở|ợ|ọ|ộ|ǫ|ø|ǿ|ɵ|ծ|ὀ|ὁ|ό|ὸ|ό|ὂ|ὃ|ὅ|o)(?:₥|ᵯ|𝖒|𝐦|𝗆|𝔪|𝕞|𝕞|𝕞|ⓜ|ｍ|ന|ᙢ|൩|ḿ|ṁ|ⅿ|ϻ|ṃ|ጠ|ɱ|៳|ᶆ|𝒎|🇲|🇲|🇲|𝚖|𝑚|𝗺|᧕|᧗|m))?", RegexOption.IGNORE_CASE);
        }
    });
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Action", "action"), TuplesKt.to("Action Adventure", "action-adventure"), TuplesKt.to("ActionAdventure", "actionadventure"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Adventcure", "adventcure"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Adventurer", "adventurer"), TuplesKt.to("Anime & Comics", "anime-u0026-comics"), TuplesKt.to("Bender", "bender"), TuplesKt.to("Book & Literature", "booku0026literature"), TuplesKt.to("Chinese", LocalePreferences.CalendarType.CHINESE), TuplesKt.to("Comed", "comed"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("ComedySlice of Life", "comedyslice-of-life"), TuplesKt.to("Cultivation", "cultivation"), TuplesKt.to("Drama", "drama"), TuplesKt.to("dventure", "dventure"), TuplesKt.to("Eastern", "eastern"), TuplesKt.to("Easterni", "easterni"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Ecchi Fantasy", "ecchi-fantasy"), TuplesKt.to("Fan-Fiction", "fan-fiction"), TuplesKt.to("Fanfiction", "fanfiction"), TuplesKt.to("Fantas", "fantas"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("FantasyAction", "fantasyaction"), TuplesKt.to("Game", "game"), TuplesKt.to("Games", "games"), TuplesKt.to("Gender", "gender"), TuplesKt.to("Gender Bender", "gender-bender"), TuplesKt.to("Harem", "harem"), TuplesKt.to("HaremAction", "haremaction"), TuplesKt.to("Haremv", "haremv"), TuplesKt.to("Historica", "historica"), TuplesKt.to("Historical", "historical"), TuplesKt.to("History", "history"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Isekai", "isekai"), TuplesKt.to("Josei", "josei"), TuplesKt.to("lice of Life", "lice-of-life"), TuplesKt.to("Light Novel", "light-novel"), TuplesKt.to("Litrpg", "litrpg"), TuplesKt.to("Lolicon", "lolicon"), TuplesKt.to("Magic", "magic"), TuplesKt.to("Martial", "martial"), TuplesKt.to("Martial Arts", "martial-arts"), TuplesKt.to("Mature", "mature"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Military", "military"), TuplesKt.to("Modern Life", "modern-life"), TuplesKt.to("Movies", "movies"), TuplesKt.to("Myster", "myster"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Mystery.Adventure", "mystery.adventure"), TuplesKt.to("Psychologic", "psychologic"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Reincarnatio", "reincarnatio"), TuplesKt.to("Reincarnation", "reincarnation"), TuplesKt.to("Romanc", "romanc"), TuplesKt.to("Romance", "romance"), TuplesKt.to("Romance.Adventure", "romance.adventure"), TuplesKt.to("Romance.Harem", "romance.harem"), TuplesKt.to("Romance.Smut", "romance.smut"), TuplesKt.to("RomanceAction", "romanceaction"), TuplesKt.to("RomanceAdventure", "romanceadventure"), TuplesKt.to("RomanceHarem", "romanceharem"), TuplesKt.to("Romancei", "romancei"), TuplesKt.to("Romancem", "romancem"), TuplesKt.to("School Life", "school-life"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Seinen Wuxia", "seinen-wuxia"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Shoujo Ai", "shoujo-ai"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Shounen Ai", "shounen-ai"), TuplesKt.to("Slice of Lif", "slice-of-lif"), TuplesKt.to("Slice Of Life", "slice-of-life"), TuplesKt.to("Slice of Lifel", "slice-of-lifel"), TuplesKt.to("Smut", "smut"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Superna", "superna"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("System", "system"), TuplesKt.to("Thriller", "thriller"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Urban", "urban"), TuplesKt.to("Urban Life", "urban-life"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("Yuri", "yuri")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Most Viewed", "views"), TuplesKt.to("Latest Updated", "latest"), TuplesKt.to("Most Popular", "popular"), TuplesKt.to("A-Z", "alphabetical"), TuplesKt.to("Highest Rating", "rating"), TuplesKt.to("Most Chapters", "chapters")});

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.NovelBuddyProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelBuddyProvider$loadHtml$1, reason: invalid class name */
    /* JADX INFO: compiled from: NovelBuddyProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelBuddyProvider", f = "NovelBuddyProvider.kt", i = {0, 0, 0, 1}, l = {232, 241}, m = "loadHtml", n = {"this", "url", "content", "this"}, s = {"L$0", "L$1", "L$2", "L$0"})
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
            return NovelBuddyProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelBuddyProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelBuddyProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelBuddyProvider", f = "NovelBuddyProvider.kt", i = {0, 0}, l = {134}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01321 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01321(Continuation<? super C01321> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelBuddyProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelBuddyProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: NovelBuddyProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelBuddyProvider", f = "NovelBuddyProvider.kt", i = {0}, l = {152}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01331 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01331(Continuation<? super C01331> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return NovelBuddyProvider.this.search(null, this);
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

    private final Regex getFwnRegex() {
        return (Regex) this.fwnRegex.getValue();
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final ObjectMapper getMapper() {
        return (ObjectMapper) this.mapper.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01321 c01321;
        String str4;
        NovelBuddyProvider novelBuddyProvider;
        if (continuation instanceof C01321) {
            c01321 = (C01321) continuation;
            if ((c01321.label & Integer.MIN_VALUE) != 0) {
                c01321.label -= Integer.MIN_VALUE;
            } else {
                c01321 = new C01321(continuation);
            }
        } else {
            c01321 = new C01321(continuation);
        }
        Object obj = c01321.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c01321.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            str4 = this.apiUrl + "/titles/search?page=" + i + "&limit=24&sort=" + (str2 == null ? "views" : str2) + (str3 != null ? "&genres=" + str3 : "");
            Requests app = MainActivity.INSTANCE.getApp();
            c01321.L$0 = this;
            c01321.L$1 = str4;
            c01321.label = 1;
            obj = Requests.get$default(app, str4, null, null, null, null, false, 0, null, 0L, null, false, null, c01321, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelBuddyProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c01321.L$1;
            novelBuddyProvider = (NovelBuddyProvider) c01321.L$0;
            ResultKt.throwOnFailure(obj);
        }
        JsonNode jsonNode = novelBuddyProvider.getMapper().readTree(((NiceResponse) obj).getText()).get("data");
        JsonNode jsonNode2 = jsonNode != null ? jsonNode.get("items") : null;
        ArrayList arrayList = new ArrayList();
        if (jsonNode2 != null) {
            for (final JsonNode jsonNode3 : jsonNode2) {
                JsonNode jsonNode4 = jsonNode3.get("name");
                String strAsText = jsonNode4 != null ? jsonNode4.asText() : null;
                JsonNode jsonNode5 = jsonNode3.get("url");
                String strAsText2 = jsonNode5 != null ? jsonNode5.asText() : null;
                if (strAsText != null && strAsText2 != null) {
                    arrayList.add(MainAPIKt.newSearchResponse$default(novelBuddyProvider, strAsText, strAsText2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelBuddyProvider$loadMainPage$2$1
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
                            JsonNode jsonNode6 = jsonNode3.get("cover");
                            newSearchResponse.setPosterUrl(jsonNode6 != null ? jsonNode6.asText() : null);
                        }
                    }, 4, null));
                }
            }
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01331 c01331;
        NovelBuddyProvider novelBuddyProvider;
        if (continuation instanceof C01331) {
            c01331 = (C01331) continuation;
            if ((c01331.label & Integer.MIN_VALUE) != 0) {
                c01331.label -= Integer.MIN_VALUE;
            } else {
                c01331 = new C01331(continuation);
            }
        } else {
            c01331 = new C01331(continuation);
        }
        Object obj = c01331.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01331.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str2 = this.apiUrl + "/titles/search?q=" + str + "&limit=24&page=1";
            Requests app = MainActivity.INSTANCE.getApp();
            c01331.L$0 = this;
            c01331.label = 1;
            obj = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c01331, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            novelBuddyProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            novelBuddyProvider = (NovelBuddyProvider) c01331.L$0;
            ResultKt.throwOnFailure(obj);
        }
        JsonNode jsonNode = novelBuddyProvider.getMapper().readTree(((NiceResponse) obj).getText()).get("data");
        JsonNode jsonNode2 = jsonNode != null ? jsonNode.get("items") : null;
        ArrayList arrayList = new ArrayList();
        if (jsonNode2 != null) {
            for (final JsonNode jsonNode3 : jsonNode2) {
                JsonNode jsonNode4 = jsonNode3.get("name");
                String strAsText = jsonNode4 != null ? jsonNode4.asText() : null;
                JsonNode jsonNode5 = jsonNode3.get("url");
                String strAsText2 = jsonNode5 != null ? jsonNode5.asText() : null;
                if (strAsText != null && strAsText2 != null) {
                    arrayList.add(MainAPIKt.newSearchResponse$default(novelBuddyProvider, strAsText, strAsText2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.NovelBuddyProvider$search$2$1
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
                            JsonNode jsonNode6 = jsonNode3.get("cover");
                            newSearchResponse.setPosterUrl(jsonNode6 != null ? jsonNode6.asText() : null);
                        }
                    }, 4, null));
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelBuddyProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: NovelBuddyProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "Lcom/lagradost/quicknovel/StreamResponse;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelBuddyProvider$load$2", f = "NovelBuddyProvider.kt", i = {1, 1, 1, 1, 1, 1, 1}, l = {169, 185, 215}, m = "invokeSuspend", n = {"initialManga", "bookId", "title", "poster", "authorName", "synopsisText", "genres"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6"})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super StreamResponse>, Object> {
        final /* synthetic */ String $url;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        final /* synthetic */ NovelBuddyProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, NovelBuddyProvider novelBuddyProvider, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$url = str;
            this.this$0 = novelBuddyProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$url, this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super StreamResponse> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:102:0x0281  */
        /* JADX WARN: Code duplicated, block: B:104:0x028d  */
        /* JADX WARN: Code duplicated, block: B:105:0x0294  */
        /* JADX WARN: Code duplicated, block: B:108:0x029c  */
        /* JADX WARN: Code duplicated, block: B:109:0x02a7  */
        /* JADX WARN: Code duplicated, block: B:112:0x02b0  */
        /* JADX WARN: Code duplicated, block: B:113:0x02b5  */
        /* JADX WARN: Code duplicated, block: B:127:0x031e  */
        /* JADX WARN: Code duplicated, block: B:130:0x0333  */
        /* JADX WARN: Code duplicated, block: B:138:0x0353  */
        /* JADX WARN: Code duplicated, block: B:140:0x035f  */
        /* JADX WARN: Code duplicated, block: B:141:0x0366  */
        /* JADX WARN: Code duplicated, block: B:144:0x036e  */
        /* JADX WARN: Code duplicated, block: B:145:0x0374  */
        /* JADX WARN: Code duplicated, block: B:155:0x03ea A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:183:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:93:0x025c  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Object obj2;
            JsonNode jsonNode;
            String strAsText;
            String str;
            String strAsText2;
            String strJoinToString$default;
            String strAsText3;
            List list;
            String strAsText4;
            Object obj3;
            JsonNode jsonNode2;
            String str2;
            String str3;
            ArrayList arrayList;
            JsonNode jsonNode3;
            String str4;
            String str5;
            Object objNewStreamResponse$default;
            JsonNode jsonNode4;
            JsonNode jsonNode5;
            String strAsText5;
            JsonNode jsonNode6;
            String strSubstring;
            JsonNode jsonNode7;
            JsonNode jsonNode8;
            Iterator<JsonNode> it;
            JsonNode jsonNode9;
            String strAsText6;
            JsonNode jsonNode10;
            String strSubstring2;
            JsonNode jsonNode11;
            String strAsText7;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            String str6 = "id";
            if (i != 0) {
                if (i == 1) {
                    ResultKt.throwOnFailure(obj);
                    obj2 = obj;
                } else {
                    if (i != 2) {
                        if (i != 3) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        ResultKt.throwOnFailure(obj);
                        return obj;
                    }
                    list = (List) this.L$6;
                    strAsText3 = (String) this.L$5;
                    strJoinToString$default = (String) this.L$4;
                    strAsText2 = (String) this.L$3;
                    str = (String) this.L$2;
                    strAsText = (String) this.L$1;
                    jsonNode = (JsonNode) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    obj3 = obj;
                }
                String str7 = strAsText2;
                String str8 = str;
                JsonNode jsonNode12 = jsonNode;
                List list2 = list;
                String str9 = strJoinToString$default;
                str2 = strAsText3;
                str3 = str9;
                JsonNode tree = this.this$0.getMapper().readTree(((NiceResponse) obj3).getText());
                arrayList = new ArrayList();
                jsonNode3 = tree.get("success");
                if (jsonNode3 != null) {
                    if (jsonNode3.asBoolean() && (jsonNode7 = tree.get("data")) != null && (jsonNode8 = jsonNode7.get("chapters")) != null) {
                        NovelBuddyProvider novelBuddyProvider = this.this$0;
                        it = jsonNode8.iterator();
                        while (it.hasNext()) {
                            JsonNode next = it.next();
                            jsonNode9 = next.get("name");
                            if (jsonNode9 != null) {
                                strAsText6 = jsonNode9.asText();
                            } else {
                                strAsText6 = null;
                            }
                            jsonNode10 = next.get("url");
                            if (jsonNode10 != null) {
                                strSubstring2 = jsonNode10.asText();
                            } else {
                                strSubstring2 = null;
                            }
                            jsonNode11 = next.get(str6);
                            if (jsonNode11 != null) {
                                strAsText7 = jsonNode11.asText();
                            } else {
                                strAsText7 = null;
                            }
                            if (strAsText6 == null && strSubstring2 != null) {
                                if (StringsKt.startsWith$default(strSubstring2, "/", false, 2, (Object) null)) {
                                    strSubstring2 = strSubstring2.substring(1);
                                    Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                                }
                                String str10 = strAsText7;
                                arrayList.add(MainAPIKt.newChapterData$default(novelBuddyProvider, strAsText6, strSubstring2 + ((str10 == null || str10.length() == 0) ? "" : "?id=" + strAsText + "&chapterId=" + strAsText7), false, null, 12, null));
                            }
                            it = it;
                            str6 = str6;
                            str2 = str2;
                            str3 = str3;
                        }
                    }
                    str4 = str3;
                    str5 = str2;
                } else {
                    str4 = str3;
                    str5 = str2;
                }
                if (arrayList.isEmpty() && (jsonNode4 = jsonNode12.get("chapters")) != null) {
                    NovelBuddyProvider novelBuddyProvider2 = this.this$0;
                    for (JsonNode jsonNode13 : jsonNode4) {
                        jsonNode5 = jsonNode13.get("name");
                        if (jsonNode5 != null) {
                            strAsText5 = jsonNode5.asText();
                        } else {
                            strAsText5 = null;
                        }
                        jsonNode6 = jsonNode13.get("url");
                        if (jsonNode6 != null) {
                            strSubstring = jsonNode6.asText();
                        } else {
                            strSubstring = null;
                        }
                        if (strAsText5 == null && strSubstring != null) {
                            if (StringsKt.startsWith$default(strSubstring, "/", false, 2, (Object) null)) {
                                strSubstring = strSubstring.substring(1);
                                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                            }
                            arrayList.add(MainAPIKt.newChapterData$default(novelBuddyProvider2, strAsText5, strSubstring, false, null, 12, null));
                        }
                    }
                }
                ArrayList arrayList2 = arrayList;
                CollectionsKt.reverse(arrayList2);
                this.L$0 = null;
                this.L$1 = null;
                this.L$2 = null;
                this.L$3 = null;
                this.L$4 = null;
                this.L$5 = null;
                this.L$6 = null;
                this.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(this.this$0, str8, this.$url, arrayList2, false, new AnonymousClass3(str7, str4, str5, list2, jsonNode12, null), this, 8, null);
                if (objNewStreamResponse$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return objNewStreamResponse$default;
            }
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            obj2 = Requests.get$default(MainActivity.INSTANCE.getApp(), this.$url, null, null, null, null, false, 0, null, 0L, null, false, null, this, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            Element elementSelectFirst = Jsoup.parse(((NiceResponse) obj2).getText()).selectFirst("#__NEXT_DATA__");
            String strData = elementSelectFirst != null ? elementSelectFirst.data() : null;
            if (strData == null) {
                throw new Error("No __NEXT_DATA__ found");
            }
            JsonNode jsonNode14 = this.this$0.getMapper().readTree(strData).get("props");
            jsonNode = (jsonNode14 == null || (jsonNode2 = jsonNode14.get("pageProps")) == null) ? null : jsonNode2.get("initialManga");
            if (jsonNode == null) {
                throw new Error("No initialManga found");
            }
            JsonNode jsonNode15 = jsonNode.get("id");
            strAsText = jsonNode15 != null ? jsonNode15.asText() : null;
            if (strAsText == null) {
                throw new Error("No book ID found");
            }
            JsonNode jsonNode16 = jsonNode.get("name");
            String strAsText8 = jsonNode16 != null ? jsonNode16.asText() : null;
            if (strAsText8 == null) {
                strAsText8 = "Untitled";
            }
            str = strAsText8;
            JsonNode jsonNode17 = jsonNode.get("cover");
            strAsText2 = jsonNode17 != null ? jsonNode17.asText() : null;
            JsonNode jsonNode18 = jsonNode.get("authors");
            if (jsonNode18 != null) {
                ArrayList arrayList3 = new ArrayList();
                Iterator<JsonNode> it2 = jsonNode18.iterator();
                while (it2.hasNext()) {
                    JsonNode jsonNode19 = it2.next().get("name");
                    String strAsText9 = jsonNode19 != null ? jsonNode19.asText() : null;
                    if (strAsText9 != null) {
                        arrayList3.add(strAsText9);
                    }
                }
                strJoinToString$default = CollectionsKt.joinToString$default(arrayList3, ", ", null, null, 0, null, null, 62, null);
            } else {
                strJoinToString$default = null;
            }
            JsonNode jsonNode20 = jsonNode.get("summary");
            strAsText3 = jsonNode20 != null ? jsonNode20.asText() : null;
            JsonNode jsonNode21 = jsonNode.get("genres");
            if (jsonNode21 != null) {
                ArrayList arrayList4 = new ArrayList();
                Iterator<JsonNode> it3 = jsonNode21.iterator();
                while (it3.hasNext()) {
                    JsonNode jsonNode22 = it3.next().get("name");
                    String strAsText10 = jsonNode22 != null ? jsonNode22.asText() : null;
                    if (strAsText10 != null) {
                        arrayList4.add(strAsText10);
                    }
                }
                list = arrayList4;
            } else {
                list = null;
            }
            JsonNode jsonNode23 = jsonNode.get("content_version");
            if (jsonNode23 == null || (strAsText4 = jsonNode23.asText()) == null) {
                JsonNode jsonNode24 = jsonNode.get("cv");
                strAsText4 = jsonNode24 != null ? jsonNode24.asText() : null;
            }
            String str11 = strAsText4;
            String str12 = this.this$0.apiUrl + "/titles/" + strAsText + "/chapters" + ((str11 == null || str11.length() == 0) ? "" : "?cv=" + strAsText4);
            this.L$0 = jsonNode;
            this.L$1 = strAsText;
            this.L$2 = str;
            this.L$3 = strAsText2;
            this.L$4 = strJoinToString$default;
            this.L$5 = strAsText3;
            this.L$6 = list;
            this.label = 2;
            obj3 = Requests.get$default(MainActivity.INSTANCE.getApp(), str12, null, null, null, null, false, 0, null, 0L, null, false, null, this, 4094, null);
            if (obj3 == coroutine_suspended) {
                return coroutine_suspended;
            }
            String str13 = strAsText2;
            String str14 = str;
            JsonNode jsonNode110 = jsonNode;
            List list3 = list;
            String str15 = strJoinToString$default;
            str2 = strAsText3;
            str3 = str15;
            JsonNode tree2 = this.this$0.getMapper().readTree(((NiceResponse) obj3).getText());
            arrayList = new ArrayList();
            jsonNode3 = tree2.get("success");
            if (jsonNode3 != null) {
                if (jsonNode3.asBoolean()) {
                    NovelBuddyProvider novelBuddyProvider3 = this.this$0;
                    it = jsonNode8.iterator();
                    while (it.hasNext()) {
                        JsonNode next2 = it.next();
                        jsonNode9 = next2.get("name");
                        if (jsonNode9 != null) {
                            strAsText6 = jsonNode9.asText();
                        } else {
                            strAsText6 = null;
                        }
                        jsonNode10 = next2.get("url");
                        if (jsonNode10 != null) {
                            strSubstring2 = jsonNode10.asText();
                        } else {
                            strSubstring2 = null;
                        }
                        jsonNode11 = next2.get(str6);
                        if (jsonNode11 != null) {
                            strAsText7 = jsonNode11.asText();
                        } else {
                            strAsText7 = null;
                        }
                        if (strAsText6 == null) {
                        }
                        it = it;
                        str6 = str6;
                        str2 = str2;
                        str3 = str3;
                    }
                }
                str4 = str3;
                str5 = str2;
            } else {
                str4 = str3;
                str5 = str2;
            }
            if (arrayList.isEmpty()) {
                NovelBuddyProvider novelBuddyProvider4 = this.this$0;
                while (r1.hasNext()) {
                    jsonNode5 = jsonNode13.get("name");
                    if (jsonNode5 != null) {
                        strAsText5 = jsonNode5.asText();
                    } else {
                        strAsText5 = null;
                    }
                    jsonNode6 = jsonNode13.get("url");
                    if (jsonNode6 != null) {
                        strSubstring = jsonNode6.asText();
                    } else {
                        strSubstring = null;
                    }
                    if (strAsText5 == null) {
                    }
                }
            }
            ArrayList arrayList5 = arrayList;
            CollectionsKt.reverse(arrayList5);
            this.L$0 = null;
            this.L$1 = null;
            this.L$2 = null;
            this.L$3 = null;
            this.L$4 = null;
            this.L$5 = null;
            this.L$6 = null;
            this.label = 3;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(this.this$0, str14, this.$url, arrayList5, false, new AnonymousClass3(str13, str4, str5, list3, jsonNode110, null), this, 8, null);
            if (objNewStreamResponse$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            return objNewStreamResponse$default;
        }

        /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.NovelBuddyProvider$load$2$3, reason: invalid class name */
        /* JADX INFO: compiled from: NovelBuddyProvider.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
        @DebugMetadata(c = "com.lagradost.quicknovel.providers.NovelBuddyProvider$load$2$3", f = "NovelBuddyProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class AnonymousClass3 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $authorName;
            final /* synthetic */ List<String> $genres;
            final /* synthetic */ JsonNode $initialManga;
            final /* synthetic */ String $poster;
            final /* synthetic */ String $synopsisText;
            private /* synthetic */ Object L$0;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(String str, String str2, String str3, List<String> list, JsonNode jsonNode, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.$poster = str;
                this.$authorName = str2;
                this.$synopsisText = str3;
                this.$genres = list;
                this.$initialManga = jsonNode;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$poster, this.$authorName, this.$synopsisText, this.$genres, this.$initialManga, continuation);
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
                streamResponse.setPosterUrl(this.$poster);
                streamResponse.setAuthor(this.$authorName);
                streamResponse.setSynopsis(this.$synopsisText);
                streamResponse.setTags(this.$genres);
                StreamResponse streamResponse2 = streamResponse;
                JsonNode jsonNode = this.$initialManga.get(NotificationCompat.CATEGORY_STATUS);
                MainAPIKt.setStatus(streamResponse2, jsonNode != null ? jsonNode.asText() : null);
                return Unit.INSTANCE;
            }
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) {
        return CoroutineScopeKt.coroutineScope(new AnonymousClass2(str, this, null), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:109:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x014a  */
    /* JADX WARN: Code duplicated, block: B:61:0x0150  */
    /* JADX WARN: Code duplicated, block: B:64:0x015a A[PHI: r1 r5 r6 r15 r22
      0x015a: PHI (r1v2 java.lang.String) = (r1v0 java.lang.String), (r1v6 java.lang.String) binds: [B:63:0x0155, B:59:0x014d] A[DONT_GENERATE, DONT_INLINE]
      0x015a: PHI (r5v4 java.lang.Object) = (r5v2 java.lang.Object), (r5v8 java.lang.Object) binds: [B:63:0x0155, B:59:0x014d] A[DONT_GENERATE, DONT_INLINE]
      0x015a: PHI (r6v5 com.lagradost.quicknovel.providers.NovelBuddyProvider) = 
      (r6v3 com.lagradost.quicknovel.providers.NovelBuddyProvider)
      (r6v9 com.lagradost.quicknovel.providers.NovelBuddyProvider)
     binds: [B:63:0x0155, B:59:0x014d] A[DONT_GENERATE, DONT_INLINE]
      0x015a: PHI (r15v3 java.lang.String) = (r15v2 java.lang.String), (r15v10 java.lang.String) binds: [B:63:0x0155, B:59:0x014d] A[DONT_GENERATE, DONT_INLINE]
      0x015a: PHI (r22v3 java.lang.String) = (r22v2 java.lang.String), (r22v6 java.lang.String) binds: [B:63:0x0155, B:59:0x014d] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:70:0x0172  */
    /* JADX WARN: Code duplicated, block: B:72:0x01aa A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:96:0x0207  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String str2;
        String str3;
        NovelBuddyProvider novelBuddyProvider;
        String str4;
        NovelBuddyProvider novelBuddyProvider2;
        String str5;
        List<String> groupValues;
        List<String> groupValues2;
        String str6;
        String str7;
        Object obj;
        JsonNode jsonNode;
        String strAsText;
        JsonNode jsonNode2;
        String str8;
        JsonNode jsonNode3;
        String str9 = str;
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
        String str10 = "content";
        String str11 = "";
        if (i == 0) {
            ResultKt.throwOnFailure(obj2);
            String str12 = str9;
            MatchResult matchResultFind$default = Regex.find$default(new Regex("[?&]id=([^&]+)"), str12, 0, 2, null);
            String str13 = (matchResultFind$default == null || (groupValues2 = matchResultFind$default.getGroupValues()) == null) ? null : groupValues2.get(1);
            MatchResult matchResultFind$default2 = Regex.find$default(new Regex("[?&]chapterId=([^&]+)"), str12, 0, 2, null);
            String str14 = (matchResultFind$default2 == null || (groupValues = matchResultFind$default2.getGroupValues()) == null) ? null : groupValues.get(1);
            String str15 = str13;
            if (str15 == null || str15.length() == 0 || (str4 = str14) == null || str4.length() == 0) {
                str2 = "";
                str3 = str9;
                str11 = str2;
                novelBuddyProvider = this;
            } else {
                try {
                    String str16 = this.apiUrl + "/titles/" + str13 + "/chapters/" + str14;
                    Requests app = MainActivity.INSTANCE.getApp();
                    anonymousClass1.L$0 = this;
                    anonymousClass1.L$1 = str9;
                    anonymousClass1.L$2 = "";
                    anonymousClass1.label = 1;
                    str2 = "";
                    str5 = "content";
                    try {
                        obj2 = Requests.get$default(app, str16, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                        coroutine_suspended = coroutine_suspended;
                        if (obj2 == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        novelBuddyProvider2 = this;
                        str11 = str2;
                        jsonNode = novelBuddyProvider2.getMapper().readTree(((NiceResponse) obj2).getText()).get("data");
                        if (jsonNode == null) {
                            str10 = str5;
                            if (strAsText == null) {
                                str11 = str2;
                            } else {
                                str11 = strAsText;
                            }
                        } else {
                            str10 = str5;
                            if (strAsText == null) {
                                str11 = str2;
                            } else {
                                str11 = strAsText;
                            }
                        }
                        str3 = str9;
                        novelBuddyProvider = novelBuddyProvider2;
                    } catch (Throwable unused) {
                        str10 = str5;
                        coroutine_suspended = coroutine_suspended;
                        novelBuddyProvider2 = this;
                    }
                } catch (Throwable unused2) {
                    str2 = "";
                    novelBuddyProvider2 = this;
                }
            }
            if (str11.length() == 0) {
                Requests app2 = MainActivity.INSTANCE.getApp();
                anonymousClass1.L$0 = novelBuddyProvider;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.label = 2;
                str6 = null;
                str7 = str10;
                obj = coroutine_suspended;
                obj2 = Requests.get$default(app2, str3, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                if (obj2 == obj) {
                    return obj;
                }
            }
            str8 = str11;
            if (str8.length() > 0) {
                return str11;
            }
            String str17 = str2;
            return novelBuddyProvider.getFwnRegex().replace(new Regex("free.*?novel\\.com", RegexOption.IGNORE_CASE).replace(new Regex("Find authorized novels in Webnovel.*?faster updates, better experience.*?Please click www\\.webnovel\\.com for visiting\\.", RegexOption.IGNORE_CASE).replace(str8, str17), str17), str17);
        }
        if (i == 1) {
            String str18 = (String) anonymousClass1.L$2;
            String str19 = (String) anonymousClass1.L$1;
            novelBuddyProvider2 = (NovelBuddyProvider) anonymousClass1.L$0;
            try {
                ResultKt.throwOnFailure(obj2);
                str2 = "";
                str5 = "content";
                str11 = str18;
                str9 = str19;
                try {
                    jsonNode = novelBuddyProvider2.getMapper().readTree(((NiceResponse) obj2).getText()).get("data");
                    if (jsonNode == null && (jsonNode2 = jsonNode.get("chapter")) != null) {
                        str10 = str5;
                        try {
                            JsonNode jsonNode4 = jsonNode2.get(str10);
                            strAsText = jsonNode4 != null ? jsonNode4.asText() : null;
                            if (strAsText == null) {
                                str11 = str2;
                            } else {
                                str11 = strAsText;
                            }
                        } catch (Throwable unused3) {
                        }
                        str3 = str9;
                        novelBuddyProvider = novelBuddyProvider2;
                        if (str11.length() == 0) {
                            Requests app3 = MainActivity.INSTANCE.getApp();
                            anonymousClass1.L$0 = novelBuddyProvider;
                            anonymousClass1.L$1 = null;
                            anonymousClass1.L$2 = null;
                            anonymousClass1.label = 2;
                            str6 = null;
                            str7 = str10;
                            obj = coroutine_suspended;
                            obj2 = Requests.get$default(app3, str3, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                            if (obj2 == obj) {
                                return obj;
                            }
                        }
                        str8 = str11;
                        if (str8.length() > 0) {
                            return str11;
                        }
                        String str110 = str2;
                        return novelBuddyProvider.getFwnRegex().replace(new Regex("free.*?novel\\.com", RegexOption.IGNORE_CASE).replace(new Regex("Find authorized novels in Webnovel.*?faster updates, better experience.*?Please click www\\.webnovel\\.com for visiting\\.", RegexOption.IGNORE_CASE).replace(str8, str110), str110), str110);
                    }
                    str10 = str5;
                    if (strAsText == null) {
                        str11 = str2;
                    } else {
                        str11 = strAsText;
                    }
                } catch (Throwable unused4) {
                    str10 = str5;
                }
            } catch (Throwable unused5) {
                str2 = "";
                str11 = str18;
                str9 = str19;
            }
            str3 = str9;
            novelBuddyProvider = novelBuddyProvider2;
            if (str11.length() == 0) {
                Requests app4 = MainActivity.INSTANCE.getApp();
                anonymousClass1.L$0 = novelBuddyProvider;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.label = 2;
                str6 = null;
                str7 = str10;
                obj = coroutine_suspended;
                obj2 = Requests.get$default(app4, str3, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                if (obj2 == obj) {
                    return obj;
                }
            }
            str8 = str11;
            if (str8.length() > 0) {
                return str11;
            }
            String str111 = str2;
            return novelBuddyProvider.getFwnRegex().replace(new Regex("free.*?novel\\.com", RegexOption.IGNORE_CASE).replace(new Regex("Find authorized novels in Webnovel.*?faster updates, better experience.*?Please click www\\.webnovel\\.com for visiting\\.", RegexOption.IGNORE_CASE).replace(str8, str111), str111), str111);
        }
        if (i != 2) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        novelBuddyProvider = (NovelBuddyProvider) anonymousClass1.L$0;
        ResultKt.throwOnFailure(obj2);
        str6 = null;
        str2 = "";
        str7 = "content";
        Element elementSelectFirst = Jsoup.parse(((NiceResponse) obj2).getText()).selectFirst("#__NEXT_DATA__");
        String strData = elementSelectFirst != null ? elementSelectFirst.data() : str6;
        if (strData == null) {
            return str6;
        }
        JsonNode jsonNode5 = novelBuddyProvider.getMapper().readTree(strData).get("props");
        JsonNode jsonNode6 = (jsonNode5 == null || (jsonNode3 = jsonNode5.get("pageProps")) == null) ? str6 : jsonNode3.get("initialChapter");
        if (jsonNode6 == null) {
            return str6;
        }
        JsonNode jsonNode7 = jsonNode6.get(str7);
        String strAsText2 = jsonNode7 != null ? jsonNode7.asText() : str6;
        if (strAsText2 == null) {
            return str6;
        }
        str11 = strAsText2;
        str8 = str11;
        if (str8.length() > 0) {
            return str11;
        }
        String str112 = str2;
        return novelBuddyProvider.getFwnRegex().replace(new Regex("free.*?novel\\.com", RegexOption.IGNORE_CASE).replace(new Regex("Find authorized novels in Webnovel.*?faster updates, better experience.*?Please click www\\.webnovel\\.com for visiting\\.", RegexOption.IGNORE_CASE).replace(str8, str112), str112), str112);
    }

    private final String fixUrl(String url) {
        if (url.length() == 0) {
            return "";
        }
        if (StringsKt.startsWith$default(url, "//", false, 2, (Object) null)) {
            return "https:" + url;
        }
        if (!StringsKt.startsWith$default(url, "/", false, 2, (Object) null)) {
            return url;
        }
        return getMainUrl() + url;
    }
}
