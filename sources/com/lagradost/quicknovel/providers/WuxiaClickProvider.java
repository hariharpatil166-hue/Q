package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.core.util.Separators;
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
import com.lagradost.quicknovel.UserReview;
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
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
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: WuxiaClickProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u000e\u0018\u00002\u00020\u0001:\tBCDEFGHIJB\u0005¢\u0006\u0002\u0010\u0002J\u001c\u0010.\u001a\b\u0012\u0004\u0012\u00020/0\u00162\u0006\u00100\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u00101J\u0018\u00102\u001a\u0004\u0018\u0001032\u0006\u00100\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u00101J\u0018\u00104\u001a\u0004\u0018\u00010\u00052\u0006\u00100\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u00101J4\u00105\u001a\u0002062\u0006\u00107\u001a\u00020\r2\b\u00108\u001a\u0004\u0018\u00010\u00052\b\u00109\u001a\u0004\u0018\u00010\u00052\b\u0010:\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u0010;J,\u0010<\u001a\b\u0012\u0004\u0012\u00020=0\u00162\u0006\u00100\u001a\u00020\u00052\u0006\u00107\u001a\u00020\r2\u0006\u0010>\u001a\u00020\u0007H\u0096@¢\u0006\u0002\u0010?J\u001c\u0010@\u001a\b\u0012\u0004\u0012\u00020/0\u00162\u0006\u0010A\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u00101R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0014\u0010\n\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0018\u0010\f\u001a\u0004\u0018\u00010\rX\u0096\u0004¢\u0006\n\n\u0002\u0010\u0010\u001a\u0004\b\u000e\u0010\u000fR\u0014\u0010\u0011\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\tR\u0014\u0010\u0013\u001a\u00020\rX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000fR&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0014\u0010\u001a\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR#\u0010\u001d\u001a\n \u001f*\u0004\u0018\u00010\u001e0\u001e8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\"\u0010#\u001a\u0004\b \u0010!R\u0014\u0010$\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\u001cR\u001a\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050'X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010(\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b)\u0010\u0019R\u0014\u0010*\u001a\u00020\u0005X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b+\u0010\u001cR&\u0010,\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b-\u0010\u0019¨\u0006K"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "apiHeaders", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "hasReviews", "getHasReviews", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "iconFullScreen", "getIconFullScreen", "iconId", "getIconId", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "novelIdRequired", "Ljava/util/concurrent/ConcurrentHashMap;", "orderBys", "getOrderBys", "secondUrl", "getSecondUrl", "tags", "getTags", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadReviews", "Lcom/lagradost/quicknovel/UserReview;", "showSpoilers", "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "query", "Related", "RelatedResponse", "WuxiaClickChapterItem", "WuxiaClickSearchItem", "WuxiaClickSearchResponse", "WuxiaWorldOwner", "WuxiaWorldReviewItem", "WuxiaWorldReviewResponse", "WuxiaWorldUserDetail", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class WuxiaClickProvider extends MainAPI {
    private final Integer iconBackgroundId;
    private final boolean iconFullScreen;
    private final String name = "WuxiaClick";
    private final String mainUrl = "https://wuxia.click";
    private final String secondUrl = "https://wuxiaworld.eu";
    private final int iconId = R.drawable.wuxiaclickicon;
    private final boolean hasMainPage = true;
    private final boolean hasReviews = true;
    private final ConcurrentHashMap<String, String> novelIdRequired = new ConcurrentHashMap<>();
    private final Map<String, String> apiHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"), TuplesKt.to("Accept", "application/json"), TuplesKt.to("Accept-Language", "en-US,en;q=0.9"));

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.WuxiaClickProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Mature", "mature"), TuplesKt.to("Psychological", "psychological"), TuplesKt.to("Tragedy", "tragedy"), TuplesKt.to("Mystery", "mystery"), TuplesKt.to("Seinen", "seinen"), TuplesKt.to("Harem", "harem"), TuplesKt.to("Mecha", "mecha"), TuplesKt.to("Xuanhuan", "xuanhuan"), TuplesKt.to("Josei", "josei"), TuplesKt.to("Horror", "horror"), TuplesKt.to("Adult", "adult"), TuplesKt.to("Sci-fi", "sci-fi"), TuplesKt.to("Action", "action"), TuplesKt.to("Smut", "smut"), TuplesKt.to("Drama", "drama"), TuplesKt.to("Yaoi", "yaoi"), TuplesKt.to("School life", "school life"), TuplesKt.to("Comedy", "comedy"), TuplesKt.to("Gender bender", "gender bender"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Shounen", "shounen"), TuplesKt.to("Romance", "romance"), TuplesKt.to("Fantasy", "fantasy"), TuplesKt.to("Xianxia", "xianxia"), TuplesKt.to("Martial arts", "martial arts"), TuplesKt.to("Shounen ai", "shounen ai"), TuplesKt.to("Supernatural", "supernatural"), TuplesKt.to("Slice of life", "slice of life"), TuplesKt.to("Ecchi", "ecchi"), TuplesKt.to("Sports", "sports"), TuplesKt.to("Shoujo", "shoujo"), TuplesKt.to("Historical", "historical"), TuplesKt.to("Wuxia", "wuxia"), TuplesKt.to("Yuri", "yuri"), TuplesKt.to("Shoujo ai", "shoujo ai"), TuplesKt.to("Mtl", "mtl")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Translated chapters", "-num_of_chaps"), TuplesKt.to("Rating", "-rating"), TuplesKt.to("Name", "-name"), TuplesKt.to("Old", "-created_at"), TuplesKt.to("New", "created_at")});
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("shotacon", "shotacon"), TuplesKt.to("handsome male lead", "handsome male lead"), TuplesKt.to("male protagonist", "male protagonist"), TuplesKt.to("beautiful female lead", "beautiful female lead"), TuplesKt.to("weak to strong", "weak to strong"), TuplesKt.to("transmigration", "transmigration"), TuplesKt.to("calm protagonist", "calm protagonist"), TuplesKt.to("clever protagonist", "clever protagonist"), TuplesKt.to("female protagonist", "female protagonist"), TuplesKt.to("love interest falls in love first", "love interest falls in love first"), TuplesKt.to("hard-working protagonist", "hard-working protagonist"), TuplesKt.to("cultivation", "cultivation"), TuplesKt.to("strong love interests", "strong love interests"), TuplesKt.to("modern day", "modern day"), TuplesKt.to("nobles", "nobles"), TuplesKt.to("schemes and conspiracies", "schemes and conspiracies"), TuplesKt.to("wealthy characters", "wealthy characters"), TuplesKt.to("cunning protagonist", "cunning protagonist"), TuplesKt.to("misunderstandings", "misunderstandings"), TuplesKt.to("royalty", "royalty"), TuplesKt.to("devoted love interests", "devoted love interests"), TuplesKt.to("multiple realms", "multiple realms"), TuplesKt.to("character growth", "character growth"), TuplesKt.to("arrogant characters", "arrogant characters"), TuplesKt.to("determined protagonist", "determined protagonist"), TuplesKt.to("reincarnation", "reincarnation"), TuplesKt.to("past plays a big role", "past plays a big role"), TuplesKt.to("romantic subplot", "romantic subplot"), TuplesKt.to("magic", "magic"), TuplesKt.to("time skip", "time skip"), TuplesKt.to("dragons", "dragons"), TuplesKt.to("adapted to manhua", "adapted to manhua"), TuplesKt.to("demons", "demons"), TuplesKt.to("aristocracy", "aristocracy"), TuplesKt.to("alchemy", "alchemy"), TuplesKt.to("hiding true identity", "hiding true identity"), TuplesKt.to("special abilities", "special abilities"), TuplesKt.to("multiple pov", "multiple pov"), TuplesKt.to("slow romance", "slow romance"), TuplesKt.to("wars", "wars"), TuplesKt.to("gods", "gods"), TuplesKt.to("ruthless protagonist", "ruthless protagonist"), TuplesKt.to("lucky protagonist", "lucky protagonist"), TuplesKt.to("monsters", "monsters"), TuplesKt.to("hiding true abilities", "hiding true abilities"), TuplesKt.to("overpowered protagonist", "overpowered protagonist"), TuplesKt.to("polygamy", "polygamy"), TuplesKt.to("game elements", "game elements"), TuplesKt.to("possessive characters", "possessive characters"), TuplesKt.to("older love interests", "older love interests"), TuplesKt.to("sword and magic", "sword and magic"), TuplesKt.to("doting love interests", "doting love interests"), TuplesKt.to("beast companions", "beast companions"), TuplesKt.to("caring protagonist", "caring protagonist"), TuplesKt.to("death of loved ones", "death of loved ones"), TuplesKt.to("loyal subordinates", "loyal subordinates"), TuplesKt.to("artifacts", "artifacts"), TuplesKt.to("shameless protagonist", "shameless protagonist"), TuplesKt.to("sword wielder", "sword wielder"), TuplesKt.to("revenge", "revenge"), TuplesKt.to("second chance", "second chance"), TuplesKt.to("fantasy world", "fantasy world"), TuplesKt.to("tragic past", "tragic past"), TuplesKt.to("cold love interests", "cold love interests"), TuplesKt.to("immortals", "immortals"), TuplesKt.to("marriage", "marriage"), TuplesKt.to("body tempering", "body tempering"), TuplesKt.to("strength-based social hierarchy", "strength-based social hierarchy"), TuplesKt.to("european ambience", "european ambience"), TuplesKt.to("adapted to manhwa", "adapted to manhwa"), TuplesKt.to("betrayal", "betrayal"), TuplesKt.to("pregnancy", "pregnancy"), TuplesKt.to("genius protagonist", "genius protagonist"), TuplesKt.to("underestimated protagonist", "underestimated protagonist"), TuplesKt.to("first-time interc**rse", "first-time interc**rse"), TuplesKt.to("hidden abilities", "hidden abilities"), TuplesKt.to("kingdoms", "kingdoms"), TuplesKt.to("confident protagonist", "confident protagonist"), TuplesKt.to("protagonist strong from the start", "protagonist strong from the start"), TuplesKt.to("bloodlines", "bloodlines"), TuplesKt.to("power couple", "power couple"), TuplesKt.to("friendship", "friendship"), TuplesKt.to("manipulative characters", "manipulative characters"), TuplesKt.to("strong to stronger", "strong to stronger"), TuplesKt.to("depictions of cruelty", "depictions of cruelty"), TuplesKt.to("charismatic protagonist", "charismatic protagonist"), TuplesKt.to("fast cultivation", "fast cultivation"), TuplesKt.to("unique cultivation technique", "unique cultivation technique"), TuplesKt.to("world travel", "world travel"), TuplesKt.to("academy", "academy"), TuplesKt.to("dense protagonist", "dense protagonist"), TuplesKt.to("elves", "elves"), TuplesKt.to("previous life talent", "previous life talent"), TuplesKt.to("poor to rich", "poor to rich"), TuplesKt.to("alternate world", "alternate world"), TuplesKt.to("cold protagonist", "cold protagonist"), TuplesKt.to("politics", "politics"), TuplesKt.to("pill concocting", "pill concocting"), TuplesKt.to("fast learner", "fast learner"), TuplesKt.to("obsessive love", "obsessive love"), TuplesKt.to("r*pe", "r*pe"), TuplesKt.to("long separations", "long separations"), TuplesKt.to("money grubber", "money grubber"), TuplesKt.to("transported to another world", "transported to another world"), TuplesKt.to("cheats", "cheats"), TuplesKt.to("cautious protagonist", "cautious protagonist"), TuplesKt.to("mature protagonist", "mature protagonist"), TuplesKt.to("familial love", "familial love"), TuplesKt.to("arranged marriage", "arranged marriage"), TuplesKt.to("magical space", "magical space"), TuplesKt.to("comedic undertone", "comedic undertone"), TuplesKt.to("mysterious past", "mysterious past"), TuplesKt.to("male yandere", "male yandere"), TuplesKt.to("mysterious family background", "mysterious family background"), TuplesKt.to("famous protagonist", "famous protagonist"), TuplesKt.to("magic formations", "magic formations"), TuplesKt.to("family conflict", "family conflict"), TuplesKt.to("system administrator", "system administrator"), TuplesKt.to("reincarnated in another world", "reincarnated in another world"), TuplesKt.to("late romance", "late romance"), TuplesKt.to("heavenly tribulation", "heavenly tribulation"), TuplesKt.to("proactive protagonist", "proactive protagonist"), TuplesKt.to("complex family relationships", "complex family relationships"), TuplesKt.to("pets", "pets"), TuplesKt.to("level system", "level system"), TuplesKt.to("enemies become allies", "enemies become allies"), TuplesKt.to("cute children", "cute children"), TuplesKt.to("death", "death"), TuplesKt.to("mythical beasts", "mythical beasts"), TuplesKt.to("enemies become lovers", "enemies become lovers"), TuplesKt.to("soul power", "soul power"), TuplesKt.to("ancient china", "ancient china"), TuplesKt.to("dao comprehension", "dao comprehension"), TuplesKt.to("charming protagonist", "charming protagonist"), TuplesKt.to("acting", "acting"), TuplesKt.to("time travel", "time travel"), TuplesKt.to("multiple reincarnated individuals", "multiple reincarnated individuals"), TuplesKt.to("past trauma", "past trauma"), TuplesKt.to("absent parents", "absent parents"), TuplesKt.to("master-disciple relationship", "master-disciple relationship"), TuplesKt.to("childcare", "childcare"), TuplesKt.to("r*pe victim becomes lover", "r*pe victim becomes lover"), TuplesKt.to("family", "family"), TuplesKt.to("secret organizations", "secret organizations"), TuplesKt.to("phoenixes", "phoenixes"), TuplesKt.to("appearance different from actual age", "appearance different from actual age"), TuplesKt.to("curses", "curses"), TuplesKt.to("age progression", "age progression"), TuplesKt.to("secret identity", "secret identity"), TuplesKt.to("sharp-tongued characters", "sharp-tongued characters"), TuplesKt.to("naive protagonist", "naive protagonist"), TuplesKt.to("knights", "knights"), TuplesKt.to("kingdom building", "kingdom building"), TuplesKt.to("spatial manipulation", "spatial manipulation"), TuplesKt.to("demon lord", "demon lord"), TuplesKt.to("tsundere", "tsundere"), TuplesKt.to("appearance changes", "appearance changes"), TuplesKt.to("cruel characters", "cruel characters"), TuplesKt.to("fantasy creatures", "fantasy creatures"), TuplesKt.to("assassins", "assassins"), TuplesKt.to("popular love interests", "popular love interests"), TuplesKt.to("spirit advisor", "spirit advisor"), TuplesKt.to("time manipulation", "time manipulation"), TuplesKt.to("dark", "dark"), TuplesKt.to("business management", "business management"), TuplesKt.to("heartwarming", "heartwarming"), TuplesKt.to("broken engagement", "broken engagement"), TuplesKt.to("destiny", "destiny"), TuplesKt.to("cooking", "cooking"), TuplesKt.to("religions", "religions"), TuplesKt.to("protagonist with multiple bodies", "protagonist with multiple bodies"), TuplesKt.to("cute protagonist", "cute protagonist"), TuplesKt.to("r-18", "r-18")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaClickProvider$getRelated$1, reason: invalid class name */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaClickProvider", f = "WuxiaClickProvider.kt", i = {0}, l = {375}, m = "getRelated", n = {"this"}, s = {"L$0"})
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
            return WuxiaClickProvider.this.getRelated(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaClickProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaClickProvider", f = "WuxiaClickProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 1, 1}, l = {321, 345, 359}, m = "load", n = {"this", "url", "this", "url", "document", "infoDiv", "title", "synopsis", "author", "chaptersList"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7"})
    static final class C02411 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;
        /* synthetic */ Object result;

        C02411(Continuation<? super C02411> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaClickProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaClickProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaClickProvider", f = "WuxiaClickProvider.kt", i = {0, 0}, l = {HttpStatusCodesKt.HTTP_LOCKED, 436}, m = "loadHtml", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C02421 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02421(Continuation<? super C02421> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaClickProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaClickProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaClickProvider", f = "WuxiaClickProvider.kt", i = {0, 0}, l = {285}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C02441 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02441(Continuation<? super C02441> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaClickProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaClickProvider$loadReviews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaClickProvider", f = "WuxiaClickProvider.kt", i = {0, 0}, l = {398}, m = "loadReviews", n = {"this", "showSpoilers"}, s = {"L$0", "Z$0"})
    static final class C02451 extends ContinuationImpl {
        Object L$0;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C02451(Continuation<? super C02451> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaClickProvider.this.loadReviews(null, 0, false, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaClickProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaClickProvider", f = "WuxiaClickProvider.kt", i = {0}, l = {HttpStatusCodesKt.HTTP_SEE_OTHER}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C02461 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02461(Continuation<? super C02461> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WuxiaClickProvider.this.search(null, this);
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

    public final String getSecondUrl() {
        return this.secondUrl;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasReviews() {
        return this.hasReviews;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconBackgroundId() {
        return this.iconBackgroundId;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getIconFullScreen() {
        return this.iconFullScreen;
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

    /* JADX WARN: Code duplicated, block: B:54:0x0140  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C02441 c02441;
        String str4;
        String str5;
        WuxiaClickProvider wuxiaClickProvider;
        SearchResponse searchResponseNewSearchResponse$default;
        String str6 = str;
        String str7 = str3;
        if (continuation instanceof C02441) {
            c02441 = (C02441) continuation;
            if ((c02441.label & Integer.MIN_VALUE) != 0) {
                c02441.label -= Integer.MIN_VALUE;
            } else {
                c02441 = new C02441(continuation);
            }
        } else {
            c02441 = new C02441(continuation);
        }
        Object obj = c02441.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02441.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String str8 = str7;
            if (str8 == null || StringsKt.isBlank(str8) || Intrinsics.areEqual(str7, "All")) {
                str7 = null;
            }
            String str9 = str6;
            if (str9 == null || StringsKt.isBlank(str9) || Intrinsics.areEqual(str6, "All")) {
                str6 = null;
            }
            String str10 = str2;
            String str11 = (str10 == null || StringsKt.isBlank(str10)) ? "-num_of_chaps" : str2;
            String mainUrl = getMainUrl();
            if (str6 == null && str7 != null) {
                str4 = "tag/" + str7;
            } else if (str6 != null && str7 == null) {
                str4 = "category/" + str6;
            } else {
                str4 = "search";
            }
            str5 = mainUrl + "/" + str4 + "?page=" + i + "&order_by=" + str11;
            Requests app = MainActivity.INSTANCE.getApp();
            c02441.L$0 = this;
            c02441.L$1 = str5;
            c02441.label = 1;
            obj = Requests.get$default(app, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c02441, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            wuxiaClickProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str5 = (String) c02441.L$1;
            wuxiaClickProvider = (WuxiaClickProvider) c02441.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = ((NiceResponse) obj).getDocument().select("div.mantine-Grid-root > div.mantine-Grid-col > div > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            String strAttr = element.attr("href");
            if (strAttr == null) {
                searchResponseNewSearchResponse$default = null;
            } else {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst = element.selectFirst("div.mantine-w2rcte > div");
                String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
                if (strText == null) {
                    searchResponseNewSearchResponse$default = null;
                } else {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(wuxiaClickProvider, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WuxiaClickProvider$loadMainPage$returnValue$1$1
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
                            Element elementSelectFirst2 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null);
                        }
                    }, 4, null);
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return new HeadMainPageResponse(str5, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C02461 c02461;
        WuxiaClickProvider wuxiaClickProvider;
        if (continuation instanceof C02461) {
            c02461 = (C02461) continuation;
            if ((c02461.label & Integer.MIN_VALUE) != 0) {
                c02461.label -= Integer.MIN_VALUE;
            } else {
                c02461 = new C02461(continuation);
            }
        } else {
            c02461 = new C02461(continuation);
        }
        Object obj = c02461.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02461.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String strEncode = Uri.encode(StringsKt.trim((CharSequence) str).toString());
                Intrinsics.checkNotNullExpressionValue(strEncode, "encode(...)");
                String str2 = getMainUrl() + "/api/search?search=" + StringsKt.replace$default(strEncode, "+", "%20", false, 4, (Object) null);
                Requests app = MainActivity.INSTANCE.getApp();
                Map<String, String> map = this.apiHeaders;
                c02461.L$0 = this;
                c02461.label = 1;
                Object obj2 = Requests.get$default(app, str2, map, null, null, null, false, 0, null, 0L, null, false, null, c02461, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = obj2;
                wuxiaClickProvider = this;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                wuxiaClickProvider = (WuxiaClickProvider) c02461.L$0;
                ResultKt.throwOnFailure(obj);
            }
            ObjectMapper mapper = wuxiaClickProvider.getMapper();
            Intrinsics.checkNotNullExpressionValue(mapper, "<get-mapper>(...)");
            List<WuxiaClickSearchItem> results = ((WuxiaClickSearchResponse) mapper.readValue(((NiceResponse) obj).getText(), new TypeReference<WuxiaClickSearchResponse>() { // from class: com.lagradost.quicknovel.providers.WuxiaClickProvider$search$$inlined$readValue$1
            })).getResults();
            if (results == null) {
                results = CollectionsKt.emptyList();
            }
            List<WuxiaClickSearchItem> list = results;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            for (WuxiaClickSearchItem wuxiaClickSearchItem : list) {
                String name = wuxiaClickSearchItem.getName();
                final String str3 = "";
                String str4 = name == null ? "" : name;
                String slug = wuxiaClickSearchItem.getSlug();
                if (slug == null) {
                    slug = "";
                }
                String str5 = wuxiaClickProvider.getMainUrl() + "/novel/" + slug;
                String image = wuxiaClickSearchItem.getImage();
                if (image != null) {
                    str3 = image;
                }
                arrayList.add(MainAPIKt.newSearchResponse$default(wuxiaClickProvider, str4, str5, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WuxiaClickProvider$search$2$1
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
                        newSearchResponse.setPosterUrl(str3);
                    }
                }, 4, null));
            }
            return arrayList;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:103:0x02ab  */
    /* JADX WARN: Code duplicated, block: B:107:0x02b4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:108:0x02b6  */
    /* JADX WARN: Code duplicated, block: B:114:0x02fa A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:115:0x02fb A[PHI: r1
      0x02fb: PHI (r1v22 java.lang.Object) = (r1v13 java.lang.Object), (r1v1 java.lang.Object) binds: [B:113:0x02f8, B:13:0x0033] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:126:0x0240 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:127:0x023f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x010a A[PHI: r6
      0x010a: PHI (r6v35 java.lang.String) = (r6v13 java.lang.String), (r6v15 java.lang.String), (r6v36 java.lang.String) binds: [B:55:0x011a, B:61:0x012c, B:48:0x0107] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:85:0x01f4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:86:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:90:0x022b A[Catch: Exception -> 0x029a, TryCatch #1 {Exception -> 0x029a, blocks: (B:87:0x0205, B:88:0x0225, B:90:0x022b, B:93:0x0239, B:96:0x0240), top: B:119:0x0205 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x0237  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C02411 c02411;
        String str2;
        Object obj;
        Object obj2;
        WuxiaClickProvider wuxiaClickProvider;
        Document document;
        Element elementSelectFirst;
        String strText;
        Element elementSelectFirst2;
        String strText2;
        String str3;
        Element elementSelectFirst3;
        Element elementSelectFirst4;
        int i;
        String str4;
        Element elementSelectFirst5;
        String strText3;
        String strSubstringAfterLast$default;
        ArrayList arrayList;
        Document document2;
        WuxiaClickProvider wuxiaClickProvider2;
        ArrayList arrayList2;
        String str5;
        String str6;
        String str7;
        Element element;
        Object obj3;
        String str8;
        WuxiaClickProvider wuxiaClickProvider3;
        ArrayList arrayList3;
        String str9;
        String str10;
        String str11;
        Element element2;
        Document document3;
        Object obj4;
        Object obj5;
        String strText4;
        String strText5;
        Element elementSelectFirst6;
        String str12;
        Element elementSelectFirst7;
        String title;
        String novSlugChapSlug;
        if (continuation instanceof C02411) {
            c02411 = (C02411) continuation;
            if ((c02411.label & Integer.MIN_VALUE) != 0) {
                c02411.label -= Integer.MIN_VALUE;
            } else {
                c02411 = new C02411(continuation);
            }
        } else {
            c02411 = new C02411(continuation);
        }
        Object objNewStreamResponse$default = c02411.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02411.label;
        try {
            try {
                if (i2 != 0) {
                    if (i2 == 1) {
                        String str13 = (String) c02411.L$1;
                        WuxiaClickProvider wuxiaClickProvider4 = (WuxiaClickProvider) c02411.L$0;
                        ResultKt.throwOnFailure(objNewStreamResponse$default);
                        obj = objNewStreamResponse$default;
                        str2 = str13;
                        obj2 = coroutine_suspended;
                        wuxiaClickProvider = wuxiaClickProvider4;
                    } else if (i2 == 2) {
                        arrayList3 = (ArrayList) c02411.L$7;
                        str9 = (String) c02411.L$6;
                        str11 = (String) c02411.L$5;
                        str10 = (String) c02411.L$4;
                        element2 = (Element) c02411.L$3;
                        document3 = (Document) c02411.L$2;
                        str8 = (String) c02411.L$1;
                        wuxiaClickProvider3 = (WuxiaClickProvider) c02411.L$0;
                        try {
                            ResultKt.throwOnFailure(objNewStreamResponse$default);
                            obj3 = coroutine_suspended;
                            try {
                                ObjectMapper mapper = wuxiaClickProvider3.getMapper();
                                Intrinsics.checkNotNullExpressionValue(mapper, "<get-mapper>(...)");
                                for (WuxiaClickChapterItem wuxiaClickChapterItem : (List) mapper.readValue(((NiceResponse) objNewStreamResponse$default).getText(), new TypeReference<List<? extends WuxiaClickChapterItem>>() { // from class: com.lagradost.quicknovel.providers.WuxiaClickProvider$load$$inlined$readValue$1
                                })) {
                                    title = wuxiaClickChapterItem.getTitle();
                                    if (title == null) {
                                        title = "";
                                    }
                                    novSlugChapSlug = wuxiaClickChapterItem.getNovSlugChapSlug();
                                    if (novSlugChapSlug != null) {
                                        arrayList3.add(MainAPIKt.newChapterData$default(wuxiaClickProvider3, StringsKt.trim((CharSequence) title).toString(), wuxiaClickProvider3.getMainUrl() + "/chapter/" + novSlugChapSlug, false, null, 12, null));
                                    }
                                }
                            } catch (Exception unused) {
                            }
                        } catch (Exception unused2) {
                            obj3 = coroutine_suspended;
                        }
                        String str14 = str9;
                        String str15 = str11;
                        String str16 = str10;
                        String str17 = str8;
                        WuxiaClickProvider wuxiaClickProvider5 = wuxiaClickProvider3;
                        elementSelectFirst6 = document3.selectFirst(".mantine-Image-image");
                        if (elementSelectFirst6 == null && (strAttr = elementSelectFirst6.attr("src")) != null) {
                            str12 = strAttr;
                        } else if (element2 != null || (elementSelectFirst7 = element2.selectFirst("img")) == null) {
                            str12 = null;
                        } else {
                            String strAttr = elementSelectFirst7.attr("src");
                            str12 = strAttr;
                        }
                        AnonymousClass2 anonymousClass2 = new AnonymousClass2(str12, str15, str14, element2, wuxiaClickProvider5, str17, null);
                        c02411.L$0 = null;
                        c02411.L$1 = null;
                        c02411.L$2 = null;
                        c02411.L$3 = null;
                        c02411.L$4 = null;
                        c02411.L$5 = null;
                        c02411.L$6 = null;
                        c02411.L$7 = null;
                        c02411.label = 3;
                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(wuxiaClickProvider5, str16, str17, arrayList3, false, anonymousClass2, c02411, 8, null);
                        if (objNewStreamResponse$default == obj3) {
                            return obj3;
                        }
                    } else {
                        if (i2 != 3) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        ResultKt.throwOnFailure(objNewStreamResponse$default);
                    }
                    return objNewStreamResponse$default;
                }
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                Requests app = MainActivity.INSTANCE.getApp();
                c02411.L$0 = this;
                str2 = str;
                c02411.L$1 = str2;
                c02411.label = 1;
                obj = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c02411, 4094, null);
                obj2 = coroutine_suspended;
                if (obj == obj2) {
                    return obj2;
                }
                wuxiaClickProvider = this;
                if (elementSelectFirst4 != null && (strText4 = elementSelectFirst4.text()) != null) {
                    i = 2;
                    strSubstringAfterLast$default = StringsKt.substringAfter$default(strText4, "By ", (String) null, 2, (Object) null);
                    if (strSubstringAfterLast$default != null) {
                        str4 = strSubstringAfterLast$default;
                    }
                    String strSubstringAfterLast$default2 = StringsKt.substringAfterLast$default(str2, "/", (String) null, i, (Object) null);
                    wuxiaClickProvider.novelIdRequired.put(str2, StringsKt.substringAfterLast$default(StringsKt.removeSuffix(str2, (CharSequence) "/"), "/", (String) null, i, (Object) null));
                    String str18 = wuxiaClickProvider.secondUrl + "/api/chapters/" + strSubstringAfterLast$default2 + "/";
                    arrayList = new ArrayList();
                    Requests app2 = MainActivity.INSTANCE.getApp();
                    Map<String, String> map = wuxiaClickProvider.apiHeaders;
                    c02411.L$0 = wuxiaClickProvider;
                    c02411.L$1 = str2;
                    c02411.L$2 = document;
                    c02411.L$3 = elementSelectFirst;
                    c02411.L$4 = strText;
                    c02411.L$5 = str3;
                    c02411.L$6 = str4;
                    c02411.L$7 = arrayList;
                    c02411.label = i;
                    arrayList2 = arrayList;
                    str5 = str4;
                    str6 = strText;
                    str7 = str3;
                    element = elementSelectFirst;
                    document2 = document;
                    wuxiaClickProvider2 = wuxiaClickProvider;
                    obj4 = obj2;
                    obj5 = Requests.get$default(app2, str18, map, null, null, null, false, 0, null, 0L, null, false, null, c02411, 4092, null);
                    obj3 = obj4;
                    if (obj5 == obj3) {
                        return obj3;
                    }
                    str8 = str2;
                    objNewStreamResponse$default = obj5;
                    wuxiaClickProvider3 = wuxiaClickProvider2;
                    arrayList3 = arrayList2;
                    str9 = str5;
                    str10 = str6;
                    str11 = str7;
                    element2 = element;
                    document3 = document2;
                    ObjectMapper mapper2 = wuxiaClickProvider3.getMapper();
                    Intrinsics.checkNotNullExpressionValue(mapper2, "<get-mapper>(...)");
                    while (r1.hasNext()) {
                        title = wuxiaClickChapterItem.getTitle();
                        if (title == null) {
                            title = "";
                        }
                        novSlugChapSlug = wuxiaClickChapterItem.getNovSlugChapSlug();
                        if (novSlugChapSlug != null) {
                            arrayList3.add(MainAPIKt.newChapterData$default(wuxiaClickProvider3, StringsKt.trim((CharSequence) title).toString(), wuxiaClickProvider3.getMainUrl() + "/chapter/" + novSlugChapSlug, false, null, 12, null));
                        }
                    }
                    String str19 = str9;
                    String str110 = str11;
                    String str111 = str10;
                    String str112 = str8;
                    WuxiaClickProvider wuxiaClickProvider6 = wuxiaClickProvider3;
                    elementSelectFirst6 = document3.selectFirst(".mantine-Image-image");
                    if (elementSelectFirst6 == null) {
                        if (element2 != null) {
                        }
                        str12 = null;
                    } else {
                        if (element2 != null) {
                        }
                        str12 = null;
                    }
                    AnonymousClass2 anonymousClass3 = new AnonymousClass2(str12, str110, str19, element2, wuxiaClickProvider6, str112, null);
                    c02411.L$0 = null;
                    c02411.L$1 = null;
                    c02411.L$2 = null;
                    c02411.L$3 = null;
                    c02411.L$4 = null;
                    c02411.L$5 = null;
                    c02411.L$6 = null;
                    c02411.L$7 = null;
                    c02411.label = 3;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(wuxiaClickProvider6, str111, str112, arrayList3, false, anonymousClass3, c02411, 8, null);
                    if (objNewStreamResponse$default == obj3) {
                        return obj3;
                    }
                    return objNewStreamResponse$default;
                }
                i = 2;
                obj5 = Requests.get$default(app2, str18, map, null, null, null, false, 0, null, 0L, null, false, null, c02411, 4092, null);
                obj3 = obj4;
                if (obj5 == obj3) {
                    return obj3;
                }
                str8 = str2;
                objNewStreamResponse$default = obj5;
                wuxiaClickProvider3 = wuxiaClickProvider2;
                arrayList3 = arrayList2;
                str9 = str5;
                str10 = str6;
                str11 = str7;
                element2 = element;
                document3 = document2;
                ObjectMapper mapper3 = wuxiaClickProvider3.getMapper();
                Intrinsics.checkNotNullExpressionValue(mapper3, "<get-mapper>(...)");
                while (r1.hasNext()) {
                    title = wuxiaClickChapterItem.getTitle();
                    if (title == null) {
                        title = "";
                    }
                    novSlugChapSlug = wuxiaClickChapterItem.getNovSlugChapSlug();
                    if (novSlugChapSlug != null) {
                        arrayList3.add(MainAPIKt.newChapterData$default(wuxiaClickProvider3, StringsKt.trim((CharSequence) title).toString(), wuxiaClickProvider3.getMainUrl() + "/chapter/" + novSlugChapSlug, false, null, 12, null));
                    }
                }
                String str113 = str9;
                String str114 = str11;
                String str115 = str10;
                String str116 = str8;
                WuxiaClickProvider wuxiaClickProvider7 = wuxiaClickProvider3;
                elementSelectFirst6 = document3.selectFirst(".mantine-Image-image");
                if (elementSelectFirst6 == null) {
                    if (element2 != null) {
                    }
                    str12 = null;
                } else {
                    if (element2 != null) {
                    }
                    str12 = null;
                }
                AnonymousClass2 anonymousClass4 = new AnonymousClass2(str12, str114, str113, element2, wuxiaClickProvider7, str116, null);
                c02411.L$0 = null;
                c02411.L$1 = null;
                c02411.L$2 = null;
                c02411.L$3 = null;
                c02411.L$4 = null;
                c02411.L$5 = null;
                c02411.L$6 = null;
                c02411.L$7 = null;
                c02411.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(wuxiaClickProvider7, str115, str116, arrayList3, false, anonymousClass4, c02411, 8, null);
                if (objNewStreamResponse$default == obj3) {
                    return obj3;
                }
                return objNewStreamResponse$default;
            } catch (Exception unused3) {
                obj3 = obj4;
                str8 = str2;
                wuxiaClickProvider3 = wuxiaClickProvider2;
                arrayList3 = arrayList2;
                str9 = str5;
                str10 = str6;
                str11 = str7;
                element2 = element;
                document3 = document2;
            }
            Requests app3 = MainActivity.INSTANCE.getApp();
            Map<String, String> map2 = wuxiaClickProvider.apiHeaders;
            c02411.L$0 = wuxiaClickProvider;
            c02411.L$1 = str2;
            c02411.L$2 = document;
            c02411.L$3 = elementSelectFirst;
            c02411.L$4 = strText;
            c02411.L$5 = str3;
            c02411.L$6 = str4;
            c02411.L$7 = arrayList;
            c02411.label = i;
            arrayList2 = arrayList;
            str5 = str4;
            str6 = strText;
            str7 = str3;
            element = elementSelectFirst;
            document2 = document;
            wuxiaClickProvider2 = wuxiaClickProvider;
            obj4 = obj2;
        } catch (Exception unused4) {
            document2 = document;
            wuxiaClickProvider2 = wuxiaClickProvider;
            arrayList2 = arrayList;
            str5 = str4;
            str6 = strText;
            str7 = str3;
            element = elementSelectFirst;
            obj3 = obj2;
        }
        document = ((NiceResponse) obj).getDocument();
        elementSelectFirst = document.selectFirst("div.mantine-Container-root > div.mantine-Paper-root.mantine-Card-root > div");
        Element elementSelectFirst8 = document.selectFirst("h5.mantine-Title-root");
        if (elementSelectFirst8 == null || (strText5 = elementSelectFirst8.text()) == null) {
            Element elementSelectFirst9 = document.selectFirst(".mantine-1ra9ysm");
            strText = elementSelectFirst9 != null ? elementSelectFirst9.text() : null;
            if (strText == null) {
                strText = (elementSelectFirst == null || (elementSelectFirst2 = elementSelectFirst.selectFirst("h5")) == null) ? null : elementSelectFirst2.text();
                if (strText == null) {
                    return null;
                }
            }
        } else {
            strText = strText5;
        }
        Element elementSelectFirst10 = document.selectFirst("#mantine-w6wvmvx9b-panel-description div.mantine-Text-root");
        if (elementSelectFirst10 == null || (strText2 = elementSelectFirst10.text()) == null) {
            Element elementSelectFirst11 = document.selectFirst(".mantine-tpna8b");
            strText2 = elementSelectFirst11 != null ? elementSelectFirst11.text() : null;
            if (strText2 != null) {
                str3 = strText2;
            } else {
                strText2 = (elementSelectFirst == null || (elementSelectFirst3 = elementSelectFirst.selectFirst("div.mantine-Spoiler-root > div.mantine-Spoiler-content > div > div.mantine-Text-root")) == null) ? null : elementSelectFirst3.text();
                if (strText2 == null) {
                    str3 = "";
                } else {
                    str3 = strText2;
                }
            }
        } else {
            str3 = strText2;
        }
        elementSelectFirst4 = document.selectFirst(".mantine-ss2azu");
        if (elementSelectFirst == null || (elementSelectFirst5 = elementSelectFirst.selectFirst("div.mantine-lqk3v2 > div")) == null || (strText3 = elementSelectFirst5.text()) == null) {
            str4 = null;
        } else {
            strSubstringAfterLast$default = StringsKt.substringAfterLast$default(strText3, "By ", (String) null, i, (Object) null);
            str4 = strSubstringAfterLast$default;
        }
        String strSubstringAfterLast$default3 = StringsKt.substringAfterLast$default(str2, "/", (String) null, i, (Object) null);
        wuxiaClickProvider.novelIdRequired.put(str2, StringsKt.substringAfterLast$default(StringsKt.removeSuffix(str2, (CharSequence) "/"), "/", (String) null, i, (Object) null));
        String str117 = wuxiaClickProvider.secondUrl + "/api/chapters/" + strSubstringAfterLast$default3 + "/";
        arrayList = new ArrayList();
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.WuxiaClickProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.WuxiaClickProvider$load$2", f = "WuxiaClickProvider.kt", i = {}, l = {367}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ Element $infoDiv;
        final /* synthetic */ String $posterUrl;
        final /* synthetic */ String $synopsis;
        final /* synthetic */ String $url;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ WuxiaClickProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, String str3, Element element, WuxiaClickProvider wuxiaClickProvider, String str4, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$posterUrl = str;
            this.$synopsis = str2;
            this.$author = str3;
            this.$infoDiv = element;
            this.this$0 = wuxiaClickProvider;
            this.$url = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$posterUrl, this.$synopsis, this.$author, this.$infoDiv, this.this$0, this.$url, continuation);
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
            Elements elementsSelect;
            Element elementSelectFirst;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                StreamResponse streamResponse2 = (StreamResponse) this.L$0;
                streamResponse2.setPosterUrl(this.$posterUrl);
                streamResponse2.setSynopsis(this.$synopsis);
                streamResponse2.setAuthor(this.$author);
                StreamResponse streamResponse3 = streamResponse2;
                Element element = this.$infoDiv;
                ArrayList arrayList = null;
                MainAPIKt.setStatus(streamResponse3, (element == null || (elementSelectFirst = element.selectFirst("div.mantine-Group-root.mantine-1uxmzbt > div.mantine-1huvzos")) == null) ? null : elementSelectFirst.text());
                Element element2 = this.$infoDiv;
                if (element2 != null && (elementsSelect = element2.select("div.mantine-Spoiler-root > div.mantine-Spoiler-content > div > div.mantine-Group-root > div")) != null) {
                    ArrayList arrayList2 = new ArrayList();
                    Iterator<Element> it = elementsSelect.iterator();
                    while (it.hasNext()) {
                        String strText = it.next().text();
                        Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                        String string = StringsKt.trim((CharSequence) strText).toString();
                        if (string.length() <= 0) {
                            string = null;
                        }
                        if (string != null) {
                            arrayList2.add(string);
                        }
                    }
                    arrayList = arrayList2;
                }
                streamResponse2.setTags(arrayList);
                this.L$0 = streamResponse2;
                this.label = 1;
                Object related = this.this$0.getRelated(this.$url, this);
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
        AnonymousClass1 anonymousClass1;
        final WuxiaClickProvider wuxiaClickProvider;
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
                String str2 = this.novelIdRequired.get(str);
                if (str2 == null) {
                    return CollectionsKt.emptyList();
                }
                String str3 = this.secondUrl + "/api/novels/" + str2 + "/recommendations/";
                Requests app = MainActivity.INSTANCE.getApp();
                Map<String, String> map = this.apiHeaders;
                anonymousClass1.L$0 = this;
                anonymousClass1.label = 1;
                Object obj2 = Requests.get$default(app, str3, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = obj2;
                wuxiaClickProvider = this;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                wuxiaClickProvider = (WuxiaClickProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(obj);
            }
            String text = ((NiceResponse) obj).getText();
            ObjectMapper mapper = wuxiaClickProvider.getMapper();
            Intrinsics.checkNotNullExpressionValue(mapper, "<get-mapper>(...)");
            List<Related> results = ((RelatedResponse) mapper.readValue(text, new TypeReference<RelatedResponse>() { // from class: com.lagradost.quicknovel.providers.WuxiaClickProvider$getRelated$$inlined$readValue$1
            })).getResults();
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(results, 10));
            for (final Related related : results) {
                String name = related.getName();
                String str4 = "";
                String str5 = name == null ? "" : name;
                String slug = related.getSlug();
                if (slug != null) {
                    str4 = slug;
                }
                arrayList.add(MainAPIKt.newSearchResponse$default(wuxiaClickProvider, str5, wuxiaClickProvider.getMainUrl() + "/novel/" + str4, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.WuxiaClickProvider$getRelated$2$1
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
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, related.getImage()));
                    }
                }, 4, null));
            }
            return arrayList;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadReviews(String str, int i, boolean z, Continuation<? super List<UserReview>> continuation) throws Throwable {
        C02451 c02451;
        boolean z2;
        WuxiaClickProvider wuxiaClickProvider;
        String description;
        String username;
        WuxiaWorldUserDetail user;
        if (continuation instanceof C02451) {
            c02451 = (C02451) continuation;
            if ((c02451.label & Integer.MIN_VALUE) != 0) {
                c02451.label -= Integer.MIN_VALUE;
            } else {
                c02451 = new C02451(continuation);
            }
        } else {
            c02451 = new C02451(continuation);
        }
        Object obj = c02451.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02451.label;
        try {
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                String str2 = this.novelIdRequired.get(str);
                if (str2 == null) {
                    return CollectionsKt.emptyList();
                }
                String str3 = this.secondUrl + "/api/review/?novel_id=" + str2 + "&page=" + i + "&itemsPerPage=10";
                Requests app = MainActivity.INSTANCE.getApp();
                Map<String, String> map = this.apiHeaders;
                c02451.L$0 = this;
                c02451.Z$0 = z;
                c02451.label = 1;
                Object obj2 = Requests.get$default(app, str3, map, null, null, null, false, 0, null, 0L, null, false, null, c02451, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                z2 = z;
                obj = obj2;
                wuxiaClickProvider = this;
            } else {
                if (i2 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                z2 = c02451.Z$0;
                wuxiaClickProvider = (WuxiaClickProvider) c02451.L$0;
                ResultKt.throwOnFailure(obj);
            }
            String text = ((NiceResponse) obj).getText();
            ObjectMapper mapper = wuxiaClickProvider.getMapper();
            Intrinsics.checkNotNullExpressionValue(mapper, "<get-mapper>(...)");
            List<WuxiaWorldReviewItem> results = ((WuxiaWorldReviewResponse) mapper.readValue(text, new TypeReference<WuxiaWorldReviewResponse>() { // from class: com.lagradost.quicknovel.providers.WuxiaClickProvider$loadReviews$$inlined$readValue$1
            })).getResults();
            if (results == null) {
                return CollectionsKt.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            for (WuxiaWorldReviewItem wuxiaWorldReviewItem : results) {
                Object userReview = null;
                if ((!Intrinsics.areEqual(wuxiaWorldReviewItem.getSpoiler(), Boxing.boxBoolean(true)) || z2) && (description = wuxiaWorldReviewItem.getDescription()) != null) {
                    String createdAt = wuxiaWorldReviewItem.getCreatedAt();
                    String strReplace$default = createdAt != null ? StringsKt.replace$default(createdAt, "T", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null) : null;
                    WuxiaWorldOwner ownerUser = wuxiaWorldReviewItem.getOwnerUser();
                    if (ownerUser == null || (user = ownerUser.getUser()) == null || (username = user.getUsername()) == null) {
                        username = "User";
                    }
                    String str4 = username;
                    WuxiaClickProvider wuxiaClickProvider2 = wuxiaClickProvider;
                    WuxiaWorldOwner ownerUser2 = wuxiaWorldReviewItem.getOwnerUser();
                    String strFixUrlNull = MainAPIKt.fixUrlNull(wuxiaClickProvider2, ownerUser2 != null ? ownerUser2.getImageUrl() : null);
                    Integer totalScore = wuxiaWorldReviewItem.getTotalScore();
                    userReview = new UserReview(description, null, str4, strReplace$default, strFixUrlNull, totalScore != null ? Boxing.boxInt(totalScore.intValue() * 200) : null, null);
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

    /* JADX WARN: Code duplicated, block: B:40:0x0125 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:41:0x0126  */
    /* JADX WARN: Code duplicated, block: B:44:0x0135  */
    /* JADX WARN: Code duplicated, block: B:45:0x013a  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v0 */
    /* JADX WARN: Type inference failed for: r13v1 */
    /* JADX WARN: Type inference failed for: r13v12 */
    /* JADX WARN: Type inference failed for: r13v13 */
    /* JADX WARN: Type inference failed for: r13v3 */
    /* JADX WARN: Type inference failed for: r13v4 */
    /* JADX WARN: Type inference failed for: r13v6 */
    /* JADX WARN: Type inference failed for: r13v7 */
    /* JADX WARN: Type inference failed for: r1v6, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r21v0 */
    /* JADX WARN: Type inference failed for: r21v1 */
    /* JADX WARN: Type inference failed for: r21v2 */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v10 */
    /* JADX WARN: Type inference failed for: r5v2, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r5v6 */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C02421 c02421;
        Object obj;
        ?? r5;
        ?? r21;
        Object obj2;
        Element elementSelectFirst;
        ?? Html;
        Object obj3;
        WuxiaClickProvider wuxiaClickProvider;
        String str2 = str;
        if (continuation instanceof C02421) {
            c02421 = (C02421) continuation;
            if ((c02421.label & Integer.MIN_VALUE) != 0) {
                c02421.label -= Integer.MIN_VALUE;
            } else {
                c02421 = new C02421(continuation);
            }
        } else {
            c02421 = new C02421(continuation);
        }
        Object obj4 = c02421.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02421.label;
        ?? r13 = 0;
        r13 = 0;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj4);
                String str3 = getMainUrl() + "/api/getchapter/" + StringsKt.substringAfterLast$default(str2, "/", (String) null, 2, (Object) null) + "/";
                Requests app = MainActivity.INSTANCE.getApp();
                Map<String, String> map = this.apiHeaders;
                c02421.L$0 = this;
                c02421.L$1 = str2;
                c02421.label = 1;
                r13 = 0;
                obj = coroutine_suspended;
                Map<String, String> map2 = map;
                try {
                    obj3 = Requests.get$default(app, str3, map2, null, null, null, false, 0, null, 0L, null, false, null, c02421, 4092, null);
                    if (obj3 == obj) {
                        return obj;
                    }
                    wuxiaClickProvider = this;
                    obj = obj;
                    coroutine_suspended = map2;
                } catch (Exception unused) {
                    r5 = 0;
                    Requests app2 = MainActivity.INSTANCE.getApp();
                    c02421.L$0 = r5;
                    c02421.L$1 = r5;
                    c02421.label = 2;
                    r21 = r5;
                    obj2 = Requests.get$default(app2, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c02421, 4094, null);
                    if (obj2 == obj) {
                        return obj;
                    }
                    obj4 = obj2;
                    elementSelectFirst = ((NiceResponse) obj4).getDocument().selectFirst("#__next .mantine-Container-root .mantine-Paper-root > div:nth-child(4) > div");
                    if (elementSelectFirst != null) {
                        Html = elementSelectFirst.html();
                    } else {
                        Html = r21;
                    }
                    return Html;
                }
            } else {
                if (i != 1) {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj4);
                    r21 = 0;
                    elementSelectFirst = ((NiceResponse) obj4).getDocument().selectFirst("#__next .mantine-Container-root .mantine-Paper-root > div:nth-child(4) > div");
                    if (elementSelectFirst != null) {
                        Html = elementSelectFirst.html();
                    } else {
                        Html = r21;
                    }
                    return Html;
                }
                str2 = (String) c02421.L$1;
                WuxiaClickProvider wuxiaClickProvider2 = (WuxiaClickProvider) c02421.L$0;
                ResultKt.throwOnFailure(obj4);
                wuxiaClickProvider = wuxiaClickProvider2;
                obj3 = obj4;
                obj = coroutine_suspended;
                coroutine_suspended = coroutine_suspended;
            }
            JsonNode jsonNode = wuxiaClickProvider.getMapper().readTree(((NiceResponse) obj3).getText()).get("text");
            String strAsText = jsonNode != null ? jsonNode.asText() : null;
            if (strAsText == null) {
                return null;
            }
            r5 = 0;
            try {
                return CollectionsKt.joinToString$default(StringsKt.split$default((CharSequence) strAsText, new String[]{"\n"}, false, 0, 6, (Object) null), "", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.WuxiaClickProvider.loadHtml.2
                    @Override // kotlin.jvm.functions.Function1
                    public final CharSequence invoke(String lineRaw) {
                        Intrinsics.checkNotNullParameter(lineRaw, "lineRaw");
                        String string = StringsKt.trim((CharSequence) lineRaw).toString();
                        if (string.length() == 0) {
                            return "<div style=\"padding-bottom: 24px;\">&nbsp;</div>";
                        }
                        return "<div style=\"padding-bottom: 24px; line-height: 1.8;\">" + string + "</div>";
                    }
                }, 30, null);
            } catch (Exception unused2) {
                Requests app3 = MainActivity.INSTANCE.getApp();
                c02421.L$0 = r5;
                c02421.L$1 = r5;
                c02421.label = 2;
                r21 = r5;
                obj2 = Requests.get$default(app3, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c02421, 4094, null);
                if (obj2 == obj) {
                    return obj;
                }
                obj4 = obj2;
                elementSelectFirst = ((NiceResponse) obj4).getDocument().selectFirst("#__next .mantine-Container-root .mantine-Paper-root > div:nth-child(4) > div");
                if (elementSelectFirst != null) {
                    Html = elementSelectFirst.html();
                } else {
                    Html = r21;
                }
                return Html;
            }
        } catch (Exception unused3) {
            obj = coroutine_suspended;
            r5 = r13;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;", "", "results", "", "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;", "(Ljava/util/List;)V", "getResults", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class WuxiaClickSearchResponse {
        private final List<WuxiaClickSearchItem> results;

        /* JADX WARN: Multi-variable type inference failed */
        public WuxiaClickSearchResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WuxiaClickSearchResponse copy$default(WuxiaClickSearchResponse wuxiaClickSearchResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wuxiaClickSearchResponse.results;
            }
            return wuxiaClickSearchResponse.copy(list);
        }

        public final List<WuxiaClickSearchItem> component1() {
            return this.results;
        }

        public final WuxiaClickSearchResponse copy(List<WuxiaClickSearchItem> results) {
            return new WuxiaClickSearchResponse(results);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WuxiaClickSearchResponse) && Intrinsics.areEqual(this.results, ((WuxiaClickSearchResponse) other).results);
        }

        public int hashCode() {
            List<WuxiaClickSearchItem> list = this.results;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "WuxiaClickSearchResponse(results=" + this.results + ")";
        }

        public WuxiaClickSearchResponse(List<WuxiaClickSearchItem> list) {
            this.results = list;
        }

        public /* synthetic */ WuxiaClickSearchResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("results")
        public final List<WuxiaClickSearchItem> getResults() {
            return this.results;
        }
    }

    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J-\u0010\u000e\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;", "", "name", "", "slug", "image", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getImage", "()Ljava/lang/String;", "getName", "getSlug", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WuxiaClickSearchItem {
        private final String image;
        private final String name;
        private final String slug;

        public WuxiaClickSearchItem() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ WuxiaClickSearchItem copy$default(WuxiaClickSearchItem wuxiaClickSearchItem, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wuxiaClickSearchItem.name;
            }
            if ((i & 2) != 0) {
                str2 = wuxiaClickSearchItem.slug;
            }
            if ((i & 4) != 0) {
                str3 = wuxiaClickSearchItem.image;
            }
            return wuxiaClickSearchItem.copy(str, str2, str3);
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
        public final String getImage() {
            return this.image;
        }

        public final WuxiaClickSearchItem copy(String name, String slug, String image) {
            return new WuxiaClickSearchItem(name, slug, image);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WuxiaClickSearchItem)) {
                return false;
            }
            WuxiaClickSearchItem wuxiaClickSearchItem = (WuxiaClickSearchItem) other;
            return Intrinsics.areEqual(this.name, wuxiaClickSearchItem.name) && Intrinsics.areEqual(this.slug, wuxiaClickSearchItem.slug) && Intrinsics.areEqual(this.image, wuxiaClickSearchItem.image);
        }

        public int hashCode() {
            String str = this.name;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.slug;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.image;
            return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "WuxiaClickSearchItem(name=" + this.name + ", slug=" + this.slug + ", image=" + this.image + ")";
        }

        public WuxiaClickSearchItem(String str, String str2, String str3) {
            this.name = str;
            this.slug = str2;
            this.image = str3;
        }

        public /* synthetic */ WuxiaClickSearchItem(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3);
        }

        @JsonProperty("name")
        public final String getName() {
            return this.name;
        }

        @JsonProperty("slug")
        public final String getSlug() {
            return this.slug;
        }

        @JsonProperty("image")
        public final String getImage() {
            return this.image;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J!\u0010\u000b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;", "", "title", "", "novSlugChapSlug", "(Ljava/lang/String;Ljava/lang/String;)V", "getNovSlugChapSlug", "()Ljava/lang/String;", "getTitle", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class WuxiaClickChapterItem {
        private final String novSlugChapSlug;
        private final String title;

        /* JADX WARN: Multi-variable type inference failed */
        public WuxiaClickChapterItem() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ WuxiaClickChapterItem copy$default(WuxiaClickChapterItem wuxiaClickChapterItem, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wuxiaClickChapterItem.title;
            }
            if ((i & 2) != 0) {
                str2 = wuxiaClickChapterItem.novSlugChapSlug;
            }
            return wuxiaClickChapterItem.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getNovSlugChapSlug() {
            return this.novSlugChapSlug;
        }

        public final WuxiaClickChapterItem copy(String title, String novSlugChapSlug) {
            return new WuxiaClickChapterItem(title, novSlugChapSlug);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WuxiaClickChapterItem)) {
                return false;
            }
            WuxiaClickChapterItem wuxiaClickChapterItem = (WuxiaClickChapterItem) other;
            return Intrinsics.areEqual(this.title, wuxiaClickChapterItem.title) && Intrinsics.areEqual(this.novSlugChapSlug, wuxiaClickChapterItem.novSlugChapSlug);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.novSlugChapSlug;
            return iHashCode + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "WuxiaClickChapterItem(title=" + this.title + ", novSlugChapSlug=" + this.novSlugChapSlug + ")";
        }

        public WuxiaClickChapterItem(String str, String str2) {
            this.title = str;
            this.novSlugChapSlug = str2;
        }

        public /* synthetic */ WuxiaClickChapterItem(String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2);
        }

        @JsonProperty("title")
        public final String getTitle() {
            return this.title;
        }

        @JsonProperty("novSlugChapSlug")
        public final String getNovSlugChapSlug() {
            return this.novSlugChapSlug;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0002\u0010\u0005J\u000f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u0019\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;", "", "results", "", "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;", "(Ljava/util/List;)V", "getResults", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class RelatedResponse {
        private final List<Related> results;

        /* JADX WARN: Multi-variable type inference failed */
        public RelatedResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ RelatedResponse copy$default(RelatedResponse relatedResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = relatedResponse.results;
            }
            return relatedResponse.copy(list);
        }

        public final List<Related> component1() {
            return this.results;
        }

        public final RelatedResponse copy(List<Related> results) {
            Intrinsics.checkNotNullParameter(results, "results");
            return new RelatedResponse(results);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof RelatedResponse) && Intrinsics.areEqual(this.results, ((RelatedResponse) other).results);
        }

        public int hashCode() {
            return this.results.hashCode();
        }

        public String toString() {
            return "RelatedResponse(results=" + this.results + ")";
        }

        public RelatedResponse(List<Related> results) {
            Intrinsics.checkNotNullParameter(results, "results");
            this.results = results;
        }

        public /* synthetic */ RelatedResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? CollectionsKt.emptyList() : list);
        }

        @JsonProperty("results")
        public final List<Related> getResults() {
            return this.results;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J-\u0010\u000e\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;", "", "name", "", "image", "slug", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getImage", "()Ljava/lang/String;", "getName", "getSlug", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class Related {
        private final String image;
        private final String name;
        private final String slug;

        public Related() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ Related copy$default(Related related, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = related.name;
            }
            if ((i & 2) != 0) {
                str2 = related.image;
            }
            if ((i & 4) != 0) {
                str3 = related.slug;
            }
            return related.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getImage() {
            return this.image;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSlug() {
            return this.slug;
        }

        public final Related copy(String name, String image, String slug) {
            return new Related(name, image, slug);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Related)) {
                return false;
            }
            Related related = (Related) other;
            return Intrinsics.areEqual(this.name, related.name) && Intrinsics.areEqual(this.image, related.image) && Intrinsics.areEqual(this.slug, related.slug);
        }

        public int hashCode() {
            String str = this.name;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.image;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.slug;
            return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "Related(name=" + this.name + ", image=" + this.image + ", slug=" + this.slug + ")";
        }

        public Related(String str, String str2, String str3) {
            this.name = str;
            this.image = str2;
            this.slug = str3;
        }

        public /* synthetic */ Related(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3);
        }

        @JsonProperty("name")
        public final String getName() {
            return this.name;
        }

        @JsonProperty("image")
        public final String getImage() {
            return this.image;
        }

        @JsonProperty("slug")
        public final String getSlug() {
            return this.slug;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\u0011\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\b\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\r\u001a\u00020\u000eHÖ\u0001J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;", "", "results", "", "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;", "(Ljava/util/List;)V", "getResults", "()Ljava/util/List;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class WuxiaWorldReviewResponse {
        private final List<WuxiaWorldReviewItem> results;

        /* JADX WARN: Multi-variable type inference failed */
        public WuxiaWorldReviewResponse() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ WuxiaWorldReviewResponse copy$default(WuxiaWorldReviewResponse wuxiaWorldReviewResponse, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                list = wuxiaWorldReviewResponse.results;
            }
            return wuxiaWorldReviewResponse.copy(list);
        }

        public final List<WuxiaWorldReviewItem> component1() {
            return this.results;
        }

        public final WuxiaWorldReviewResponse copy(List<WuxiaWorldReviewItem> results) {
            return new WuxiaWorldReviewResponse(results);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WuxiaWorldReviewResponse) && Intrinsics.areEqual(this.results, ((WuxiaWorldReviewResponse) other).results);
        }

        public int hashCode() {
            List<WuxiaWorldReviewItem> list = this.results;
            if (list == null) {
                return 0;
            }
            return list.hashCode();
        }

        public String toString() {
            return "WuxiaWorldReviewResponse(results=" + this.results + ")";
        }

        public WuxiaWorldReviewResponse(List<WuxiaWorldReviewItem> list) {
            this.results = list;
        }

        public /* synthetic */ WuxiaWorldReviewResponse(List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : list);
        }

        @JsonProperty("results")
        public final List<WuxiaWorldReviewItem> getResults() {
            return this.results;
        }
    }

    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0018\b\u0082\b\u0018\u00002\u00020\u0001BA\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\u0002\u0010\u000bJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0015J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\bHÆ\u0003J\u0010\u0010\u001b\u001a\u0004\u0018\u00010\nHÆ\u0003¢\u0006\u0002\u0010\u0012JJ\u0010\u001c\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\nHÆ\u0001¢\u0006\u0002\u0010\u001dJ\u0013\u0010\u001e\u001a\u00020\n2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010 \u001a\u00020\u0005HÖ\u0001J\t\u0010!\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b8\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0017\u0010\t\u001a\u0004\u0018\u00010\n8\u0007¢\u0006\n\n\u0002\u0010\u0013\u001a\u0004\b\u0011\u0010\u0012R\u0017\u0010\u0004\u001a\u0004\u0018\u00010\u00058\u0007¢\u0006\n\n\u0002\u0010\u0016\u001a\u0004\b\u0014\u0010\u0015¨\u0006\""}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;", "", "description", "", "totalScore", "", "createdAt", "ownerUser", "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;", "spoiler", "", "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;)V", "getCreatedAt", "()Ljava/lang/String;", "getDescription", "getOwnerUser", "()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;", "getSpoiler", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "getTotalScore", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WuxiaWorldReviewItem {
        private final String createdAt;
        private final String description;
        private final WuxiaWorldOwner ownerUser;
        private final Boolean spoiler;
        private final Integer totalScore;

        public WuxiaWorldReviewItem() {
            this(null, null, null, null, null, 31, null);
        }

        public static /* synthetic */ WuxiaWorldReviewItem copy$default(WuxiaWorldReviewItem wuxiaWorldReviewItem, String str, Integer num, String str2, WuxiaWorldOwner wuxiaWorldOwner, Boolean bool, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wuxiaWorldReviewItem.description;
            }
            if ((i & 2) != 0) {
                num = wuxiaWorldReviewItem.totalScore;
            }
            Integer num2 = num;
            if ((i & 4) != 0) {
                str2 = wuxiaWorldReviewItem.createdAt;
            }
            String str3 = str2;
            if ((i & 8) != 0) {
                wuxiaWorldOwner = wuxiaWorldReviewItem.ownerUser;
            }
            WuxiaWorldOwner wuxiaWorldOwner2 = wuxiaWorldOwner;
            if ((i & 16) != 0) {
                bool = wuxiaWorldReviewItem.spoiler;
            }
            return wuxiaWorldReviewItem.copy(str, num2, str3, wuxiaWorldOwner2, bool);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Integer getTotalScore() {
            return this.totalScore;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getCreatedAt() {
            return this.createdAt;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final WuxiaWorldOwner getOwnerUser() {
            return this.ownerUser;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Boolean getSpoiler() {
            return this.spoiler;
        }

        public final WuxiaWorldReviewItem copy(String description, Integer totalScore, String createdAt, WuxiaWorldOwner ownerUser, Boolean spoiler) {
            return new WuxiaWorldReviewItem(description, totalScore, createdAt, ownerUser, spoiler);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WuxiaWorldReviewItem)) {
                return false;
            }
            WuxiaWorldReviewItem wuxiaWorldReviewItem = (WuxiaWorldReviewItem) other;
            return Intrinsics.areEqual(this.description, wuxiaWorldReviewItem.description) && Intrinsics.areEqual(this.totalScore, wuxiaWorldReviewItem.totalScore) && Intrinsics.areEqual(this.createdAt, wuxiaWorldReviewItem.createdAt) && Intrinsics.areEqual(this.ownerUser, wuxiaWorldReviewItem.ownerUser) && Intrinsics.areEqual(this.spoiler, wuxiaWorldReviewItem.spoiler);
        }

        public int hashCode() {
            String str = this.description;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            Integer num = this.totalScore;
            int iHashCode2 = (iHashCode + (num == null ? 0 : num.hashCode())) * 31;
            String str2 = this.createdAt;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            WuxiaWorldOwner wuxiaWorldOwner = this.ownerUser;
            int iHashCode4 = (iHashCode3 + (wuxiaWorldOwner == null ? 0 : wuxiaWorldOwner.hashCode())) * 31;
            Boolean bool = this.spoiler;
            return iHashCode4 + (bool != null ? bool.hashCode() : 0);
        }

        public String toString() {
            return "WuxiaWorldReviewItem(description=" + this.description + ", totalScore=" + this.totalScore + ", createdAt=" + this.createdAt + ", ownerUser=" + this.ownerUser + ", spoiler=" + this.spoiler + ")";
        }

        public WuxiaWorldReviewItem(String str, Integer num, String str2, WuxiaWorldOwner wuxiaWorldOwner, Boolean bool) {
            this.description = str;
            this.totalScore = num;
            this.createdAt = str2;
            this.ownerUser = wuxiaWorldOwner;
            this.spoiler = bool;
        }

        public /* synthetic */ WuxiaWorldReviewItem(String str, Integer num, String str2, WuxiaWorldOwner wuxiaWorldOwner, Boolean bool, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : num, (i & 4) != 0 ? null : str2, (i & 8) != 0 ? null : wuxiaWorldOwner, (i & 16) != 0 ? null : bool);
        }

        @JsonProperty("description")
        public final String getDescription() {
            return this.description;
        }

        @JsonProperty("total_score")
        public final Integer getTotalScore() {
            return this.totalScore;
        }

        @JsonProperty("created_at")
        public final String getCreatedAt() {
            return this.createdAt;
        }

        @JsonProperty("owner_user")
        public final WuxiaWorldOwner getOwnerUser() {
            return this.ownerUser;
        }

        @JsonProperty("spoiler")
        public final Boolean getSpoiler() {
            return this.spoiler;
        }
    }

    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0005HÆ\u0003J!\u0010\r\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0005HÖ\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00058\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u0014"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;", "", "user", "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;", "imageUrl", "", "(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;)V", "getImageUrl", "()Ljava/lang/String;", "getUser", "()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WuxiaWorldOwner {
        private final String imageUrl;
        private final WuxiaWorldUserDetail user;

        /* JADX WARN: Multi-variable type inference failed */
        public WuxiaWorldOwner() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ WuxiaWorldOwner copy$default(WuxiaWorldOwner wuxiaWorldOwner, WuxiaWorldUserDetail wuxiaWorldUserDetail, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                wuxiaWorldUserDetail = wuxiaWorldOwner.user;
            }
            if ((i & 2) != 0) {
                str = wuxiaWorldOwner.imageUrl;
            }
            return wuxiaWorldOwner.copy(wuxiaWorldUserDetail, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final WuxiaWorldUserDetail getUser() {
            return this.user;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getImageUrl() {
            return this.imageUrl;
        }

        public final WuxiaWorldOwner copy(WuxiaWorldUserDetail user, String imageUrl) {
            return new WuxiaWorldOwner(user, imageUrl);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WuxiaWorldOwner)) {
                return false;
            }
            WuxiaWorldOwner wuxiaWorldOwner = (WuxiaWorldOwner) other;
            return Intrinsics.areEqual(this.user, wuxiaWorldOwner.user) && Intrinsics.areEqual(this.imageUrl, wuxiaWorldOwner.imageUrl);
        }

        public int hashCode() {
            WuxiaWorldUserDetail wuxiaWorldUserDetail = this.user;
            int iHashCode = (wuxiaWorldUserDetail == null ? 0 : wuxiaWorldUserDetail.hashCode()) * 31;
            String str = this.imageUrl;
            return iHashCode + (str != null ? str.hashCode() : 0);
        }

        public String toString() {
            return "WuxiaWorldOwner(user=" + this.user + ", imageUrl=" + this.imageUrl + ")";
        }

        public WuxiaWorldOwner(WuxiaWorldUserDetail wuxiaWorldUserDetail, String str) {
            this.user = wuxiaWorldUserDetail;
            this.imageUrl = str;
        }

        public /* synthetic */ WuxiaWorldOwner(WuxiaWorldUserDetail wuxiaWorldUserDetail, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : wuxiaWorldUserDetail, (i & 2) != 0 ? null : str);
        }

        @JsonProperty("user")
        public final WuxiaWorldUserDetail getUser() {
            return this.user;
        }

        @JsonProperty("imageUrl")
        public final String getImageUrl() {
            return this.imageUrl;
        }
    }

    /* JADX INFO: compiled from: WuxiaClickProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0011\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\b\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\f\u001a\u00020\rHÖ\u0001J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;", "", "username", "", "(Ljava/lang/String;)V", "getUsername", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class WuxiaWorldUserDetail {
        private final String username;

        /* JADX WARN: Multi-variable type inference failed */
        public WuxiaWorldUserDetail() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ WuxiaWorldUserDetail copy$default(WuxiaWorldUserDetail wuxiaWorldUserDetail, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = wuxiaWorldUserDetail.username;
            }
            return wuxiaWorldUserDetail.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUsername() {
            return this.username;
        }

        public final WuxiaWorldUserDetail copy(String username) {
            return new WuxiaWorldUserDetail(username);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof WuxiaWorldUserDetail) && Intrinsics.areEqual(this.username, ((WuxiaWorldUserDetail) other).username);
        }

        public int hashCode() {
            String str = this.username;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public String toString() {
            return "WuxiaWorldUserDetail(username=" + this.username + ")";
        }

        public WuxiaWorldUserDetail(String str) {
            this.username = str;
        }

        public /* synthetic */ WuxiaWorldUserDetail(String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? null : str);
        }

        @JsonProperty("username")
        public final String getUsername() {
            return this.username;
        }
    }
}
