package com.lagradost.quicknovel.providers;

import androidx.appcompat.app.AppCompatDelegate;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.location.LocationRequestCompat;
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
import com.lagradost.quicknovel.common.R;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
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
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.random.Random;
import kotlin.text.StringsKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: ReadhiveProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\t\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\r\u0018\u0000 12\u00020\u0001:\u0003123B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u001e0\u00192\u0006\u0010\u001f\u001a\u00020 H\u0002J\u0016\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010$J\u0018\u0010%\u001a\u0004\u0018\u00010\u00052\u0006\u0010#\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010$J4\u0010&\u001a\u00020'2\u0006\u0010(\u001a\u00020\u000b2\b\u0010)\u001a\u0004\u0018\u00010\u00052\b\u0010*\u001a\u0004\u0018\u00010\u00052\b\u0010+\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u0010,J\u0016\u0010-\u001a\b\u0012\u0004\u0012\u00020\u001e0\u00192\u0006\u0010.\u001a\u00020 H\u0002J\u001c\u0010/\u001a\b\u0012\u0004\u0012\u00020\u001e0\u00192\u0006\u00100\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010$R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0014\u0010\n\u001a\u00020\u000bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0014\u0010\u000e\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R\u000e\u0010\u0013\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0014\u001a\u00020\u0015X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001a0\u0019X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001c¨\u00064"}, d2 = {"Lcom/lagradost/quicknovel/providers/ReadhiveProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "baseHeaders", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "randomUserAgent", "rateLimitTime", "", "getRateLimitTime", "()J", "tags", "", "Lkotlin/Pair;", "getTags", "()Ljava/util/List;", "getRelated", "Lcom/lagradost/quicknovel/SearchResponse;", "dc", "Lorg/jsoup/nodes/Document;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parsePageCards", "document", "search", "query", "Companion", "Root", "SearchItem", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class ReadhiveProvider extends MainAPI {
    private static final List<String> USER_AGENTS = CollectionsKt.listOf((Object[]) new String[]{"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36", "Mozilla/5.0 (Macintosh; Intel Mac OS X 14_4_1) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4.1 Safari/605.1.15", "Mozilla/5.0 (X11; Linux x86_64; rv:125.0) Gecko/20100101 Firefox/125.0", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 Edg/124.0.0.0"});
    private static final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
    private final Map<String, String> baseHeaders;
    private final boolean hasMainPage;
    private final int iconId;
    private final String mainUrl;
    private final String name;
    private final String randomUserAgent;
    private final long rateLimitTime;
    private final List<Pair<String, String>> tags;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadhiveProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: ReadhiveProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadhiveProvider", f = "ReadhiveProvider.kt", i = {0, 0}, l = {131, 132, 145}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return ReadhiveProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadhiveProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ReadhiveProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadhiveProvider", f = "ReadhiveProvider.kt", i = {}, l = {174}, m = "loadHtml", n = {}, s = {})
    static final class C01711 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01711(Continuation<? super C01711> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ReadhiveProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadhiveProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ReadhiveProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadhiveProvider", f = "ReadhiveProvider.kt", i = {0, 0, 0, 0, 0, 1, 1, 1}, l = {LocationRequestCompat.QUALITY_LOW_POWER, AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY}, m = "loadMainPage", n = {"this", "tagPath", "url", "page", "hasTag", "this", "url", "returnValue"}, s = {"L$0", "L$1", "L$2", "I$0", "I$1", "L$0", "L$1", "L$2"})
    static final class C01721 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C01721(Continuation<? super C01721> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ReadhiveProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadhiveProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ReadhiveProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadhiveProvider", f = "ReadhiveProvider.kt", i = {0}, l = {180}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C01731 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01731(Continuation<? super C01731> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ReadhiveProvider.this.search(null, this);
        }
    }

    public ReadhiveProvider() {
        String str = (String) CollectionsKt.random(USER_AGENTS, Random.INSTANCE);
        this.randomUserAgent = str;
        this.baseHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", str));
        this.name = "ReadHive";
        this.mainUrl = "https://readhive.org";
        this.iconId = R.drawable.icon_readhive;
        this.hasMainPage = true;
        this.rateLimitTime = 500L;
        this.tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("Abandoned Children", "abandoned-children"), TuplesKt.to("Absent Parents", "absent-parents"), TuplesKt.to("abusement", "abusement"), TuplesKt.to("Abusive Characters", "abusive-characters"), TuplesKt.to("Academy", "academy"), TuplesKt.to("Accelerated Growth", "accelerated-growth"), TuplesKt.to("Acting", "acting"), TuplesKt.to("actor", "actor"), TuplesKt.to("Adapted to Manhwa", "adapted-to-manhwa"), TuplesKt.to("Adopted Children", "adopted-children"), TuplesKt.to("Adopted Protagonist", "adopted-protagonist"), TuplesKt.to("Adultery", "adultery"), TuplesKt.to("Adventure", "adventure"), TuplesKt.to("Age Progression", "age-progression"), TuplesKt.to("Age Regression", "age-regression"), TuplesKt.to("Amnesia", "amnesia"), TuplesKt.to("and Peasants", "and-peasants"), TuplesKt.to("Animal Characteristics", "animal-characteristics"), TuplesKt.to("Appearance Changes", "appearance-changes"), TuplesKt.to("Appearance Different from Actual Age", "appearance-different-from-actual-age"), TuplesKt.to("archduke", "archduke"), TuplesKt.to("Aristocracy", "aristocracy"), TuplesKt.to("Aristocrats", "aristocrats"), TuplesKt.to("Army Building", "army-building"), TuplesKt.to("Arranged Marriage", "arranged-marriage"), TuplesKt.to("Arrogant Characters", "arrogant-characters"), TuplesKt.to("Arrogant ML", "arrogant-ml"), TuplesKt.to("Artifacts", "artifacts"), TuplesKt.to("Artificial Intelligence", "artificial-intelligence"), TuplesKt.to("Artists", "artists"), TuplesKt.to("Assassins", "assassins"), TuplesKt.to("baby", "baby"), TuplesKt.to("Badass FL", "badass-fl"), TuplesKt.to("Badass ML", "badass-ml"), TuplesKt.to("beast", "beast"), TuplesKt.to("Beasts", "beasts"), TuplesKt.to("Beautiful Female Lead", "beautiful-female-lead"), TuplesKt.to("Betrayal", "betrayal"), TuplesKt.to("Bickering Couple", "bickering-couple"), TuplesKt.to("bilateral salvation", "bilateral-salvation"), TuplesKt.to("BL", "bl"), TuplesKt.to("BL. Yaoi", "bl-yaoi"), TuplesKt.to("blood", "blood"), TuplesKt.to("Bloodlines", "bloodlines"), TuplesKt.to("blue-haired-fl", "blue-haired-fl"), TuplesKt.to("Book Possessed", "book-possessed"), TuplesKt.to("boss", "boss"), TuplesKt.to("Boss-subordinate", "boss-subordinate"), TuplesKt.to("Brainwashing", "brainwashing")});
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
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public long getRateLimitTime() {
        return this.rateLimitTime;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getTags() {
        return this.tags;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01721 c01721;
        int i2;
        Object obj;
        ReadhiveProvider readhiveProvider;
        String str4;
        String str5;
        List list;
        List list2;
        ReadhiveProvider readhiveProvider2;
        int i3 = i;
        if (continuation instanceof C01721) {
            c01721 = (C01721) continuation;
            if ((c01721.label & Integer.MIN_VALUE) != 0) {
                c01721.label -= Integer.MIN_VALUE;
            } else {
                c01721 = new C01721(continuation);
            }
        } else {
            c01721 = new C01721(continuation);
        }
        Object obj2 = c01721.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i4 = c01721.label;
        if (i4 == 0) {
            ResultKt.throwOnFailure(obj2);
            String str6 = str3;
            i2 = ((str6 == null || StringsKt.isBlank(str6)) ? 1 : 0) ^ 1;
            String str7 = i2 != 0 ? "genre/" + str3 + "/" : "";
            String str8 = getMainUrl() + "/" + str7 + "page/" + i3 + "/";
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.baseHeaders;
            c01721.L$0 = this;
            c01721.L$1 = str7;
            c01721.L$2 = str8;
            c01721.I$0 = i3;
            c01721.I$1 = i2;
            c01721.label = 1;
            obj = Requests.get$default(app, str8, map, null, null, null, false, 0, null, 0L, null, false, null, c01721, 4092, null);
            coroutine_suspended = coroutine_suspended;
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            readhiveProvider = this;
            str4 = str7;
            str5 = str8;
        } else {
            if (i4 == 1) {
                int i5 = c01721.I$1;
                int i6 = c01721.I$0;
                String str9 = (String) c01721.L$2;
                str4 = (String) c01721.L$1;
                ReadhiveProvider readhiveProvider3 = (ReadhiveProvider) c01721.L$0;
                ResultKt.throwOnFailure(obj2);
                readhiveProvider = readhiveProvider3;
                i2 = i5;
                i3 = i6;
                str5 = str9;
                obj = obj2;
            } else {
                if (i4 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                list2 = (List) c01721.L$2;
                str5 = (String) c01721.L$1;
                readhiveProvider2 = (ReadhiveProvider) c01721.L$0;
                ResultKt.throwOnFailure(obj2);
            }
            list2.addAll(readhiveProvider2.parsePageCards(((NiceResponse) obj2).getDocument()));
            list = list2;
            return new HeadMainPageResponse(str5, list);
        }
        List mutableList = CollectionsKt.toMutableList((Collection) readhiveProvider.parsePageCards(((NiceResponse) obj).getDocument()));
        if (i2 == 0 || i3 != 1) {
            list = mutableList;
        } else {
            String str10 = readhiveProvider.getMainUrl() + "/" + str4 + "page/2/";
            Requests app2 = MainActivity.INSTANCE.getApp();
            Map<String, String> map2 = readhiveProvider.baseHeaders;
            c01721.L$0 = readhiveProvider;
            c01721.L$1 = str5;
            c01721.L$2 = mutableList;
            c01721.label = 2;
            Object obj3 = coroutine_suspended;
            ReadhiveProvider readhiveProvider4 = readhiveProvider;
            Object obj4 = Requests.get$default(app2, str10, map2, null, null, null, false, 0, null, 0L, null, false, null, c01721, 4092, null);
            if (obj4 == obj3) {
                return obj3;
            }
            list2 = mutableList;
            obj2 = obj4;
            readhiveProvider2 = readhiveProvider4;
            list2.addAll(readhiveProvider2.parsePageCards(((NiceResponse) obj2).getDocument()));
            list = list2;
        }
        return new HeadMainPageResponse(str5, list);
    }

    private final List<SearchResponse> parsePageCards(Document document) {
        Elements elementsSelect = document.select("a.peer, a.col-span-2");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            final Element next = it.next();
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strAttr = next != null ? next.attr("href") : null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst = next.selectFirst("img");
                String strAttr2 = elementSelectFirst != null ? elementSelectFirst.attr("alt") : null;
                if (strAttr2 != null) {
                    Intrinsics.checkNotNull(strAttr2);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, strAttr2, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.ReadhiveProvider$parsePageCards$1$1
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
                            ReadhiveProvider readhiveProvider = this.this$0;
                            Element elementSelectFirst2 = next.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(readhiveProvider, elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null));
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

    /* JADX WARN: Code duplicated, block: B:38:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Exception {
        AnonymousClass1 anonymousClass1;
        Object obj;
        ReadhiveProvider readhiveProvider;
        String str2;
        ChapterData chapterDataNewChapterData$default;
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
        if (i == 0) {
            ResultKt.throwOnFailure(objNewStreamResponse$default);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.baseHeaders;
            anonymousClass1.L$0 = this;
            anonymousClass1.L$1 = str;
            anonymousClass1.label = 1;
            Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
            obj = coroutine_suspended;
            if (obj2 == obj) {
                return obj;
            }
            readhiveProvider = this;
            str2 = str;
            objNewStreamResponse$default = obj2;
        } else {
            if (i != 1) {
                if (i == 2) {
                    ResultKt.throwOnFailure(objNewStreamResponse$default);
                }
                if (i == 3) {
                    ResultKt.throwOnFailure(objNewStreamResponse$default);
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str3 = (String) anonymousClass1.L$1;
            readhiveProvider = (ReadhiveProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(objNewStreamResponse$default);
            str2 = str3;
            obj = coroutine_suspended;
        }
        Document document = ((NiceResponse) objNewStreamResponse$default).getDocument();
        Element elementSelectFirst = document.selectFirst("main");
        if (elementSelectFirst == null) {
            List listEmptyList = CollectionsKt.emptyList();
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.label = 2;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(readhiveProvider, str2, str2, listEmptyList, false, null, anonymousClass1, 24, null);
            return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
        }
        Element elementSelectFirst2 = elementSelectFirst.selectFirst("h1");
        String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
        if (strText == null) {
            throw new Exception("Title not found");
        }
        Elements elementsSelect = document.select("section.relative.grid.grid-cols-1.lg\\:grid-areas-series__body.lg\\:grid-cols-series.gap-x-4.px-4.py-2.sm\\:px-8 > div.lg\\:grid-in-content.mt-4 > div:nth-child(1) > div:nth-child(3) > div > div > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            if (element.selectFirst("> span") == null) {
                Element elementSelectFirst3 = element.selectFirst("div > div > span");
                String strText2 = elementSelectFirst3 != null ? elementSelectFirst3.text() : null;
                if (strText2 == null) {
                    chapterDataNewChapterData$default = null;
                } else {
                    Intrinsics.checkNotNull(strText2);
                    String strAttr = element.attr("href");
                    if (strAttr == null) {
                        chapterDataNewChapterData$default = null;
                    } else {
                        Intrinsics.checkNotNull(strAttr);
                        chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(readhiveProvider, strText2, strAttr, false, null, 12, null);
                    }
                }
            } else {
                chapterDataNewChapterData$default = null;
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        List listReversed = CollectionsKt.reversed(arrayList);
        ReadhiveProvider readhiveProvider2 = readhiveProvider;
        String strFixUrl = MainAPIKt.fixUrl(readhiveProvider2, str2);
        AnonymousClass2 anonymousClass2 = readhiveProvider.new AnonymousClass2(elementSelectFirst, document, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(readhiveProvider2, strText, strFixUrl, listReversed, false, anonymousClass2, anonymousClass1, 8, null);
        return objNewStreamResponse$default == obj ? obj : objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.ReadhiveProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: ReadhiveProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.ReadhiveProvider$load$2", f = "ReadhiveProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        final /* synthetic */ Element $infoDiv;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Element element, Document document, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$infoDiv = element;
            this.$document = document;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = ReadhiveProvider.this.new AnonymousClass2(this.$infoDiv, this.$document, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            String strText;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            ReadhiveProvider readhiveProvider = ReadhiveProvider.this;
            Element elementSelectFirst = this.$infoDiv.selectFirst("img.object-cover");
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(readhiveProvider, elementSelectFirst != null ? elementSelectFirst.attr("src") : null));
            Elements elementsSelect = this.$document.select("section.relative.grid.grid-cols-1.lg\\:grid-areas-series__body.lg\\:grid-cols-series.gap-x-4.px-4.py-2.sm\\:px-8 div.mb-4 > p");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            streamResponse.setSynopsis(CollectionsKt.joinToString$default(elementsSelect, "\n", null, null, 0, null, new Function1<Element, CharSequence>() { // from class: com.lagradost.quicknovel.providers.ReadhiveProvider.load.2.1
                @Override // kotlin.jvm.functions.Function1
                public final CharSequence invoke(Element element) {
                    String strText2 = element.text();
                    Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                    return strText2;
                }
            }, 30, null));
            Element elementSelectFirst2 = this.$infoDiv.selectFirst("span.leading-7");
            if (elementSelectFirst2 == null || (strText = elementSelectFirst2.text()) == null) {
                strText = "";
            }
            streamResponse.setAuthor(strText);
            Elements elementsSelect2 = this.$infoDiv.select("section.relative.grid.grid-cols-1.lg\\:grid-areas-series__body.lg\\:grid-cols-series.gap-x-4.px-4.py-2.sm\\:px-8 > div.lg\\:grid-in-info > div > a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
            ArrayList arrayList = new ArrayList();
            Iterator<Element> it = elementsSelect2.iterator();
            while (it.hasNext()) {
                String strText2 = it.next().text();
                Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
                String string = StringsKt.trim((CharSequence) strText2).toString();
                if (string.length() <= 0) {
                    string = null;
                }
                if (string != null) {
                    arrayList.add(string);
                }
            }
            streamResponse.setTags(arrayList);
            streamResponse.setRelated(ReadhiveProvider.this.getRelated(this.$document));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<SearchResponse> getRelated(Document dc) {
        Elements elementsSelect = dc.select("div.swiper > div.swiper-wrapper > div.swiper-slide");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (final Element element : elementsSelect) {
            Element elementSelectFirst = element.selectFirst("a");
            SearchResponse searchResponseNewSearchResponse$default = null;
            String strAttr = elementSelectFirst != null ? elementSelectFirst.attr("href") : null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                Element elementSelectFirst2 = element.selectFirst("h6");
                String strText = elementSelectFirst2 != null ? elementSelectFirst2.text() : null;
                if (strText != null) {
                    Intrinsics.checkNotNull(strText);
                    searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(this, strText, strAttr, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.ReadhiveProvider$getRelated$1$1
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
                            ReadhiveProvider readhiveProvider = this.this$0;
                            Element elementSelectFirst3 = element.selectFirst("img");
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(readhiveProvider, elementSelectFirst3 != null ? elementSelectFirst3.attr("src") : null));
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
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01711 c01711;
        if (continuation instanceof C01711) {
            c01711 = (C01711) continuation;
            if ((c01711.label & Integer.MIN_VALUE) != 0) {
                c01711.label -= Integer.MIN_VALUE;
            } else {
                c01711 = new C01711(continuation);
            }
        } else {
            c01711 = new C01711(continuation);
        }
        Object obj = c01711.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01711.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.baseHeaders;
            c01711.label = 1;
            Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, c01711, 4092, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("main > div.justify-center.flex-grow.mx-auto.prose.md\\:max-w-4xl.lg\\:relative");
        if (elementSelectFirst == null) {
            return null;
        }
        return elementSelectFirst.html();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01731 c01731;
        final ReadhiveProvider readhiveProvider;
        if (continuation instanceof C01731) {
            c01731 = (C01731) continuation;
            if ((c01731.label & Integer.MIN_VALUE) != 0) {
                c01731.label -= Integer.MIN_VALUE;
            } else {
                c01731 = new C01731(continuation);
            }
        } else {
            c01731 = new C01731(continuation);
        }
        Object objPost$default = c01731.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01731.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objPost$default);
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = getMainUrl() + "/ajax";
            Map mapMapOf = MapsKt.mapOf(TuplesKt.to("query", str), TuplesKt.to("action", "search"));
            Map<String, String> map = this.baseHeaders;
            c01731.L$0 = this;
            c01731.label = 1;
            objPost$default = Requests.post$default(app, str2, map, null, null, null, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c01731, 65500, null);
            if (objPost$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            readhiveProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            readhiveProvider = (ReadhiveProvider) c01731.L$0;
            ResultKt.throwOnFailure(objPost$default);
        }
        List<SearchItem> data = ((Root) mapper.readValue(((NiceResponse) objPost$default).getText(), Root.class)).getData();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(data, 10));
        for (final SearchItem searchItem : data) {
            arrayList.add(MainAPIKt.newSearchResponse$default(readhiveProvider, searchItem.getTitle(), StringsKt.replace$default(searchItem.getUrl(), "\\", "", false, 4, (Object) null), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.ReadhiveProvider$search$2$1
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
                    newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, StringsKt.replace$default(searchItem.getThumb(), "\\", "", false, 4, (Object) null)));
                }
            }, 4, null));
        }
        return arrayList;
    }

    /* JADX INFO: compiled from: ReadhiveProvider.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u001f\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u000e\b\u0001\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0002\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J#\u0010\u000e\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\u000e\b\u0003\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00032\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/ReadhiveProvider$Root;", "", "success", "", "data", "", "Lcom/lagradost/quicknovel/providers/ReadhiveProvider$SearchItem;", "(ZLjava/util/List;)V", "getData", "()Ljava/util/List;", "getSuccess", "()Z", "component1", "component2", "copy", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class Root {
        private final List<SearchItem> data;
        private final boolean success;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ Root copy$default(Root root, boolean z, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                z = root.success;
            }
            if ((i & 2) != 0) {
                list = root.data;
            }
            return root.copy(z, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final boolean getSuccess() {
            return this.success;
        }

        public final List<SearchItem> component2() {
            return this.data;
        }

        public final Root copy(@JsonProperty("success") boolean success, @JsonProperty("data") List<SearchItem> data) {
            Intrinsics.checkNotNullParameter(data, "data");
            return new Root(success, data);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Root)) {
                return false;
            }
            Root root = (Root) other;
            return this.success == root.success && Intrinsics.areEqual(this.data, root.data);
        }

        public int hashCode() {
            return (Boolean.hashCode(this.success) * 31) + this.data.hashCode();
        }

        public String toString() {
            return "Root(success=" + this.success + ", data=" + this.data + ")";
        }

        public Root(@JsonProperty("success") boolean z, @JsonProperty("data") List<SearchItem> data) {
            Intrinsics.checkNotNullParameter(data, "data");
            this.success = z;
            this.data = data;
        }

        public final boolean getSuccess() {
            return this.success;
        }

        public final List<SearchItem> getData() {
            return this.data;
        }
    }

    /* JADX INFO: compiled from: ReadhiveProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B#\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J'\u0010\u000e\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00032\b\b\u0003\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/ReadhiveProvider$SearchItem;", "", "title", "", "thumb", "url", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getThumb", "()Ljava/lang/String;", "getTitle", "getUrl", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class SearchItem {
        private final String thumb;
        private final String title;
        private final String url;

        public static /* synthetic */ SearchItem copy$default(SearchItem searchItem, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = searchItem.title;
            }
            if ((i & 2) != 0) {
                str2 = searchItem.thumb;
            }
            if ((i & 4) != 0) {
                str3 = searchItem.url;
            }
            return searchItem.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getThumb() {
            return this.thumb;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        public final SearchItem copy(@JsonProperty("title") String title, @JsonProperty("thumb") String thumb, @JsonProperty("url") String url) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(thumb, "thumb");
            Intrinsics.checkNotNullParameter(url, "url");
            return new SearchItem(title, thumb, url);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SearchItem)) {
                return false;
            }
            SearchItem searchItem = (SearchItem) other;
            return Intrinsics.areEqual(this.title, searchItem.title) && Intrinsics.areEqual(this.thumb, searchItem.thumb) && Intrinsics.areEqual(this.url, searchItem.url);
        }

        public int hashCode() {
            return (((this.title.hashCode() * 31) + this.thumb.hashCode()) * 31) + this.url.hashCode();
        }

        public String toString() {
            return "SearchItem(title=" + this.title + ", thumb=" + this.thumb + ", url=" + this.url + ")";
        }

        public SearchItem(@JsonProperty("title") String title, @JsonProperty("thumb") String thumb, @JsonProperty("url") String url) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(thumb, "thumb");
            Intrinsics.checkNotNullParameter(url, "url");
            this.title = title;
            this.thumb = thumb;
            this.url = url;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getThumb() {
            return this.thumb;
        }

        public final String getUrl() {
            return this.url;
        }
    }
}
