package com.lagradost.quicknovel.providers;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Base64;
import android.util.Log;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.core.util.Separators;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.JsonNodeFactory;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.BaseApplication;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.LoadResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.ReleaseStatus;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.StreamResponse;
import com.lagradost.quicknovel.common.R;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Triple;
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
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.sequences.SequencesKt;
import kotlin.text.CharsKt;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import org.json.HTTP;
import org.jsoup.Jsoup;
import org.jsoup.helper.HttpConnection;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.parser.Parser;

/* JADX INFO: compiled from: TomatoMTLProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u008c\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0013\u0018\u0000 k2\u00020\u0001:\u0005klmnoB\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010*\u001a\u00020\u00042\b\u0010+\u001a\u0004\u0018\u00010\u0004H\u0002J\u0010\u0010,\u001a\u00020\u00042\u0006\u0010-\u001a\u00020\u0004H\u0002J\u0018\u0010.\u001a\u00020\u00042\u0006\u0010/\u001a\u00020\u00042\u0006\u00100\u001a\u00020\u0004H\u0002J\u0016\u00101\u001a\u0002022\u0006\u00103\u001a\u00020\u0004H\u0082@¢\u0006\u0002\u00104J\u0016\u00105\u001a\u0002022\u0006\u00103\u001a\u00020\u0004H\u0082@¢\u0006\u0002\u00104J\u0010\u00106\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0014\u00108\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0007H\u0002J\b\u00109\u001a\u00020\u0004H\u0002J\n\u0010:\u001a\u0004\u0018\u00010;H\u0002J\u000e\u0010<\u001a\b\u0012\u0004\u0012\u00020=0\u001bH\u0002J\b\u0010>\u001a\u00020\u0004H\u0002J\u0010\u0010?\u001a\u00020\u00042\u0006\u0010@\u001a\u00020\u0004H\u0002J\u0010\u0010A\u001a\u00020\u00042\u0006\u00103\u001a\u00020\u0004H\u0002J\u0018\u0010B\u001a\u0004\u0018\u00010C2\u0006\u00103\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u00104J\u0018\u0010D\u001a\u0004\u0018\u00010\u00042\u0006\u00103\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u00104J4\u0010E\u001a\u00020F2\u0006\u0010G\u001a\u00020\u00122\b\u0010H\u001a\u0004\u0018\u00010\u00042\b\u0010I\u001a\u0004\u0018\u00010\u00042\b\u0010J\u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u0010KJ\u0010\u0010L\u001a\u00020\u000e2\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010M\u001a\u00020N2\u0006\u0010O\u001a\u00020\u0004H\u0002J\u0010\u0010P\u001a\u00020N2\u0006\u0010Q\u001a\u00020RH\u0002J\u0010\u0010S\u001a\u00020N2\u0006\u0010T\u001a\u00020\u0004H\u0002J\b\u0010U\u001a\u00020VH\u0002J\u0018\u0010W\u001a\u00020\u00042\u0006\u0010X\u001a\u00020\u00042\u0006\u0010Y\u001a\u00020\u0004H\u0002J\u0010\u0010Z\u001a\u00020\u00042\u0006\u0010[\u001a\u00020\u0004H\u0002J\u001c\u0010\\\u001a\b\u0012\u0004\u0012\u00020]0\u001b2\u0006\u0010^\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u00104J\u0010\u0010_\u001a\u00020\u00042\u0006\u0010`\u001a\u00020\u0004H\u0002J\u0018\u0010a\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u00042\u0006\u0010b\u001a\u00020\u0004H\u0002J\u0010\u0010c\u001a\u00020\u00042\u0006\u0010-\u001a\u00020\u0004H\u0002J\u001c\u0010d\u001a\b\u0012\u0004\u0012\u00020\u00040\u001b2\f\u0010e\u001a\b\u0012\u0004\u0012\u00020\u00040\u001bH\u0002J\u0010\u0010f\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010g\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010h\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010i\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010j\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\u00020\t8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\n\u0010\u000bR\u000e\u0010\f\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0096\u0004¢\u0006\n\n\u0002\u0010\u0015\u001a\u0004\b\u0013\u0010\u0014R\u0014\u0010\u0016\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R\u0014\u0010\u0018\u001a\u00020\u0012X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0014R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001c0\u001bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u0014\u0010\u001f\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b \u0010!R\u0016\u0010\"\u001a\n $*\u0004\u0018\u00010#0#X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010%\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b&\u0010!R&\u0010'\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001c0\u001bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b(\u0010\u001eR\u000e\u0010)\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000¨\u0006p"}, d2 = {"Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "SOURCES_CACHE_KEY", "", "apiBase", "baseHeaders", "", "client", "Lokhttp3/OkHttpClient;", "getClient", "()Lokhttp3/OkHttpClient;", "gardenApiBase", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "iconFullScreen", "getIconFullScreen", "iconId", "getIconId", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "name", "getName", "orderBys", "getOrderBys", "unlockCode", "cleanHtml", "text", "cleanTitle", "title", "decryptContent", "ivBase64", "encryptedBase64", "fetchGardenMangaDetails", "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchRegularMangaDetails", "formatContent", "content", "getHeaders", "getLongcatApiKey", "getSharedPrefs", "Landroid/content/SharedPreferences;", "getSourceItems", "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;", "getTranslationMode", "hexToString", "hex", "linkCover", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "needsTranslation", "parseCategoriesV1bResponse", "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;", "responseBody", "parseSearchResponse", "jsonResult", "Lcom/fasterxml/jackson/databind/JsonNode;", "parseStatsResponse", "body", "refreshSources", "", "resolveGardenSource", "source", "novelUrl", "sanitizeChapterContent", "raw", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "stringToHex", "str", "translateContent", "mode", "translateSingleTitle", "translateTitles", "titles", "translateWithBing", "translateWithGoogle", "translateWithGoogle2", "translateWithLongcat", "translateWithYandex", "Companion", "MangasPage", "SimpleChapter", "SimpleManga", "SourceItem", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class TomatoMTLProvider extends MainAPI {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final OkHttpClient client = new OkHttpClient();
    private final Integer iconBackgroundId;
    private final List<Pair<String, String>> mainCategories;
    private final List<Pair<String, String>> orderBys;
    private final String name = "TomatoMTL";
    private final String mainUrl = "https://tomatomtl.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_tomatomtl;
    private final boolean iconFullScreen = true;
    private final String apiBase = "https://tomato-api.tomatomtl.com";
    private final String gardenApiBase = "https://tomato-garden-api.tomatomtl.com/api";
    private final String unlockCode = "65237366656177646a7671646b65313736383537393230302356523111774562";
    private final String SOURCES_CACHE_KEY = "sourcesCache";
    private final Map<String, String> baseHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"), TuplesKt.to("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8"), TuplesKt.to("Accept-Language", "en-US,en;q=0.9"));
    private final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.TomatoMTLProvider$fetchGardenMangaDetails$1, reason: invalid class name */
    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.TomatoMTLProvider", f = "TomatoMTLProvider.kt", i = {0, 0, 0, 0}, l = {799}, m = "fetchGardenMangaDetails", n = {"this", "manga", "novelUrl", "source"}, s = {"L$0", "L$1", "L$2", "L$3"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TomatoMTLProvider.this.fetchGardenMangaDetails(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.TomatoMTLProvider$fetchRegularMangaDetails$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.TomatoMTLProvider", f = "TomatoMTLProvider.kt", i = {0, 0}, l = {871}, m = "fetchRegularMangaDetails", n = {"this", "manga"}, s = {"L$0", "L$1"})
    static final class C02031 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02031(Continuation<? super C02031> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TomatoMTLProvider.this.fetchRegularMangaDetails(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.TomatoMTLProvider", f = "TomatoMTLProvider.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3}, l = {888, 890, 904, 960, 1032}, m = "load", n = {"this", "url", "path", "isGarden", "this", "url", "path", "isGarden", "this", "url", "manga", "chaptersList", "hexId", "source", "this", "url", "manga", "chaptersList", "bookId"}, s = {"L$0", "L$1", "L$2", "Z$0", "L$0", "L$1", "L$2", "Z$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4"})
    static final class C02041 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C02041(Continuation<? super C02041> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TomatoMTLProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.TomatoMTLProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.TomatoMTLProvider", f = "TomatoMTLProvider.kt", i = {0, 1}, l = {1061, 1082}, m = "loadHtml", n = {"this", "this"}, s = {"L$0", "L$0"})
    static final class C02051 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02051(Continuation<? super C02051> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TomatoMTLProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.TomatoMTLProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.TomatoMTLProvider", f = "TomatoMTLProvider.kt", i = {0, 0}, l = {771}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C02061 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02061(Continuation<? super C02061> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TomatoMTLProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.TomatoMTLProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.TomatoMTLProvider", f = "TomatoMTLProvider.kt", i = {0}, l = {733}, m = "search", n = {"this"}, s = {"L$0"})
    static final class C02071 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C02071(Continuation<? super C02071> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TomatoMTLProvider.this.search(null, this);
        }
    }

    public TomatoMTLProvider() {
        List<Pair> categories = INSTANCE.getCategories();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(categories, 10));
        for (Pair pair : categories) {
            arrayList.add(new Pair(pair.getSecond(), pair.getFirst()));
        }
        this.mainCategories = arrayList;
        this.orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Default", "sort_default"), TuplesKt.to("New Books", "sort_new_book"), TuplesKt.to("High Rating", "sort_score"), TuplesKt.to("Word Count", "sort_word_number")});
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

    private final OkHttpClient getClient() {
        return client;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getMainCategories() {
        return this.mainCategories;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public List<Pair<String, String>> getOrderBys() {
        return this.orderBys;
    }

    private final SharedPreferences getSharedPrefs() {
        Context context = BaseApplication.getContext();
        if (context != null) {
            return context.getSharedPreferences("source_tomatomtl", 0);
        }
        return null;
    }

    private final String getTranslationMode() {
        SharedPreferences sharedPrefs = getSharedPrefs();
        String string = sharedPrefs != null ? sharedPrefs.getString("translationMode", "bing") : null;
        return string == null ? "bing" : string;
    }

    private final String getLongcatApiKey() {
        SharedPreferences sharedPrefs = getSharedPrefs();
        String string = sharedPrefs != null ? sharedPrefs.getString("longcatApiKey", "ak_23m7QG2Hh2lb1jD4053bV6Qf4NF7c") : null;
        return string == null ? "ak_23m7QG2Hh2lb1jD4053bV6Qf4NF7c" : string;
    }

    private final String cleanTitle(String title) {
        SharedPreferences sharedPrefs = getSharedPrefs();
        if (sharedPrefs != null ? sharedPrefs.getBoolean("stripTitleId", true) : true) {
            return new Regex("\\s+\\(\\d+\\)$").replace(title, "");
        }
        return title;
    }

    private final Map<String, String> getHeaders() {
        return MapsKt.plus(this.baseHeaders, MapsKt.mapOf(TuplesKt.to("Cookie", "machine_translation=" + getTranslationMode() + "; translator_button=en")));
    }

    private final String decryptContent(String ivBase64, String encryptedBase64) {
        try {
            byte[] bArrDecode = Base64.decode(this.unlockCode, 0);
            Intrinsics.checkNotNullExpressionValue(bArrDecode, "decode(...)");
            byte[] bArrCopyOf = Arrays.copyOf(bArrDecode, 16);
            Intrinsics.checkNotNullExpressionValue(bArrCopyOf, "copyOf(...)");
            byte[] bArrDecode2 = Base64.decode(ivBase64, 0);
            byte[] bArrDecode3 = Base64.decode(encryptedBase64, 0);
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
            cipher.init(2, new SecretKeySpec(bArrCopyOf, "AES"), new IvParameterSpec(bArrDecode2));
            byte[] bArrDoFinal = cipher.doFinal(bArrDecode3);
            Intrinsics.checkNotNull(bArrDoFinal);
            return new String(bArrDoFinal, Charsets.UTF_8);
        } catch (Exception e) {
            Log.e("TomatoMTL", "Decryption error: " + e.getMessage());
            return "";
        }
    }

    private final String hexToString(String hex) {
        try {
            List<String> listChunked = StringsKt.chunked(hex, 2);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listChunked, 10));
            Iterator<T> it = listChunked.iterator();
            while (it.hasNext()) {
                arrayList.add(Character.valueOf((char) Integer.parseInt((String) it.next(), CharsKt.checkRadix(16))));
            }
            return CollectionsKt.joinToString$default(arrayList, "", null, null, 0, null, null, 62, null);
        } catch (Exception unused) {
            return "";
        }
    }

    private final String stringToHex(String str) {
        byte[] bytes = str.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        return ArraysKt.joinToString$default(bytes, (CharSequence) "", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) new Function1<Byte, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider.stringToHex.1
            public final CharSequence invoke(byte b) {
                String str2 = String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b)}, 1));
                Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
                return str2;
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ CharSequence invoke(Byte b) {
                return invoke(b.byteValue());
            }
        }, 30, (Object) null);
    }

    private final String cleanHtml(String text) {
        String str = text;
        if (str == null || StringsKt.isBlank(str)) {
            return "";
        }
        return StringsKt.trim((CharSequence) new Regex("<br\\s*/?>", RegexOption.IGNORE_CASE).replace(new Regex("</?a[^>]*>", RegexOption.IGNORE_CASE).replace(new Regex("</?div[^>]*>", RegexOption.IGNORE_CASE).replace(new Regex("</?p[^>]*>", RegexOption.IGNORE_CASE).replace(new Regex("</?span[^>]*>", RegexOption.IGNORE_CASE).replace(str, ""), ""), ""), ""), "\n")).toString();
    }

    private final boolean needsTranslation(String content) {
        return ((double) SequencesKt.count(Regex.findAll$default(new Regex("[\\u4e00-\\u9fff]"), content, 0, 2, null))) > ((double) content.length()) * 0.1d;
    }

    private final String formatContent(String content) {
        try {
            JsonNode tree = this.mapper.readTree(content);
            ArrayList arrayList = new ArrayList();
            if (tree.isArray()) {
                Intrinsics.checkNotNull(tree);
                Iterator<JsonNode> it = tree.iterator();
                while (it.hasNext()) {
                    String strAsText = it.next().asText();
                    if (strAsText != null) {
                        Intrinsics.checkNotNull(strAsText);
                        arrayList.add(strAsText);
                    }
                }
            }
            return CollectionsKt.joinToString$default(arrayList, "\n\n", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider.formatContent.2
                @Override // kotlin.jvm.functions.Function1
                public final CharSequence invoke(String it2) {
                    Intrinsics.checkNotNullParameter(it2, "it");
                    return "<p>" + it2 + "</p>";
                }
            }, 30, null);
        } catch (Exception unused) {
            List listSplit$default = StringsKt.split$default((CharSequence) content, new String[]{"\n"}, false, 0, 6, (Object) null);
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : listSplit$default) {
                if (!StringsKt.isBlank((String) obj)) {
                    arrayList2.add(obj);
                }
            }
            return CollectionsKt.joinToString$default(arrayList2, "\n", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider.formatContent.4
                @Override // kotlin.jvm.functions.Function1
                public final CharSequence invoke(String it2) {
                    Intrinsics.checkNotNullParameter(it2, "it");
                    return "<p>" + it2 + "</p>";
                }
            }, 30, null);
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private final String translateContent(String content, String mode) {
        switch (mode.hashCode()) {
            case -1249537483:
                if (mode.equals("gemini")) {
                    return translateWithGoogle(content);
                }
                break;
            case -1240244679:
                if (mode.equals("google")) {
                    return translateWithGoogle(content);
                }
                break;
            case -737882127:
                if (mode.equals("yandex")) {
                    return translateWithYandex(content);
                }
                break;
            case 3023936:
                if (mode.equals("bing")) {
                    return translateWithBing(content);
                }
                break;
            case 207120665:
                if (mode.equals("google2")) {
                    return translateWithGoogle2(content);
                }
                break;
            case 348739546:
                if (mode.equals("longcat")) {
                    return translateWithLongcat(content);
                }
                break;
        }
        return formatContent(content);
    }

    private final String translateSingleTitle(String title) {
        String str = (String) CollectionsKt.firstOrNull((List) translateTitles(CollectionsKt.listOf(title)));
        return str == null ? title : str;
    }

    private final List<String> translateTitles(List<String> titles) {
        if (titles.isEmpty()) {
            return CollectionsKt.emptyList();
        }
        Regex regex = new Regex("[\\u4e00-\\u9fff]");
        List<String> list = titles;
        if ((list instanceof Collection) && list.isEmpty()) {
            return titles;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (regex.containsMatchIn((String) it.next())) {
                try {
                    JsonNodeFactory nodeFactory = this.mapper.getNodeFactory();
                    ArrayNode arrayNode = nodeFactory.arrayNode();
                    ArrayNode arrayNode2 = nodeFactory.arrayNode();
                    ArrayNode arrayNode3 = nodeFactory.arrayNode();
                    Iterator<T> it2 = titles.iterator();
                    while (it2.hasNext()) {
                        arrayNode3.add((String) it2.next());
                    }
                    arrayNode2.add(arrayNode3);
                    arrayNode2.add("zh-CN");
                    arrayNode2.add("en");
                    arrayNode.add(arrayNode2);
                    arrayNode.add("te");
                    RequestBody.Companion companion = RequestBody.INSTANCE;
                    String strWriteValueAsString = this.mapper.writeValueAsString(arrayNode);
                    Intrinsics.checkNotNullExpressionValue(strWriteValueAsString, "writeValueAsString(...)");
                    Response responseExecute = getClient().newCall(new Request.Builder().url("https://translate-pa.googleapis.com/v1/translateHtml").post(companion.create(strWriteValueAsString, MediaType.INSTANCE.parse("application/json+protobuf"))).header(HttpConnection.CONTENT_TYPE, "application/json+protobuf").header("x-goog-api-key", "AIzaSyATBXajvzQLTDHEQbcpq0Ihe0vWDHmO520").build()).execute();
                    String strString = responseExecute.body().string();
                    if (!responseExecute.getIsSuccessful()) {
                        return titles;
                    }
                    JsonNode tree = this.mapper.readTree(strString);
                    if (!tree.isArray() || tree.size() <= 0 || !tree.get(0).isArray()) {
                        return titles;
                    }
                    JsonNode jsonNode = tree.get(0);
                    ArrayList arrayList = new ArrayList();
                    Intrinsics.checkNotNull(jsonNode);
                    Iterator<JsonNode> it3 = jsonNode.iterator();
                    while (it3.hasNext()) {
                        String strAsText = it3.next().asText();
                        if (strAsText != null) {
                            Intrinsics.checkNotNull(strAsText);
                            String strUnescapeEntities = Parser.unescapeEntities(strAsText, false);
                            Intrinsics.checkNotNullExpressionValue(strUnescapeEntities, "unescapeEntities(...)");
                            arrayList.add(strUnescapeEntities);
                        }
                    }
                    return arrayList;
                } catch (Exception unused) {
                    return titles;
                }
            }
        }
        return titles;
    }

    private final String translateWithGoogle(String content) {
        ArrayList arrayList;
        try {
            try {
                JsonNode tree = this.mapper.readTree(content);
                arrayList = new ArrayList();
                if (tree.isArray()) {
                    Intrinsics.checkNotNull(tree);
                    Iterator<JsonNode> it = tree.iterator();
                    while (it.hasNext()) {
                        String strAsText = it.next().asText();
                        Intrinsics.checkNotNullExpressionValue(strAsText, "asText(...)");
                        arrayList.add(strAsText);
                    }
                }
            } catch (Exception unused) {
                List listSplit$default = StringsKt.split$default((CharSequence) content, new String[]{"\n"}, false, 0, 6, (Object) null);
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : listSplit$default) {
                    if (!StringsKt.isBlank((String) obj)) {
                        arrayList2.add(obj);
                    }
                }
                arrayList = arrayList2;
            }
            if (arrayList.isEmpty()) {
                return formatContent(content);
            }
            JsonNodeFactory nodeFactory = this.mapper.getNodeFactory();
            ArrayNode arrayNode = nodeFactory.arrayNode();
            ArrayNode arrayNode2 = nodeFactory.arrayNode();
            ArrayNode arrayNode3 = nodeFactory.arrayNode();
            Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                arrayNode3.add((String) it2.next());
            }
            arrayNode2.add(arrayNode3);
            arrayNode2.add("zh-CN");
            arrayNode2.add("en");
            arrayNode.add(arrayNode2);
            arrayNode.add("te");
            RequestBody.Companion companion = RequestBody.INSTANCE;
            String strWriteValueAsString = this.mapper.writeValueAsString(arrayNode);
            Intrinsics.checkNotNullExpressionValue(strWriteValueAsString, "writeValueAsString(...)");
            Response responseExecute = getClient().newCall(new Request.Builder().url("https://translate-pa.googleapis.com/v1/translateHtml").post(companion.create(strWriteValueAsString, MediaType.INSTANCE.parse("application/json+protobuf"))).header(HttpConnection.CONTENT_TYPE, "application/json+protobuf").header("x-goog-api-key", "AIzaSyATBXajvzQLTDHEQbcpq0Ihe0vWDHmO520").build()).execute();
            String strString = responseExecute.body().string();
            if (!responseExecute.getIsSuccessful()) {
                return formatContent(content);
            }
            JsonNode tree2 = this.mapper.readTree(strString);
            if (tree2.isArray() && tree2.size() > 0 && tree2.get(0).isArray()) {
                JsonNode jsonNode = tree2.get(0);
                ArrayList arrayList3 = new ArrayList();
                Intrinsics.checkNotNull(jsonNode);
                Iterator<JsonNode> it3 = jsonNode.iterator();
                while (it3.hasNext()) {
                    String strAsText2 = it3.next().asText();
                    if (strAsText2 != null) {
                        Intrinsics.checkNotNull(strAsText2);
                        arrayList3.add(cleanHtml(strAsText2));
                    }
                }
                return CollectionsKt.joinToString$default(arrayList3, "\n", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider.translateWithGoogle.2
                    @Override // kotlin.jvm.functions.Function1
                    public final CharSequence invoke(String it4) {
                        Intrinsics.checkNotNullParameter(it4, "it");
                        return "<p>" + it4 + "</p>";
                    }
                }, 30, null);
            }
            return formatContent(content);
        } catch (Exception unused2) {
            return formatContent(content);
        }
    }

    private final String translateWithGoogle2(String content) {
        String strJoinToString$default;
        List listSplit$default;
        try {
            JsonNode tree = this.mapper.readTree(content);
            ArrayList arrayList = new ArrayList();
            if (tree.isArray()) {
                Intrinsics.checkNotNull(tree);
                Iterator<JsonNode> it = tree.iterator();
                while (it.hasNext()) {
                    String strAsText = it.next().asText();
                    Intrinsics.checkNotNullExpressionValue(strAsText, "asText(...)");
                    arrayList.add(strAsText);
                }
            }
            strJoinToString$default = CollectionsKt.joinToString$default(arrayList, "\n", null, null, 0, null, null, 62, null);
        } catch (Exception unused) {
            strJoinToString$default = content;
        }
        try {
            if (StringsKt.isBlank(strJoinToString$default)) {
                return formatContent(content);
            }
            JsonNode jsonNode = this.mapper.readTree(getClient().newCall(new Request.Builder().url("https://translate.google.com/translate_a/t?client=te&format=html&v=1.0&sl=zh-CN&tl=en&query.display_language=en-US&data_types=TRANSLATION&data_types=1&key=AIzaSyDLEeFI5OtFBwYBIoK_jj5m32rZK5CkCXA&query.text=" + URLEncoder.encode(strJoinToString$default, "UTF-8")).get().build()).execute().body().string()).get("translation");
            String strAsText2 = jsonNode != null ? jsonNode.asText() : null;
            if (strAsText2 != null && (listSplit$default = StringsKt.split$default((CharSequence) strAsText2, new String[]{"\n"}, false, 0, 6, (Object) null)) != null) {
                List list = listSplit$default;
                ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
                Iterator it2 = list.iterator();
                while (it2.hasNext()) {
                    arrayList2.add(cleanHtml((String) it2.next()));
                }
                ArrayList arrayList3 = new ArrayList();
                for (Object obj : arrayList2) {
                    if (!StringsKt.isBlank((String) obj)) {
                        arrayList3.add(obj);
                    }
                }
                String strJoinToString$default2 = CollectionsKt.joinToString$default(arrayList3, "\n", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider.translateWithGoogle2.3
                    @Override // kotlin.jvm.functions.Function1
                    public final CharSequence invoke(String it3) {
                        Intrinsics.checkNotNullParameter(it3, "it");
                        return "<p>" + it3 + "</p>";
                    }
                }, 30, null);
                if (strJoinToString$default2 != null) {
                    return strJoinToString$default2;
                }
            }
            return formatContent(content);
        } catch (Exception unused2) {
            return formatContent(content);
        }
    }

    private final String translateWithLongcat(String content) {
        ArrayList arrayList;
        JsonNode jsonNode;
        JsonNode jsonNode2;
        JsonNode jsonNode3;
        try {
            try {
                JsonNode tree = this.mapper.readTree(content);
                arrayList = new ArrayList();
                if (tree.isArray()) {
                    Intrinsics.checkNotNull(tree);
                    Iterator<JsonNode> it = tree.iterator();
                    while (it.hasNext()) {
                        String strAsText = it.next().asText();
                        Intrinsics.checkNotNullExpressionValue(strAsText, "asText(...)");
                        arrayList.add(strAsText);
                    }
                }
            } catch (Exception unused) {
                List listSplit$default = StringsKt.split$default((CharSequence) content, new String[]{"\n"}, false, 0, 6, (Object) null);
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : listSplit$default) {
                    if (!StringsKt.isBlank((String) obj)) {
                        arrayList2.add(obj);
                    }
                }
                arrayList = arrayList2;
            }
            if (arrayList.isEmpty()) {
                return formatContent(content);
            }
            String str = "You are a translator. Translate the following text into English. Requirements: accurate translation, natural flow, preserve the original style. Translate names and proper nouns. Do not omit any sentence or add extra commentary. Keep line breaks, and the number of output lines must equal the number of input lines.\n\nSource:\n" + CollectionsKt.joinToString$default(arrayList, "\n", null, null, 0, null, null, 62, null);
            JsonNodeFactory nodeFactory = this.mapper.getNodeFactory();
            ObjectNode objectNode = nodeFactory.objectNode();
            objectNode.put("model", "LongCat-Flash-Chat");
            objectNode.put("temperature", 0.2d);
            ArrayNode arrayNode = nodeFactory.arrayNode();
            ObjectNode objectNode2 = nodeFactory.objectNode();
            objectNode2.put("role", "user");
            objectNode2.put("content", str);
            arrayNode.add(objectNode2);
            Unit unit = Unit.INSTANCE;
            objectNode.set("messages", arrayNode);
            RequestBody.Companion companion = RequestBody.INSTANCE;
            String strWriteValueAsString = this.mapper.writeValueAsString(objectNode);
            Intrinsics.checkNotNullExpressionValue(strWriteValueAsString, "writeValueAsString(...)");
            Response responseExecute = getClient().newCall(new Request.Builder().url("https://api.longcat.chat/openai/v1/chat/completions").post(companion.create(strWriteValueAsString, MediaType.INSTANCE.parse("application/json"))).header("Authorization", "Bearer " + getLongcatApiKey()).build()).execute();
            String strString = responseExecute.body().string();
            if (!responseExecute.getIsSuccessful()) {
                return translateWithGoogle(content);
            }
            JsonNode jsonNode4 = this.mapper.readTree(strString).get("choices");
            String strAsText2 = (jsonNode4 == null || (jsonNode = jsonNode4.get(0)) == null || (jsonNode2 = jsonNode.get("message")) == null || (jsonNode3 = jsonNode2.get("content")) == null) ? null : jsonNode3.asText();
            String str2 = strAsText2;
            if (str2 != null && !StringsKt.isBlank(str2)) {
                List listSplit$default2 = StringsKt.split$default((CharSequence) strAsText2, new String[]{"\n"}, false, 0, 6, (Object) null);
                ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default2, 10));
                Iterator it2 = listSplit$default2.iterator();
                while (it2.hasNext()) {
                    arrayList3.add(StringsKt.trim((CharSequence) cleanHtml((String) it2.next())).toString());
                }
                ArrayList arrayList4 = new ArrayList();
                for (Object obj2 : arrayList3) {
                    if (!StringsKt.isBlank((String) obj2)) {
                        arrayList4.add(obj2);
                    }
                }
                return CollectionsKt.joinToString$default(arrayList4, "\n", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider.translateWithLongcat.3
                    @Override // kotlin.jvm.functions.Function1
                    public final CharSequence invoke(String it3) {
                        Intrinsics.checkNotNullParameter(it3, "it");
                        return "<p>" + it3 + "</p>";
                    }
                }, 30, null);
            }
            return formatContent(content);
        } catch (Exception unused2) {
            return translateWithGoogle(content);
        }
    }

    private final String translateWithBing(String content) {
        String strJoinToString$default;
        List listSplit$default;
        JsonNode jsonNode;
        JsonNode jsonNode2;
        JsonNode jsonNode3;
        try {
            JsonNode tree = this.mapper.readTree(content);
            ArrayList arrayList = new ArrayList();
            if (tree.isArray()) {
                Intrinsics.checkNotNull(tree);
                Iterator<JsonNode> it = tree.iterator();
                while (it.hasNext()) {
                    String strAsText = it.next().asText();
                    Intrinsics.checkNotNullExpressionValue(strAsText, "asText(...)");
                    arrayList.add(strAsText);
                }
            }
            strJoinToString$default = CollectionsKt.joinToString$default(arrayList, "\n", null, null, 0, null, null, 62, null);
        } catch (Exception unused) {
            strJoinToString$default = content;
        }
        try {
            if (StringsKt.isBlank(strJoinToString$default)) {
                return formatContent(content);
            }
            JsonNodeFactory nodeFactory = this.mapper.getNodeFactory();
            ArrayNode arrayNode = nodeFactory.arrayNode();
            ObjectNode objectNode = nodeFactory.objectNode();
            objectNode.put("Text", strJoinToString$default);
            arrayNode.add(objectNode);
            RequestBody.Companion companion = RequestBody.INSTANCE;
            String strWriteValueAsString = this.mapper.writeValueAsString(arrayNode);
            Intrinsics.checkNotNullExpressionValue(strWriteValueAsString, "writeValueAsString(...)");
            Response responseExecute = getClient().newCall(new Request.Builder().url("https://api.cognitive.microsofttranslator.com/translate?from=&to=en&api-version=3.0&textType=html&includeSentenceLength=true").post(companion.create(strWriteValueAsString, MediaType.INSTANCE.parse("application/json"))).header(HttpConnection.CONTENT_TYPE, "application/json; charset=utf-8").build()).execute();
            String strString = responseExecute.body().string();
            if (!responseExecute.getIsSuccessful()) {
                return translateWithGoogle(content);
            }
            JsonNode tree2 = this.mapper.readTree(strString);
            if (!tree2.isArray()) {
                return translateWithGoogle(content);
            }
            JsonNode jsonNode4 = tree2.get(0);
            String strAsText2 = (jsonNode4 == null || (jsonNode = jsonNode4.get("translations")) == null || (jsonNode2 = jsonNode.get(0)) == null || (jsonNode3 = jsonNode2.get("text")) == null) ? null : jsonNode3.asText();
            if (strAsText2 != null && (listSplit$default = StringsKt.split$default((CharSequence) strAsText2, new String[]{"\n"}, false, 0, 6, (Object) null)) != null) {
                List list = listSplit$default;
                ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
                Iterator it2 = list.iterator();
                while (it2.hasNext()) {
                    arrayList2.add(cleanHtml((String) it2.next()));
                }
                ArrayList arrayList3 = new ArrayList();
                for (Object obj : arrayList2) {
                    if (!StringsKt.isBlank((String) obj)) {
                        arrayList3.add(obj);
                    }
                }
                String strJoinToString$default2 = CollectionsKt.joinToString$default(arrayList3, "\n", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider.translateWithBing.3
                    @Override // kotlin.jvm.functions.Function1
                    public final CharSequence invoke(String it3) {
                        Intrinsics.checkNotNullParameter(it3, "it");
                        return "<p>" + it3 + "</p>";
                    }
                }, 30, null);
                if (strJoinToString$default2 != null) {
                    return strJoinToString$default2;
                }
            }
            return formatContent(content);
        } catch (Exception unused2) {
            return translateWithGoogle(content);
        }
    }

    private final String translateWithYandex(String content) {
        String strJoinToString$default;
        try {
            JsonNode tree = this.mapper.readTree(content);
            ArrayList arrayList = new ArrayList();
            if (tree.isArray()) {
                Intrinsics.checkNotNull(tree);
                Iterator<JsonNode> it = tree.iterator();
                while (it.hasNext()) {
                    String strAsText = it.next().asText();
                    Intrinsics.checkNotNullExpressionValue(strAsText, "asText(...)");
                    arrayList.add(strAsText);
                }
            }
            strJoinToString$default = CollectionsKt.joinToString$default(arrayList, "\n", null, null, 0, null, null, 62, null);
        } catch (Exception unused) {
            strJoinToString$default = content;
        }
        try {
            if (StringsKt.isBlank(strJoinToString$default)) {
                return formatContent(content);
            }
            Response responseExecute = getClient().newCall(new Request.Builder().url("https://translate.yandex.net/api/v1/tr.json/translate?lang=zh-en&text=" + URLEncoder.encode(strJoinToString$default, "UTF-8") + "&format=html").get().build()).execute();
            String strString = responseExecute.body().string();
            if (!responseExecute.getIsSuccessful()) {
                return translateWithGoogle(content);
            }
            JsonNode jsonNode = this.mapper.readTree(strString).get("text");
            ArrayList arrayList2 = new ArrayList();
            if (jsonNode != null) {
                Iterator<JsonNode> it2 = jsonNode.iterator();
                while (it2.hasNext()) {
                    String strAsText2 = it2.next().asText();
                    if (strAsText2 != null) {
                        Intrinsics.checkNotNull(strAsText2);
                        arrayList2.addAll(StringsKt.split$default((CharSequence) strAsText2, new String[]{"\n"}, false, 0, 6, (Object) null));
                    }
                }
            }
            ArrayList arrayList3 = arrayList2;
            ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList3, 10));
            Iterator it3 = arrayList3.iterator();
            while (it3.hasNext()) {
                arrayList4.add(cleanHtml((String) it3.next()));
            }
            ArrayList arrayList5 = new ArrayList();
            for (Object obj : arrayList4) {
                if (!StringsKt.isBlank((String) obj)) {
                    arrayList5.add(obj);
                }
            }
            String strJoinToString$default2 = CollectionsKt.joinToString$default(arrayList5, "\n", null, null, 0, null, new Function1<String, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider.translateWithYandex.4
                @Override // kotlin.jvm.functions.Function1
                public final CharSequence invoke(String it4) {
                    Intrinsics.checkNotNullParameter(it4, "it");
                    return "<p>" + it4 + "</p>";
                }
            }, 30, null);
            return strJoinToString$default2 == null ? formatContent(content) : strJoinToString$default2;
        } catch (Exception unused2) {
            return translateWithGoogle(content);
        }
    }

    private final String linkCover(String url) {
        int iIndexOf$default;
        if (StringsKt.isBlank(url) || Intrinsics.areEqual(url, "/assets/images/noimg_1.jpg")) {
            return getMainUrl() + "/assets/images/noimg_1.jpg";
        }
        String strReplace$default = StringsKt.replace$default(url, "\\/", "/", false, 4, (Object) null);
        String str = strReplace$default;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "wsrv.nl", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "cover-img.raudo.eu.org", false, 2, (Object) null)) {
            if (StringsKt.contains$default((CharSequence) str, (CharSequence) "wsrv.nl//?url=", false, 2, (Object) null)) {
                return StringsKt.replace$default(strReplace$default, "wsrv.nl//?url=", "wsrv.nl/?url=", false, 4, (Object) null);
            }
            return StringsKt.contains$default((CharSequence) str, (CharSequence) "wsrv.nl//novel-pic/", false, 2, (Object) null) ? StringsKt.replace$default(strReplace$default, "wsrv.nl//", "wsrv.nl/?url=https://p6-novel.byteimg.com/origin/", false, 4, (Object) null) : strReplace$default;
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "tomato-proxy.cachefly.net", false, 2, (Object) null)) {
            return strReplace$default;
        }
        if ((!StringsKt.contains$default((CharSequence) str, (CharSequence) "fqnovelpic.com", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "byteimg.com", false, 2, (Object) null)) || (iIndexOf$default = StringsKt.indexOf$default((CharSequence) str, "/novel-pic/", 0, false, 6, (Object) null)) == -1) {
            return strReplace$default;
        }
        String strSubstring = strReplace$default.substring(iIndexOf$default);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return "https://wsrv.nl/?url=https://p6-novel.byteimg.com/origin" + ((String) StringsKt.split$default((CharSequence) StringsKt.split$default((CharSequence) strSubstring, new String[]{"~"}, false, 0, 6, (Object) null).get(0), new String[]{"?"}, false, 0, 6, (Object) null).get(0)) + "&w=225&h=300&fit=cover&output=webp";
    }

    private final List<SourceItem> getSourceItems() {
        String baseUrl;
        String string;
        SharedPreferences sharedPrefs = getSharedPrefs();
        List<SourceItem> list = null;
        String string2 = sharedPrefs != null ? sharedPrefs.getString(this.SOURCES_CACHE_KEY, null) : null;
        if (string2 != null) {
            try {
                ObjectMapper mapper = this.mapper;
                Intrinsics.checkNotNullExpressionValue(mapper, "mapper");
                List<SourceItem> list2 = (List) mapper.readValue(string2, new TypeReference<List<? extends SourceItem>>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$getSourceItems$$inlined$readValue$1
                });
                List<SourceItem> list3 = list2;
                if (!(list3 instanceof Collection) || !list3.isEmpty()) {
                    for (SourceItem sourceItem : list3) {
                        String regexp = sourceItem.getRegexp();
                        if ((regexp != null && !StringsKt.isBlank(regexp)) || ((baseUrl = sourceItem.getBaseUrl()) != null && !StringsKt.isBlank(baseUrl))) {
                            return list2;
                        }
                    }
                }
            } catch (Exception unused) {
            }
        }
        refreshSources();
        SharedPreferences sharedPrefs2 = getSharedPrefs();
        if (sharedPrefs2 != null && (string = sharedPrefs2.getString(this.SOURCES_CACHE_KEY, null)) != null) {
            try {
                ObjectMapper mapper2 = this.mapper;
                Intrinsics.checkNotNullExpressionValue(mapper2, "mapper");
                list = (List) mapper2.readValue(string, new TypeReference<List<? extends SourceItem>>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$getSourceItems$lambda$41$$inlined$readValue$1
                });
            } catch (Exception unused2) {
            }
            if (list != null) {
                return list;
            }
        }
        return CollectionsKt.emptyList();
    }

    private final String resolveGardenSource(String source, String novelUrl) {
        Object obj;
        Object next;
        String id;
        List<SourceItem> sourceItems = getSourceItems();
        Iterator<T> it = sourceItems.iterator();
        do {
            obj = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((SourceItem) next).getId(), source));
        if (((SourceItem) next) != null) {
            return source;
        }
        String strReplace = new Regex("/.*").replace(new Regex("https?://").replace(novelUrl, ""), "");
        for (Object obj2 : sourceItems) {
            SourceItem sourceItem = (SourceItem) obj2;
            String regexp = sourceItem.getRegexp();
            String str = regexp;
            boolean zContainsMatchIn = false;
            if (str != null && !StringsKt.isBlank(str)) {
                try {
                    zContainsMatchIn = new Regex(regexp, RegexOption.IGNORE_CASE).containsMatchIn(novelUrl);
                } catch (Exception unused) {
                }
            } else {
                String baseUrl = sourceItem.getBaseUrl();
                if (baseUrl != null && !StringsKt.isBlank(baseUrl)) {
                    if (StringsKt.contains((CharSequence) strReplace, (CharSequence) new Regex("/.*").replace(new Regex("https?://").replace(baseUrl, ""), ""), true)) {
                        zContainsMatchIn = true;
                    }
                }
            }
            if (zContainsMatchIn) {
                obj = obj2;
                break;
            }
        }
        SourceItem sourceItem2 = (SourceItem) obj;
        return (sourceItem2 == null || (id = sourceItem2.getId()) == null) ? source : id;
    }

    private final void refreshSources() {
        JsonNode jsonNode;
        SharedPreferences.Editor editorEdit;
        SharedPreferences.Editor editorPutString;
        try {
            Request.Builder builderUrl = new Request.Builder().url(this.gardenApiBase + "/sources");
            for (Map.Entry<String, String> entry : getHeaders().entrySet()) {
                builderUrl.header(entry.getKey(), entry.getValue());
            }
            JsonNode tree = this.mapper.readTree(getClient().newCall(builderUrl.get().build()).execute().body().string());
            JsonNode jsonNode2 = tree.get("iv");
            String strAsText = jsonNode2 != null ? jsonNode2.asText() : null;
            JsonNode jsonNode3 = tree.get("enc");
            String strAsText2 = jsonNode3 != null ? jsonNode3.asText() : null;
            if (strAsText == null || strAsText2 == null) {
                return;
            }
            JsonNode tree2 = this.mapper.readTree(decryptContent(strAsText, strAsText2));
            JsonNode jsonNode4 = tree2.get("success");
            if (jsonNode4 == null || !jsonNode4.asBoolean() || (jsonNode = tree2.get("data")) == null || !jsonNode.isArray()) {
                return;
            }
            ArrayList arrayList = new ArrayList();
            for (JsonNode jsonNode5 : jsonNode) {
                JsonNode jsonNode6 = jsonNode5.get("id");
                String strAsText3 = jsonNode6 != null ? jsonNode6.asText() : null;
                if (strAsText3 != null) {
                    Intrinsics.checkNotNull(strAsText3);
                    JsonNode jsonNode7 = jsonNode5.get("name");
                    String strAsText4 = jsonNode7 != null ? jsonNode7.asText() : null;
                    if (strAsText4 == null) {
                        strAsText4 = strAsText3;
                    } else {
                        Intrinsics.checkNotNull(strAsText4);
                    }
                    JsonNode jsonNode8 = jsonNode5.get("base_url");
                    String strAsText5 = jsonNode8 != null ? jsonNode8.asText() : null;
                    String str = "";
                    if (strAsText5 == null) {
                        strAsText5 = "";
                    } else {
                        Intrinsics.checkNotNull(strAsText5);
                    }
                    JsonNode jsonNode9 = jsonNode5.get("regexp");
                    String strAsText6 = jsonNode9 != null ? jsonNode9.asText() : null;
                    if (strAsText6 != null) {
                        Intrinsics.checkNotNull(strAsText6);
                        str = strAsText6;
                    }
                    arrayList.add(new SourceItem(strAsText3, strAsText4, strAsText5, str));
                }
            }
            SharedPreferences sharedPrefs = getSharedPrefs();
            if (sharedPrefs == null || (editorEdit = sharedPrefs.edit()) == null || (editorPutString = editorEdit.putString(this.SOURCES_CACHE_KEY, this.mapper.writeValueAsString(arrayList))) == null) {
                return;
            }
            editorPutString.apply();
        } catch (Exception unused) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:37:0x009d A[PHI: r12
      0x009d: PHI (r12v20 java.lang.String) = (r12v6 java.lang.String), (r12v21 java.lang.String) binds: [B:42:0x00ad, B:35:0x009a] A[DONT_GENERATE, DONT_INLINE]] */
    private final MangasPage parseStatsResponse(String body) throws JsonProcessingException {
        String str;
        String str2;
        String strAsText;
        String strAsText2;
        JsonNode tree = this.mapper.readTree(body);
        JsonNode jsonNode = tree.get("success");
        String strAsText3 = jsonNode != null ? jsonNode.asText() : null;
        int i = 0;
        if (!Intrinsics.areEqual(strAsText3, "true") && (strAsText3 == null || !Boolean.parseBoolean(strAsText3))) {
            return new MangasPage(CollectionsKt.emptyList(), false);
        }
        JsonNode jsonNode2 = tree.get("items");
        if (jsonNode2 == null) {
            return new MangasPage(CollectionsKt.emptyList(), false);
        }
        JsonNode jsonNode3 = tree.get("has_more");
        boolean zAsBoolean = jsonNode3 != null ? jsonNode3.asBoolean() : false;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        Iterator<JsonNode> it = jsonNode2.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            JsonNode next = it.next();
            try {
                JsonNode jsonNode4 = next.get("book_id");
                String strAsText4 = jsonNode4 != null ? jsonNode4.asText() : null;
                if (strAsText4 != null) {
                    Intrinsics.checkNotNull(strAsText4);
                    JsonNode jsonNode5 = next.get("name_raw");
                    if (jsonNode5 == null || (strAsText = jsonNode5.asText()) == null) {
                        JsonNode jsonNode6 = next.get("book_name");
                        String strAsText5 = jsonNode6 != null ? jsonNode6.asText() : null;
                        str = strAsText5 != null ? strAsText5 : "Unknown";
                    }
                    arrayList.add(cleanHtml(str));
                    if (StringsKt.startsWith$default(strAsText4, "garden:", false, 2, (Object) null)) {
                        List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(strAsText4, (CharSequence) "garden:"), new String[]{":"}, false, 2, 2, (Object) null);
                        str2 = "/garden/" + ((String) listSplit$default.get(0)) + "/" + ((String) listSplit$default.get(1));
                    } else {
                        str2 = "/book/" + strAsText4;
                    }
                    JsonNode jsonNode7 = next.get("cover_raw");
                    if (jsonNode7 == null || (strAsText = jsonNode7.asText()) == null) {
                        JsonNode jsonNode8 = next.get("thumb_url");
                        strAsText = jsonNode8 != null ? jsonNode8.asText() : null;
                    }
                    JsonNode jsonNode9 = next.get("author_raw");
                    if (jsonNode9 == null || (strAsText2 = jsonNode9.asText()) == null) {
                        JsonNode jsonNode10 = next.get("author");
                        strAsText2 = jsonNode10 != null ? jsonNode10.asText() : null;
                    }
                    arrayList2.add(new Triple(str2, strAsText, strAsText2));
                }
            } catch (Exception unused) {
            }
        }
        List<String> listTranslateTitles = translateTitles(arrayList);
        ArrayList arrayList3 = arrayList2;
        ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList3, 10));
        for (Object obj : arrayList3) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Triple triple = (Triple) obj;
            String str3 = (String) triple.component1();
            String str4 = (String) triple.component2();
            String str5 = (String) triple.component3();
            SimpleManga simpleManga = new SimpleManga();
            simpleManga.setUrl(str3);
            String str6 = (String) CollectionsKt.getOrNull(listTranslateTitles, i);
            if (str6 == null && (str6 = (String) CollectionsKt.getOrNull(arrayList, i)) == null) {
                str6 = "Unknown";
            }
            simpleManga.setTitle(cleanTitle(str6));
            simpleManga.setThumbnail_url(str4);
            simpleManga.setAuthor(str5);
            arrayList4.add(simpleManga);
            i = i2;
        }
        return new MangasPage(arrayList4, zAsBoolean);
    }

    private final MangasPage parseCategoriesV1bResponse(String responseBody) {
        String strLinkCover;
        String strAsText;
        try {
            JsonNode tree = this.mapper.readTree(responseBody);
            JsonNode jsonNode = tree.get("success");
            if (!(jsonNode != null ? jsonNode.asBoolean() : false)) {
                return new MangasPage(CollectionsKt.emptyList(), false);
            }
            JsonNode jsonNode2 = tree.get("books");
            if (jsonNode2 == null) {
                return new MangasPage(CollectionsKt.emptyList(), false);
            }
            JsonNode jsonNode3 = tree.get("has_more");
            boolean zAsBoolean = jsonNode3 != null ? jsonNode3.asBoolean() : false;
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            Iterator<JsonNode> it = jsonNode2.iterator();
            while (true) {
                String str = "Unknown";
                if (!it.hasNext()) {
                    break;
                }
                JsonNode next = it.next();
                try {
                    JsonNode jsonNode4 = next.get("book_id");
                    String strAsText2 = jsonNode4 != null ? jsonNode4.asText() : null;
                    if (strAsText2 != null) {
                        Intrinsics.checkNotNull(strAsText2);
                        JsonNode jsonNode5 = next.get("book_name");
                        String strAsText3 = jsonNode5 != null ? jsonNode5.asText() : null;
                        if (strAsText3 != null) {
                            Intrinsics.checkNotNull(strAsText3);
                            str = strAsText3;
                        }
                        arrayList.add(cleanHtml(str));
                        JsonNode jsonNode6 = next.get("thumb_url");
                        if (jsonNode6 == null || (strAsText = jsonNode6.asText()) == null) {
                            strLinkCover = null;
                        } else {
                            Intrinsics.checkNotNull(strAsText);
                            strLinkCover = linkCover(strAsText);
                        }
                        JsonNode jsonNode7 = next.get("author");
                        arrayList2.add(new Triple("/book/" + strAsText2, strLinkCover, jsonNode7 != null ? jsonNode7.asText() : null));
                    }
                } catch (Exception unused) {
                }
            }
            List<String> listTranslateTitles = translateTitles(arrayList);
            ArrayList arrayList3 = arrayList2;
            ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList3, 10));
            int i = 0;
            for (Object obj : arrayList3) {
                int i2 = i + 1;
                if (i < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                Triple triple = (Triple) obj;
                String str2 = (String) triple.component1();
                String str3 = (String) triple.component2();
                String str4 = (String) triple.component3();
                SimpleManga simpleManga = new SimpleManga();
                simpleManga.setUrl(str2);
                String str5 = (String) CollectionsKt.getOrNull(listTranslateTitles, i);
                if (str5 == null && (str5 = (String) CollectionsKt.getOrNull(arrayList, i)) == null) {
                    str5 = "Unknown";
                }
                simpleManga.setTitle(cleanTitle(str5));
                simpleManga.setThumbnail_url(str3);
                simpleManga.setAuthor(str4);
                arrayList4.add(simpleManga);
                i = i2;
            }
            return new MangasPage(arrayList4, zAsBoolean);
        } catch (Exception unused2) {
            return new MangasPage(CollectionsKt.emptyList(), false);
        }
    }

    private final MangasPage parseSearchResponse(JsonNode jsonResult) {
        String str;
        String strLinkCover;
        String strAsText;
        JsonNode jsonNode = jsonResult.get("search_tabs");
        int i = 0;
        if (jsonNode == null || !jsonNode.isArray() || jsonNode.size() == 0) {
            return new MangasPage(CollectionsKt.emptyList(), false);
        }
        JsonNode jsonNode2 = jsonNode.get(0);
        JsonNode jsonNode3 = jsonNode2.get("data");
        if (jsonNode3 == null) {
            return new MangasPage(CollectionsKt.emptyList(), false);
        }
        JsonNode jsonNode4 = jsonNode2.get("has_more");
        boolean zAsBoolean = jsonNode4 != null ? jsonNode4.asBoolean() : false;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        Iterator<JsonNode> it = jsonNode3.iterator();
        while (true) {
            String str2 = "Unknown";
            if (!it.hasNext()) {
                break;
            }
            try {
                JsonNode jsonNode5 = it.next().get("book_data");
                JsonNode jsonNode6 = jsonNode5 != null ? jsonNode5.get(0) : null;
                if (jsonNode6 != null) {
                    Intrinsics.checkNotNull(jsonNode6);
                    JsonNode jsonNode7 = jsonNode6.get("book_id");
                    String strAsText2 = jsonNode7 != null ? jsonNode7.asText() : null;
                    if (strAsText2 != null) {
                        Intrinsics.checkNotNull(strAsText2);
                        if (StringsKt.startsWith$default(strAsText2, "garden:", false, 2, (Object) null)) {
                            List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(strAsText2, (CharSequence) "garden:"), new String[]{":"}, false, 2, 2, (Object) null);
                            str = "/garden/" + ((String) listSplit$default.get(0)) + "/" + ((String) listSplit$default.get(1));
                        } else {
                            str = "/book/" + strAsText2;
                        }
                        JsonNode jsonNode8 = jsonNode6.get("book_name");
                        String strAsText3 = jsonNode8 != null ? jsonNode8.asText() : null;
                        if (strAsText3 != null) {
                            Intrinsics.checkNotNull(strAsText3);
                            str2 = strAsText3;
                        }
                        arrayList.add(cleanHtml(str2));
                        JsonNode jsonNode9 = jsonNode6.get("thumb_url");
                        if (jsonNode9 == null || (strAsText = jsonNode9.asText()) == null) {
                            strLinkCover = null;
                        } else {
                            Intrinsics.checkNotNull(strAsText);
                            strLinkCover = linkCover(strAsText);
                        }
                        JsonNode jsonNode10 = jsonNode6.get("author");
                        arrayList2.add(new Triple(str, strLinkCover, jsonNode10 != null ? jsonNode10.asText() : null));
                    }
                }
            } catch (Exception unused) {
            }
        }
        List<String> listTranslateTitles = translateTitles(arrayList);
        ArrayList arrayList3 = arrayList2;
        ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList3, 10));
        for (Object obj : arrayList3) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Triple triple = (Triple) obj;
            String str3 = (String) triple.component1();
            String str4 = (String) triple.component2();
            String str5 = (String) triple.component3();
            SimpleManga simpleManga = new SimpleManga();
            simpleManga.setUrl(str3);
            String str6 = (String) CollectionsKt.getOrNull(listTranslateTitles, i);
            if (str6 == null && (str6 = (String) CollectionsKt.getOrNull(arrayList, i)) == null) {
                str6 = "Unknown";
            }
            simpleManga.setTitle(cleanTitle(str6));
            simpleManga.setThumbnail_url(str4);
            simpleManga.setAuthor(str5);
            arrayList4.add(simpleManga);
            i = i2;
        }
        return new MangasPage(arrayList4, zAsBoolean);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C02071 c02071;
        TomatoMTLProvider tomatoMTLProvider;
        if (continuation instanceof C02071) {
            c02071 = (C02071) continuation;
            if ((c02071.label & Integer.MIN_VALUE) != 0) {
                c02071.label -= Integer.MIN_VALUE;
            } else {
                c02071 = new C02071(continuation);
            }
        } else {
            c02071 = new C02071(continuation);
        }
        Object obj = c02071.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02071.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (StringsKt.isBlank(str)) {
                return CollectionsKt.emptyList();
            }
            ObjectNode objectNodeCreateObjectNode = this.mapper.createObjectNode();
            objectNodeCreateObjectNode.put("query", str);
            objectNodeCreateObjectNode.put("offset", 0);
            RequestBody.Companion companion = RequestBody.INSTANCE;
            String strWriteValueAsString = this.mapper.writeValueAsString(objectNodeCreateObjectNode);
            Intrinsics.checkNotNullExpressionValue(strWriteValueAsString, "writeValueAsString(...)");
            RequestBody requestBodyCreate = companion.create(strWriteValueAsString, MediaType.INSTANCE.parse("application/json"));
            Requests app = MainActivity.INSTANCE.getApp();
            String str2 = getMainUrl() + "/api/search-proxy.php";
            Map<String, String> headers = getHeaders();
            c02071.L$0 = this;
            c02071.label = 1;
            Object objPost$default = Requests.post$default(app, str2, headers, null, null, null, null, null, null, requestBodyCreate, false, 0, null, 0L, null, false, null, c02071, 65276, null);
            if (objPost$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = objPost$default;
            tomatoMTLProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            tomatoMTLProvider = (TomatoMTLProvider) c02071.L$0;
            ResultKt.throwOnFailure(obj);
        }
        JsonNode tree = tomatoMTLProvider.mapper.readTree(((NiceResponse) obj).getText());
        Intrinsics.checkNotNull(tree);
        List<SimpleManga> mangas = tomatoMTLProvider.parseSearchResponse(tree).getMangas();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(mangas, 10));
        for (final SimpleManga simpleManga : mangas) {
            TomatoMTLProvider tomatoMTLProvider2 = tomatoMTLProvider;
            arrayList.add(MainAPIKt.newSearchResponse$default(tomatoMTLProvider2, simpleManga.getTitle(), MainAPIKt.fixUrl(tomatoMTLProvider2, simpleManga.getUrl()), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$search$2$1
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
                    newSearchResponse.setPosterUrl(simpleManga.getThumbnail_url());
                }
            }, 4, null));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:70:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C02061 c02061;
        String str4;
        Object obj;
        TomatoMTLProvider tomatoMTLProvider;
        String str5;
        int iHashCode;
        int iHashCode2;
        MangasPage statsResponse;
        String str6 = str;
        String str7 = str2;
        if (continuation instanceof C02061) {
            c02061 = (C02061) continuation;
            if ((c02061.label & Integer.MIN_VALUE) != 0) {
                c02061.label -= Integer.MIN_VALUE;
            } else {
                c02061 = new C02061(continuation);
            }
        } else {
            c02061 = new C02061(continuation);
        }
        Object obj2 = c02061.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02061.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj2);
            if (str6 == null || ((iHashCode2 = str.hashCode()) == 0 ? str6.equals("") : iHashCode2 == 65921 ? str6.equals("All") : iHashCode2 == 3387192 ? str6.equals("none") : !(iHashCode2 != 3392903 || !str6.equals("null")))) {
                str6 = null;
            }
            if (str7 == null || ((iHashCode = str2.hashCode()) == 0 ? str7.equals("") : iHashCode == 3387192 ? str7.equals("none") : !(iHashCode != 3392903 || !str7.equals("null")))) {
                str7 = null;
            }
            if (str6 != null) {
                int i3 = (i - 1) * 18;
                if (str7 != null) {
                    int iHashCode3 = str7.hashCode();
                    if (iHashCode3 == -780731479) {
                        str5 = "sort_new_book";
                        if (!str7.equals("sort_new_book")) {
                            str5 = "sort_default";
                        }
                    } else if (iHashCode3 == -371038031) {
                        str5 = "sort_score";
                        if (!str7.equals("sort_score")) {
                            str5 = "sort_default";
                        }
                    } else if (iHashCode3 != -300431107) {
                        str5 = "sort_default";
                    } else {
                        str5 = "sort_word_number";
                        if (!str7.equals("sort_word_number")) {
                            str5 = "sort_default";
                        }
                    }
                } else {
                    str5 = "sort_default";
                }
                str4 = getMainUrl() + "/api/categories_v1b.php?category_id=" + str6 + "&gender=1&creation_status=creation_status_default&word_count=word_num_default&sort=" + str5 + "&sub_category_id=&offset=" + i3 + "&limit=18&genre_type=0";
            } else {
                String str8 = "recent";
                if (!Intrinsics.areEqual(str7, "recent") && !Intrinsics.areEqual(str7, "new_update")) {
                    str8 = "popular";
                }
                str4 = getMainUrl() + "/api/garden-stats.php?action=" + str8 + "&period=all&page=" + i + "&page_size=20";
            }
            Requests app = MainAPIKt.getApp();
            Map<String, String> headers = getHeaders();
            c02061.L$0 = this;
            c02061.L$1 = str4;
            c02061.label = 1;
            obj = Requests.get$default(app, str4, headers, null, null, null, false, 0, null, 0L, null, false, null, c02061, 4092, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            tomatoMTLProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c02061.L$1;
            tomatoMTLProvider = (TomatoMTLProvider) c02061.L$0;
            ResultKt.throwOnFailure(obj2);
            obj = obj2;
        }
        String text = ((NiceResponse) obj).getText();
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "categories_v1b.php", false, 2, (Object) 0)) {
            statsResponse = tomatoMTLProvider.parseCategoriesV1bResponse(text);
        } else {
            statsResponse = tomatoMTLProvider.parseStatsResponse(text);
        }
        List<SimpleManga> mangas = statsResponse.getMangas();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(mangas, 10));
        for (final SimpleManga simpleManga : mangas) {
            TomatoMTLProvider tomatoMTLProvider2 = tomatoMTLProvider;
            arrayList.add(MainAPIKt.newSearchResponse$default(tomatoMTLProvider2, simpleManga.getTitle(), MainAPIKt.fixUrl(tomatoMTLProvider2, simpleManga.getUrl()), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$loadMainPage$list$1$1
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
                    newSearchResponse.setPosterUrl(simpleManga.getThumbnail_url());
                }
            }, 4, null));
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:106:0x0299 A[Catch: Exception -> 0x02a3, TryCatch #1 {Exception -> 0x02a3, blocks: (B:12:0x0049, B:25:0x0105, B:27:0x0119, B:29:0x011f, B:31:0x0127, B:35:0x0131, B:37:0x0143, B:39:0x014a, B:41:0x0152, B:43:0x015a, B:45:0x0160, B:47:0x0168, B:49:0x016e, B:51:0x0176, B:53:0x017c, B:55:0x0184, B:61:0x0198, B:63:0x01a0, B:66:0x01a8, B:69:0x01b8, B:71:0x01c0, B:73:0x01d2, B:76:0x01e0, B:77:0x01f7, B:79:0x01fe, B:81:0x0205, B:84:0x0213, B:85:0x021b, B:87:0x0257, B:90:0x0268, B:97:0x027c, B:106:0x0299, B:108:0x029e, B:100:0x0285, B:103:0x028e, B:104:0x0291, B:107:0x029c, B:57:0x018a, B:59:0x0192), top: B:116:0x0049 }] */
    /* JADX WARN: Code duplicated, block: B:107:0x029c A[Catch: Exception -> 0x02a3, TryCatch #1 {Exception -> 0x02a3, blocks: (B:12:0x0049, B:25:0x0105, B:27:0x0119, B:29:0x011f, B:31:0x0127, B:35:0x0131, B:37:0x0143, B:39:0x014a, B:41:0x0152, B:43:0x015a, B:45:0x0160, B:47:0x0168, B:49:0x016e, B:51:0x0176, B:53:0x017c, B:55:0x0184, B:61:0x0198, B:63:0x01a0, B:66:0x01a8, B:69:0x01b8, B:71:0x01c0, B:73:0x01d2, B:76:0x01e0, B:77:0x01f7, B:79:0x01fe, B:81:0x0205, B:84:0x0213, B:85:0x021b, B:87:0x0257, B:90:0x0268, B:97:0x027c, B:106:0x0299, B:108:0x029e, B:100:0x0285, B:103:0x028e, B:104:0x0291, B:107:0x029c, B:57:0x018a, B:59:0x0192), top: B:116:0x0049 }] */
    /* JADX WARN: Code duplicated, block: B:7:0x0024  */
    public final Object fetchGardenMangaDetails(String str, Continuation<? super SimpleManga> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String strResolveGardenSource;
        SimpleManga simpleManga;
        String str2;
        TomatoMTLProvider tomatoMTLProvider;
        JsonNode tree;
        JsonNode jsonNode;
        JsonNode jsonNode2;
        String strAsText;
        String strCleanTitle;
        String str3;
        String lowerCase;
        ReleaseStatus releaseStatus;
        String str4;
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
            SimpleManga simpleManga2 = new SimpleManga();
            simpleManga2.setUrl(str);
            try {
                List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.substringAfter$default(str, "/garden/", (String) null, 2, (Object) null), new String[]{"/"}, false, 0, 6, (Object) null);
                if (listSplit$default.size() < 2) {
                    return simpleManga2;
                }
                String strHexToString = hexToString((String) listSplit$default.get(1));
                strResolveGardenSource = resolveGardenSource((String) listSplit$default.get(0), strHexToString);
                String str5 = this.gardenApiBase + "/source/" + strResolveGardenSource + "/detail?url=" + URLEncoder.encode(strHexToString, "UTF-8");
                Requests app = MainAPIKt.getApp();
                Map<String, String> headers = getHeaders();
                anonymousClass1.L$0 = this;
                anonymousClass1.L$1 = simpleManga2;
                anonymousClass1.L$2 = strHexToString;
                anonymousClass1.L$3 = strResolveGardenSource;
                anonymousClass1.label = 1;
                Object obj2 = Requests.get$default(app, str5, headers, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                simpleManga = simpleManga2;
                obj = obj2;
                str2 = strHexToString;
                tomatoMTLProvider = this;
            } catch (Exception unused) {
                return simpleManga2;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            strResolveGardenSource = (String) anonymousClass1.L$3;
            str2 = (String) anonymousClass1.L$2;
            simpleManga = (SimpleManga) anonymousClass1.L$1;
            tomatoMTLProvider = (TomatoMTLProvider) anonymousClass1.L$0;
            try {
                ResultKt.throwOnFailure(obj);
            } catch (Exception unused2) {
                return simpleManga;
            }
        }
        JsonNode tree2 = tomatoMTLProvider.mapper.readTree(((NiceResponse) obj).getText());
        JsonNode jsonNode3 = tree2.get("iv");
        String strAsText2 = jsonNode3 != null ? jsonNode3.asText() : null;
        JsonNode jsonNode4 = tree2.get("enc");
        String strAsText3 = jsonNode4 != null ? jsonNode4.asText() : null;
        if (strAsText2 == null || strAsText3 == null || (jsonNode = (tree = tomatoMTLProvider.mapper.readTree(tomatoMTLProvider.decryptContent(strAsText2, strAsText3))).get("success")) == null || !jsonNode.asBoolean() || (jsonNode2 = tree.get("data")) == null) {
            return simpleManga;
        }
        JsonNode jsonNode5 = jsonNode2.get("name");
        String strAsText4 = jsonNode5 != null ? jsonNode5.asText() : null;
        JsonNode jsonNode6 = jsonNode2.get("author");
        String strAsText5 = jsonNode6 != null ? jsonNode6.asText() : null;
        JsonNode jsonNode7 = jsonNode2.get("cover");
        String strAsText6 = jsonNode7 != null ? jsonNode7.asText() : null;
        JsonNode jsonNode8 = jsonNode2.get("description");
        if (jsonNode8 == null || (strAsText = jsonNode8.asText()) == null) {
            JsonNode jsonNode9 = jsonNode2.get("intro");
            strAsText = jsonNode9 != null ? jsonNode9.asText() : null;
        }
        JsonNode jsonNode10 = jsonNode2.get(NotificationCompat.CATEGORY_STATUS);
        String strAsText7 = jsonNode10 != null ? jsonNode10.asText() : null;
        if (strAsText4 == null || (strCleanTitle = tomatoMTLProvider.cleanTitle(tomatoMTLProvider.translateSingleTitle(tomatoMTLProvider.cleanHtml(strAsText4)))) == null) {
            strCleanTitle = "Unknown";
        }
        simpleManga.setTitle(strCleanTitle);
        simpleManga.setAuthor(strAsText5);
        if (strAsText6 != null) {
            str3 = null;
            if (!StringsKt.contains$default((CharSequence) strAsText6, (CharSequence) "wsrv.nl", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) strAsText6, (CharSequence) "cover-img.raudo.eu.org", false, 2, (Object) null)) {
                strAsText6 = "https://wsrv.nl/?url=https://tomato-proxy.cachefly.net/" + tomatoMTLProvider.stringToHex(strAsText6) + "&w=225&h=300&fit=cover&output=webp";
            }
            simpleManga.setThumbnail_url(strAsText6);
        } else {
            str3 = null;
        }
        StringBuilder sb = new StringBuilder();
        if (strAsText != null) {
            String strCleanHtml = tomatoMTLProvider.cleanHtml(strAsText);
            if (tomatoMTLProvider.needsTranslation(strCleanHtml)) {
                try {
                    strCleanHtml = tomatoMTLProvider.translateSingleTitle(strCleanHtml);
                } catch (Exception unused3) {
                }
            }
            sb.append(strCleanHtml);
            sb.append("\n\n");
        }
        sb.append("----------------------------------\n");
        sb.append("Source: " + strResolveGardenSource + "\n");
        sb.append("Original URL: " + str2 + "\n");
        sb.append("----------------------------------\n");
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        simpleManga.setDescription(string);
        if (strAsText7 != null) {
            lowerCase = str4.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = str3;
        }
        if (lowerCase == null) {
            str4 = strAsText7;
            str4 = strAsText7;
            releaseStatus = ReleaseStatus.Ongoing;
        } else {
            int iHashCode = lowerCase.hashCode();
            if (iHashCode == -1402931637) {
                if (lowerCase.equals("completed")) {
                    str4 = strAsText7;
                    str4 = strAsText7;
                    releaseStatus = ReleaseStatus.Completed;
                } else {
                    str4 = strAsText7;
                    str4 = strAsText7;
                    releaseStatus = ReleaseStatus.Ongoing;
                }
            } else {
                if (iHashCode != -1318566021) {
                    if (iHashCode == -673660814 && lowerCase.equals("finished")) {
                        str4 = strAsText7;
                        str4 = strAsText7;
                        releaseStatus = ReleaseStatus.Completed;
                    } else {
                        str4 = strAsText7;
                    }
                } else if (lowerCase.equals("ongoing")) {
                    str4 = strAsText7;
                    releaseStatus = ReleaseStatus.Ongoing;
                } else {
                    str4 = strAsText7;
                }
                str4 = strAsText7;
                str4 = strAsText7;
                releaseStatus = ReleaseStatus.Ongoing;
            }
        }
        simpleManga.setStatus(releaseStatus);
        return simpleManga;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object fetchRegularMangaDetails(String str, Continuation<? super SimpleManga> continuation) throws Throwable {
        C02031 c02031;
        SimpleManga simpleManga;
        TomatoMTLProvider tomatoMTLProvider;
        String strAttr;
        if (continuation instanceof C02031) {
            c02031 = (C02031) continuation;
            if ((c02031.label & Integer.MIN_VALUE) != 0) {
                c02031.label -= Integer.MIN_VALUE;
            } else {
                c02031 = new C02031(continuation);
            }
        } else {
            c02031 = new C02031(continuation);
        }
        Object obj = c02031.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02031.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            SimpleManga simpleManga2 = new SimpleManga();
            simpleManga2.setUrl(str);
            try {
                Requests app = MainAPIKt.getApp();
                Map<String, String> headers = getHeaders();
                c02031.L$0 = this;
                c02031.L$1 = simpleManga2;
                c02031.label = 1;
                Object obj2 = Requests.get$default(app, str, headers, null, null, null, false, 0, null, 0L, null, false, null, c02031, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                simpleManga = simpleManga2;
                obj = obj2;
                tomatoMTLProvider = this;
            } catch (Exception unused) {
                return simpleManga2;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            simpleManga = (SimpleManga) c02031.L$1;
            tomatoMTLProvider = (TomatoMTLProvider) c02031.L$0;
            try {
                ResultKt.throwOnFailure(obj);
            } catch (Exception unused2) {
                return simpleManga;
            }
        }
        Document document = Jsoup.parse(((NiceResponse) obj).getText());
        Element elementSelectFirst = document.selectFirst("h1");
        String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
        if (strText == null) {
            strText = "Unknown";
        }
        simpleManga.setTitle(strText);
        Element elementSelectFirst2 = document.selectFirst(".author, [itemprop=author]");
        simpleManga.setAuthor(elementSelectFirst2 != null ? elementSelectFirst2.text() : null);
        Element elementSelectFirst3 = document.selectFirst("img.cover, img.book-cover");
        simpleManga.setThumbnail_url((elementSelectFirst3 == null || (strAttr = elementSelectFirst3.attr("src")) == null) ? null : tomatoMTLProvider.linkCover(strAttr));
        Element elementSelectFirst4 = document.selectFirst(".description, #synopsis");
        simpleManga.setDescription(elementSelectFirst4 != null ? elementSelectFirst4.text() : null);
        return simpleManga;
    }

    /* JADX WARN: Code duplicated, block: B:142:0x0422  */
    /* JADX WARN: Code duplicated, block: B:146:0x043c  */
    /* JADX WARN: Code duplicated, block: B:149:0x0451  */
    /* JADX WARN: Code duplicated, block: B:152:0x0490 A[Catch: Exception -> 0x0773, TryCatch #11 {Exception -> 0x0773, blocks: (B:150:0x0466, B:152:0x0490, B:155:0x0498), top: B:326:0x0466 }] */
    /* JADX WARN: Code duplicated, block: B:164:0x0515 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:165:0x0516  */
    /* JADX WARN: Code duplicated, block: B:168:0x0531  */
    /* JADX WARN: Code duplicated, block: B:169:0x0532 A[Catch: Exception -> 0x0757, TRY_LEAVE, TryCatch #5 {Exception -> 0x0757, blocks: (B:166:0x051f, B:194:0x058d, B:196:0x059d, B:197:0x05a5, B:199:0x05ab, B:203:0x05b6, B:217:0x05ef, B:243:0x0666, B:242:0x0658, B:221:0x05fd, B:210:0x05ce, B:169:0x0532), top: B:314:0x051f }] */
    /* JADX WARN: Code duplicated, block: B:171:0x0538  */
    /* JADX WARN: Code duplicated, block: B:174:0x0540 A[Catch: Exception -> 0x077e, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:175:0x0547  */
    /* JADX WARN: Code duplicated, block: B:178:0x0550 A[Catch: Exception -> 0x077e, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:179:0x0555  */
    /* JADX WARN: Code duplicated, block: B:181:0x0558 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:189:0x057d A[Catch: Exception -> 0x077e, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:191:0x0587 A[Catch: Exception -> 0x077e, TRY_LEAVE, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:193:0x058c  */
    /* JADX WARN: Code duplicated, block: B:196:0x059d A[Catch: Exception -> 0x0757, TryCatch #5 {Exception -> 0x0757, blocks: (B:166:0x051f, B:194:0x058d, B:196:0x059d, B:197:0x05a5, B:199:0x05ab, B:203:0x05b6, B:217:0x05ef, B:243:0x0666, B:242:0x0658, B:221:0x05fd, B:210:0x05ce, B:169:0x0532), top: B:314:0x051f }] */
    /* JADX WARN: Code duplicated, block: B:199:0x05ab A[Catch: Exception -> 0x0757, TRY_LEAVE, TryCatch #5 {Exception -> 0x0757, blocks: (B:166:0x051f, B:194:0x058d, B:196:0x059d, B:197:0x05a5, B:199:0x05ab, B:203:0x05b6, B:217:0x05ef, B:243:0x0666, B:242:0x0658, B:221:0x05fd, B:210:0x05ce, B:169:0x0532), top: B:314:0x051f }] */
    /* JADX WARN: Code duplicated, block: B:202:0x05b3 A[Catch: Exception -> 0x077e, TRY_ENTER, TRY_LEAVE, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:205:0x05c0 A[Catch: Exception -> 0x077e, TRY_ENTER, TRY_LEAVE, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:209:0x05cc  */
    /* JADX WARN: Code duplicated, block: B:212:0x05d4 A[Catch: Exception -> 0x077e, TRY_ENTER, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:213:0x05d9  */
    /* JADX WARN: Code duplicated, block: B:215:0x05dc A[Catch: Exception -> 0x077e, TRY_LEAVE, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:219:0x05f7 A[Catch: Exception -> 0x077e, TRY_ENTER, TRY_LEAVE, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:221:0x05fd A[Catch: Exception -> 0x0757, TRY_ENTER, TRY_LEAVE, TryCatch #5 {Exception -> 0x0757, blocks: (B:166:0x051f, B:194:0x058d, B:196:0x059d, B:197:0x05a5, B:199:0x05ab, B:203:0x05b6, B:217:0x05ef, B:243:0x0666, B:242:0x0658, B:221:0x05fd, B:210:0x05ce, B:169:0x0532), top: B:314:0x051f }] */
    /* JADX WARN: Code duplicated, block: B:223:0x0605 A[Catch: Exception -> 0x077e, TRY_ENTER, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:224:0x060a  */
    /* JADX WARN: Code duplicated, block: B:226:0x060d A[Catch: Exception -> 0x077e, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:228:0x0615 A[Catch: Exception -> 0x077e, TRY_LEAVE, TryCatch #12 {Exception -> 0x077e, blocks: (B:202:0x05b3, B:205:0x05c0, B:219:0x05f7, B:223:0x0605, B:226:0x060d, B:228:0x0615, B:212:0x05d4, B:215:0x05dc, B:172:0x053a, B:174:0x0540, B:176:0x054a, B:178:0x0550, B:182:0x055a, B:185:0x056c, B:187:0x0574, B:189:0x057d, B:191:0x0587), top: B:328:0x053a }] */
    /* JADX WARN: Code duplicated, block: B:230:0x061a  */
    /* JADX WARN: Code duplicated, block: B:232:0x061d  */
    /* JADX WARN: Code duplicated, block: B:233:0x062b  */
    /* JADX WARN: Code duplicated, block: B:248:0x06b8  */
    /* JADX WARN: Code duplicated, block: B:251:0x06c5 A[Catch: Exception -> 0x0754, TryCatch #9 {Exception -> 0x0754, blocks: (B:245:0x0678, B:247:0x06b3, B:249:0x06ba, B:251:0x06c5, B:253:0x06cc, B:256:0x06d6, B:257:0x06da, B:259:0x06e0, B:271:0x071d, B:272:0x0723, B:274:0x0729), top: B:322:0x0678 }] */
    /* JADX WARN: Code duplicated, block: B:253:0x06cc A[Catch: Exception -> 0x0754, TryCatch #9 {Exception -> 0x0754, blocks: (B:245:0x0678, B:247:0x06b3, B:249:0x06ba, B:251:0x06c5, B:253:0x06cc, B:256:0x06d6, B:257:0x06da, B:259:0x06e0, B:271:0x071d, B:272:0x0723, B:274:0x0729), top: B:322:0x0678 }] */
    /* JADX WARN: Code duplicated, block: B:256:0x06d6 A[Catch: Exception -> 0x0754, TryCatch #9 {Exception -> 0x0754, blocks: (B:245:0x0678, B:247:0x06b3, B:249:0x06ba, B:251:0x06c5, B:253:0x06cc, B:256:0x06d6, B:257:0x06da, B:259:0x06e0, B:271:0x071d, B:272:0x0723, B:274:0x0729), top: B:322:0x0678 }] */
    /* JADX WARN: Code duplicated, block: B:259:0x06e0 A[Catch: Exception -> 0x0754, TRY_LEAVE, TryCatch #9 {Exception -> 0x0754, blocks: (B:245:0x0678, B:247:0x06b3, B:249:0x06ba, B:251:0x06c5, B:253:0x06cc, B:256:0x06d6, B:257:0x06da, B:259:0x06e0, B:271:0x071d, B:272:0x0723, B:274:0x0729), top: B:322:0x0678 }] */
    /* JADX WARN: Code duplicated, block: B:264:0x06ff A[Catch: Exception -> 0x071d, TryCatch #15 {Exception -> 0x071d, blocks: (B:261:0x06ec, B:262:0x06f9, B:264:0x06ff, B:266:0x0707, B:267:0x070a, B:269:0x0712), top: B:334:0x06ec }] */
    /* JADX WARN: Code duplicated, block: B:266:0x0707 A[Catch: Exception -> 0x071d, TryCatch #15 {Exception -> 0x071d, blocks: (B:261:0x06ec, B:262:0x06f9, B:264:0x06ff, B:266:0x0707, B:267:0x070a, B:269:0x0712), top: B:334:0x06ec }] */
    /* JADX WARN: Code duplicated, block: B:269:0x0712 A[Catch: Exception -> 0x071d, TRY_LEAVE, TryCatch #15 {Exception -> 0x071d, blocks: (B:261:0x06ec, B:262:0x06f9, B:264:0x06ff, B:266:0x0707, B:267:0x070a, B:269:0x0712), top: B:334:0x06ec }] */
    /* JADX WARN: Code duplicated, block: B:274:0x0729 A[Catch: Exception -> 0x0754, LOOP:3: B:272:0x0723->B:274:0x0729, LOOP_END, TRY_LEAVE, TryCatch #9 {Exception -> 0x0754, blocks: (B:245:0x0678, B:247:0x06b3, B:249:0x06ba, B:251:0x06c5, B:253:0x06cc, B:256:0x06d6, B:257:0x06da, B:259:0x06e0, B:271:0x071d, B:272:0x0723, B:274:0x0729), top: B:322:0x0678 }] */
    /* JADX WARN: Code duplicated, block: B:291:0x0787 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:293:0x0789  */
    /* JADX WARN: Code duplicated, block: B:295:0x07b3 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:296:0x07b4 A[PHI: r2
      0x07b4: PHI (r2v57 java.lang.Object) = (r2v31 java.lang.Object), (r2v1 java.lang.Object) binds: [B:294:0x07b1, B:16:0x005e] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:324:0x062c A[EXC_TOP_SPLITTER, PHI: r15
      0x062c: PHI (r15v32 java.lang.String) = (r15v28 java.lang.String), (r15v30 java.lang.String), (r15v33 java.lang.String) binds: [B:225:0x060b, B:233:0x062b, B:220:0x05fb] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:334:0x06ec A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:340:0x0160 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:348:? A[LOOP:1: B:257:0x06da->B:348:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:351:0x071b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:0x0184 A[Catch: Exception -> 0x0443, TRY_LEAVE, TryCatch #18 {Exception -> 0x0443, blocks: (B:43:0x0160, B:45:0x0184), top: B:340:0x0160 }] */
    /* JADX WARN: Code duplicated, block: B:50:0x0220 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:51:0x0221  */
    /* JADX WARN: Code duplicated, block: B:54:0x023f A[Catch: Exception -> 0x044a, TRY_ENTER, TRY_LEAVE, TryCatch #2 {Exception -> 0x044a, blocks: (B:24:0x00b5, B:54:0x023f, B:59:0x024f, B:71:0x027c, B:80:0x02a6), top: B:308:0x00b5 }] */
    /* JADX WARN: Code duplicated, block: B:56:0x0246  */
    /* JADX WARN: Code duplicated, block: B:59:0x024f A[Catch: Exception -> 0x044a, TRY_ENTER, TRY_LEAVE, TryCatch #2 {Exception -> 0x044a, blocks: (B:24:0x00b5, B:54:0x023f, B:59:0x024f, B:71:0x027c, B:80:0x02a6), top: B:308:0x00b5 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x0254  */
    /* JADX WARN: Code duplicated, block: B:63:0x0257 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:89:0x02c3  */
    /* JADX WARN: Code duplicated, block: B:92:0x02cd A[Catch: Exception -> 0x0378, TRY_ENTER, TryCatch #3 {Exception -> 0x0378, blocks: (B:85:0x02b5, B:101:0x02fe, B:92:0x02cd, B:95:0x02d6), top: B:310:0x02b5 }] */
    /* JADX WARN: Code duplicated, block: B:93:0x02d2  */
    /* JADX WARN: Code duplicated, block: B:95:0x02d6 A[Catch: Exception -> 0x0378, TRY_LEAVE, TryCatch #3 {Exception -> 0x0378, blocks: (B:85:0x02b5, B:101:0x02fe, B:92:0x02cd, B:95:0x02d6), top: B:310:0x02b5 }] */
    /* JADX WARN: Code duplicated, block: B:97:0x02ec  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C02041 c02041;
        boolean zContains$default;
        TomatoMTLProvider tomatoMTLProvider;
        String str2;
        SimpleManga simpleManga;
        TomatoMTLProvider tomatoMTLProvider2;
        ArrayList arrayList;
        TomatoMTLProvider tomatoMTLProvider3;
        SimpleManga simpleManga2;
        List listSplit$default;
        List list;
        TomatoMTLProvider tomatoMTLProvider4;
        String str3;
        String strResolveGardenSource;
        int i;
        Object obj;
        String str4;
        String str5;
        String str6;
        List list2;
        TomatoMTLProvider tomatoMTLProvider5;
        int i2;
        TomatoMTLProvider tomatoMTLProvider6;
        List list3;
        String str7;
        SimpleManga simpleManga3;
        TomatoMTLProvider tomatoMTLProvider7;
        String str8;
        String str9;
        String str10;
        String str11;
        String str12;
        String str13;
        String str14;
        String str15;
        String str16;
        String str17;
        Object obj2;
        String str18;
        JsonNode jsonNode;
        String strAsText;
        JsonNode jsonNode2;
        String strAsText2;
        String str19;
        SimpleManga simpleManga4;
        JsonNode tree;
        JsonNode jsonNode3;
        String str20;
        String str21;
        String str22;
        JsonNode jsonNode4;
        String strAsText3;
        JsonNode tree2;
        JsonNode jsonNode5;
        String strAsText4;
        JsonNode jsonNode6;
        String strAsText5;
        String str23;
        JsonNode tree3;
        ArrayList<SimpleChapter> arrayList2;
        ArrayList arrayList3;
        SimpleManga simpleManga5;
        ArrayList arrayList4;
        Iterator it;
        List<String> listTranslateTitles;
        int i3;
        SimpleChapter simpleChapter;
        Iterator<JsonNode> it2;
        int i4;
        int i5;
        JsonNode jsonNode7;
        JsonNode jsonNode8;
        String str24;
        JsonNode jsonNode9;
        String strAsText6;
        String str25;
        JsonNode jsonNode10;
        JsonNode jsonNode11;
        String strAsText7;
        JsonNode jsonNode12;
        String strAsText8;
        String str26;
        Iterator<JsonNode> it3;
        String str27;
        String str28;
        String strReplace$default;
        String strAsText9;
        String str29 = str;
        if (continuation instanceof C02041) {
            c02041 = (C02041) continuation;
            if ((c02041.label & Integer.MIN_VALUE) != 0) {
                c02041.label -= Integer.MIN_VALUE;
            } else {
                c02041 = new C02041(continuation);
            }
        } else {
            c02041 = new C02041(continuation);
        }
        Object objNewStreamResponse$default = c02041.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = c02041.label;
        String str30 = "Chapter ";
        String str31 = "UTF-8";
        String str32 = "name";
        String str33 = "/garden/";
        String str34 = "title";
        String str35 = "/";
        String str36 = "/book/";
        if (i6 == 0) {
            ResultKt.throwOnFailure(objNewStreamResponse$default);
            String strSubstringAfter$default = StringsKt.substringAfter$default(str29, getMainUrl(), (String) null, 2, (Object) null);
            zContains$default = StringsKt.contains$default((CharSequence) strSubstringAfter$default, (CharSequence) "/garden/", false, 2, (Object) null);
            if (zContains$default) {
                c02041.L$0 = this;
                c02041.L$1 = str29;
                c02041.L$2 = strSubstringAfter$default;
                c02041.Z$0 = zContains$default;
                c02041.label = 1;
                Object objFetchGardenMangaDetails = fetchGardenMangaDetails(strSubstringAfter$default, c02041);
                if (objFetchGardenMangaDetails == coroutine_suspended) {
                    return coroutine_suspended;
                }
                tomatoMTLProvider = this;
                str2 = strSubstringAfter$default;
                objNewStreamResponse$default = objFetchGardenMangaDetails;
                simpleManga = (SimpleManga) objNewStreamResponse$default;
                tomatoMTLProvider2 = tomatoMTLProvider;
                arrayList = new ArrayList();
                if (zContains$default) {
                    listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(str2, (CharSequence) "/garden/"), new String[]{"/"}, false, 0, 6, (Object) null);
                    if (listSplit$default.size() >= 2) {
                        str3 = (String) listSplit$default.get(1);
                        String strHexToString = tomatoMTLProvider2.hexToString(str3);
                        strResolveGardenSource = tomatoMTLProvider2.resolveGardenSource((String) listSplit$default.get(0), strHexToString);
                        String str37 = tomatoMTLProvider2.gardenApiBase + "/source/" + strResolveGardenSource + "/chapters?url=" + URLEncoder.encode(strHexToString, "UTF-8");
                        Requests app = MainAPIKt.getApp();
                        Map<String, String> headers = tomatoMTLProvider2.getHeaders();
                        c02041.L$0 = tomatoMTLProvider2;
                        c02041.L$1 = str29;
                        c02041.L$2 = simpleManga;
                        c02041.L$3 = arrayList;
                        c02041.L$4 = str3;
                        c02041.L$5 = strResolveGardenSource;
                        c02041.label = 3;
                        i = 0;
                        obj = Requests.get$default(app, str37, headers, null, null, null, false, 0, null, 0L, null, false, null, c02041, 4092, null);
                        coroutine_suspended = coroutine_suspended;
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        tomatoMTLProvider3 = tomatoMTLProvider2;
                        simpleManga2 = simpleManga;
                        objNewStreamResponse$default = obj;
                        str4 = str3;
                        str5 = strResolveGardenSource;
                        arrayList = arrayList;
                        JsonNode tree4 = tomatoMTLProvider3.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                        jsonNode = tree4.get("iv");
                        if (jsonNode != null) {
                            strAsText = jsonNode.asText();
                        } else {
                            strAsText = null;
                        }
                        jsonNode2 = tree4.get("enc");
                        if (jsonNode2 != null) {
                            strAsText2 = jsonNode2.asText();
                        } else {
                            strAsText2 = null;
                        }
                        if (strAsText != null) {
                            str19 = str29;
                            simpleManga4 = simpleManga2;
                        } else {
                            str19 = str29;
                            simpleManga4 = simpleManga2;
                        }
                        simpleManga = simpleManga4;
                        coroutine_suspended = coroutine_suspended;
                        list2 = arrayList;
                        tomatoMTLProvider5 = tomatoMTLProvider3;
                        str6 = str19;
                        if (list2.isEmpty()) {
                            return null;
                        }
                        String title = simpleManga.getTitle();
                        AnonymousClass10 anonymousClass10 = new AnonymousClass10(simpleManga, null);
                        c02041.L$0 = null;
                        c02041.L$1 = null;
                        c02041.L$2 = null;
                        c02041.L$3 = null;
                        c02041.L$4 = null;
                        c02041.L$5 = null;
                        c02041.label = 5;
                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title, str6, list2, false, anonymousClass10, c02041, 8, null);
                        if (objNewStreamResponse$default == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        list = arrayList;
                        tomatoMTLProvider4 = tomatoMTLProvider2;
                    }
                    coroutine_suspended = coroutine_suspended;
                    list2 = arrayList;
                    simpleManga = simpleManga2;
                    tomatoMTLProvider5 = tomatoMTLProvider3;
                    str6 = str29;
                    if (list2.isEmpty()) {
                        return null;
                    }
                    String title2 = simpleManga.getTitle();
                    AnonymousClass10 anonymousClass11 = new AnonymousClass10(simpleManga, null);
                    c02041.L$0 = null;
                    c02041.L$1 = null;
                    c02041.L$2 = null;
                    c02041.L$3 = null;
                    c02041.L$4 = null;
                    c02041.L$5 = null;
                    c02041.label = 5;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title2, str6, list2, false, anonymousClass11, c02041, 8, null);
                    if (objNewStreamResponse$default == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    i2 = 0;
                    str8 = (String) CollectionsKt.firstOrNull(StringsKt.split$default((CharSequence) StringsKt.removePrefix(str2, (CharSequence) str36), new String[]{"/"}, false, 0, 6, (Object) null));
                    str9 = str8;
                    if (str9 != null) {
                        String str38 = tomatoMTLProvider2.getMainUrl() + "/catalog/" + str8;
                        Requests app2 = MainAPIKt.getApp();
                        Map<String, String> headers2 = tomatoMTLProvider2.getHeaders();
                        tomatoMTLProvider6 = tomatoMTLProvider2;
                        c02041.L$0 = tomatoMTLProvider6;
                        c02041.L$1 = str29;
                        c02041.L$2 = simpleManga;
                        c02041.L$3 = arrayList;
                        c02041.L$4 = str8;
                        c02041.label = 4;
                        str10 = "/";
                        str11 = str34;
                        str12 = str32;
                        str13 = "Chapter ";
                        list3 = arrayList;
                        str14 = "chapters";
                        tomatoMTLProvider6 = tomatoMTLProvider6;
                        str15 = "data";
                        str16 = "enc";
                        str17 = "iv";
                        obj2 = Requests.get$default(app2, str38, headers2, null, null, null, false, 0, null, 0L, null, false, null, c02041, 4092, null);
                        coroutine_suspended = coroutine_suspended;
                        if (obj2 == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        str7 = str29;
                        simpleManga3 = simpleManga;
                        objNewStreamResponse$default = obj2;
                        list2 = list3;
                        tomatoMTLProvider7 = tomatoMTLProvider6;
                        str18 = str8;
                        tree2 = tomatoMTLProvider7.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                        if (!tree2.isArray()) {
                            if (tree2.isObject()) {
                                jsonNode5 = tree2.get(str17);
                                if (jsonNode5 != null) {
                                    strAsText4 = jsonNode5.asText();
                                } else {
                                    strAsText4 = null;
                                }
                                jsonNode6 = tree2.get(str16);
                                if (jsonNode6 != null) {
                                    strAsText5 = jsonNode6.asText();
                                } else {
                                    strAsText5 = null;
                                }
                                if (strAsText4 != null) {
                                    str23 = str14;
                                    tree3 = tree2.get(str15);
                                    if (tree3 == null) {
                                        tree3 = tree2.get(str23);
                                    }
                                    tree2 = tree3;
                                } else {
                                    str23 = str14;
                                    tree3 = tree2.get(str15);
                                    if (tree3 == null) {
                                        tree3 = tree2.get(str23);
                                    }
                                    tree2 = tree3;
                                }
                            } else {
                                tree2 = null;
                            }
                        }
                        arrayList2 = new ArrayList();
                        arrayList3 = new ArrayList();
                        if (tree2 != null) {
                            it2 = tree2.iterator();
                            i4 = i2;
                            while (it2.hasNext()) {
                                JsonNode next = it2.next();
                                i5 = i4 + 1;
                                if (i4 < 0) {
                                    CollectionsKt.throwIndexOverflow();
                                }
                                jsonNode7 = next;
                                String str39 = str11;
                                jsonNode8 = jsonNode7.get(str39);
                                if (jsonNode8 != null) {
                                    str24 = str12;
                                    jsonNode9 = jsonNode7.get(str24);
                                    if (jsonNode9 != null) {
                                        strAsText6 = jsonNode9.asText();
                                    } else {
                                        strAsText6 = null;
                                    }
                                    if (strAsText6 == null) {
                                        strAsText6 = str13 + i5;
                                    }
                                    str25 = strAsText6;
                                } else {
                                    str24 = str12;
                                    jsonNode9 = jsonNode7.get(str24);
                                    if (jsonNode9 != null) {
                                        strAsText6 = jsonNode9.asText();
                                    } else {
                                        strAsText6 = null;
                                    }
                                    if (strAsText6 == null) {
                                        strAsText6 = str13 + i5;
                                    }
                                    str25 = strAsText6;
                                }
                                jsonNode10 = jsonNode7.get("id");
                                if (jsonNode10 != null) {
                                    jsonNode11 = jsonNode7.get("item_id");
                                    if (jsonNode11 != null) {
                                        strAsText7 = jsonNode11.asText();
                                    } else {
                                        strAsText7 = null;
                                    }
                                    if (strAsText7 != null) {
                                        str26 = str13;
                                        it3 = it2;
                                        strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                            @Override // kotlin.jvm.functions.Function1
                                            public final CharSequence invoke(MatchResult matchResult) {
                                                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                            }
                                        }), "\\/", "/", false, 4, (Object) null);
                                        String strCleanHtml = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                        SimpleChapter simpleChapter2 = new SimpleChapter();
                                        simpleManga5 = simpleManga3;
                                        str28 = str36;
                                        StringBuilder sbAppend = new StringBuilder().append(str28).append(str18);
                                        str27 = str10;
                                        simpleChapter2.setUrl(sbAppend.append(str27).append(strAsText7).toString());
                                        simpleChapter2.setName(strCleanHtml);
                                        simpleChapter2.setChapter_number(i5);
                                        arrayList2.add(simpleChapter2);
                                        arrayList3.add(strCleanHtml);
                                    } else {
                                        jsonNode12 = jsonNode7.get("chapter_id");
                                        if (jsonNode12 != null) {
                                            strAsText8 = jsonNode12.asText();
                                        } else {
                                            strAsText8 = null;
                                        }
                                        if (strAsText8 == null) {
                                            str26 = str13;
                                            it3 = it2;
                                            simpleManga5 = simpleManga3;
                                            str27 = str10;
                                            str28 = str36;
                                        } else {
                                            strAsText7 = strAsText8;
                                            str26 = str13;
                                            it3 = it2;
                                            strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                                @Override // kotlin.jvm.functions.Function1
                                                public final CharSequence invoke(MatchResult matchResult) {
                                                    Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                    return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                                }
                                            }), "\\/", "/", false, 4, (Object) null);
                                            String strCleanHtml2 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                            SimpleChapter simpleChapter3 = new SimpleChapter();
                                            simpleManga5 = simpleManga3;
                                            str28 = str36;
                                            StringBuilder sbAppend2 = new StringBuilder().append(str28).append(str18);
                                            str27 = str10;
                                            simpleChapter3.setUrl(sbAppend2.append(str27).append(strAsText7).toString());
                                            simpleChapter3.setName(strCleanHtml2);
                                            simpleChapter3.setChapter_number(i5);
                                            arrayList2.add(simpleChapter3);
                                            arrayList3.add(strCleanHtml2);
                                        }
                                    }
                                } else {
                                    jsonNode11 = jsonNode7.get("item_id");
                                    if (jsonNode11 != null) {
                                        strAsText7 = jsonNode11.asText();
                                    } else {
                                        strAsText7 = null;
                                    }
                                    if (strAsText7 != null) {
                                        str26 = str13;
                                        it3 = it2;
                                        strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                            @Override // kotlin.jvm.functions.Function1
                                            public final CharSequence invoke(MatchResult matchResult) {
                                                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                            }
                                        }), "\\/", "/", false, 4, (Object) null);
                                        String strCleanHtml3 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                        SimpleChapter simpleChapter4 = new SimpleChapter();
                                        simpleManga5 = simpleManga3;
                                        str28 = str36;
                                        StringBuilder sbAppend3 = new StringBuilder().append(str28).append(str18);
                                        str27 = str10;
                                        simpleChapter4.setUrl(sbAppend3.append(str27).append(strAsText7).toString());
                                        simpleChapter4.setName(strCleanHtml3);
                                        simpleChapter4.setChapter_number(i5);
                                        arrayList2.add(simpleChapter4);
                                        arrayList3.add(strCleanHtml3);
                                    } else {
                                        jsonNode12 = jsonNode7.get("chapter_id");
                                        if (jsonNode12 != null) {
                                            strAsText8 = jsonNode12.asText();
                                        } else {
                                            strAsText8 = null;
                                        }
                                        if (strAsText8 == null) {
                                            str26 = str13;
                                            it3 = it2;
                                            simpleManga5 = simpleManga3;
                                            str27 = str10;
                                            str28 = str36;
                                        } else {
                                            strAsText7 = strAsText8;
                                            str26 = str13;
                                            it3 = it2;
                                            strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                                @Override // kotlin.jvm.functions.Function1
                                                public final CharSequence invoke(MatchResult matchResult) {
                                                    Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                    return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                                }
                                            }), "\\/", "/", false, 4, (Object) null);
                                            String strCleanHtml4 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                            SimpleChapter simpleChapter5 = new SimpleChapter();
                                            simpleManga5 = simpleManga3;
                                            str28 = str36;
                                            StringBuilder sbAppend4 = new StringBuilder().append(str28).append(str18);
                                            str27 = str10;
                                            simpleChapter5.setUrl(sbAppend4.append(str27).append(strAsText7).toString());
                                            simpleChapter5.setName(strCleanHtml4);
                                            simpleChapter5.setChapter_number(i5);
                                            arrayList2.add(simpleChapter5);
                                            arrayList3.add(strCleanHtml4);
                                        }
                                    }
                                }
                                it2 = it3;
                                str10 = str27;
                                str36 = str28;
                                str11 = str39;
                                str12 = str24;
                                str18 = str18;
                                str13 = str26;
                                simpleManga3 = simpleManga5;
                                i4 = i5;
                            }
                            simpleManga5 = simpleManga3;
                            Unit unit = Unit.INSTANCE;
                        } else {
                            simpleManga5 = simpleManga3;
                        }
                        if (!arrayList2.isEmpty()) {
                            arrayList4 = arrayList3;
                            if (arrayList4 instanceof Collection) {
                                it = arrayList4.iterator();
                                while (it.hasNext()) {
                                    if (tomatoMTLProvider7.needsTranslation((String) it.next())) {
                                        listTranslateTitles = tomatoMTLProvider7.translateTitles(arrayList3);
                                        i3 = i2;
                                        while (r2.hasNext()) {
                                            int i7 = i3 + 1;
                                            if (i3 < 0) {
                                                CollectionsKt.throwIndexOverflow();
                                            }
                                            simpleChapter = (SimpleChapter) obj;
                                            if (i3 < listTranslateTitles.size()) {
                                                simpleChapter.setName(listTranslateTitles.get(i3));
                                            }
                                            i3 = i7;
                                        }
                                        break;
                                        break;
                                    }
                                }
                            } else {
                                it = arrayList4.iterator();
                                while (it.hasNext()) {
                                    if (tomatoMTLProvider7.needsTranslation((String) it.next())) {
                                        listTranslateTitles = tomatoMTLProvider7.translateTitles(arrayList3);
                                        i3 = i2;
                                        for (Object obj3 : arrayList2) {
                                            int i8 = i3 + 1;
                                            if (i3 < 0) {
                                                CollectionsKt.throwIndexOverflow();
                                            }
                                            simpleChapter = (SimpleChapter) obj3;
                                            if (i3 < listTranslateTitles.size()) {
                                                simpleChapter.setName(listTranslateTitles.get(i3));
                                            }
                                            i3 = i8;
                                        }
                                        break;
                                        break;
                                    }
                                }
                            }
                        }
                        for (SimpleChapter simpleChapter6 : arrayList2) {
                            list2.add(MainAPIKt.newChapterData$default(tomatoMTLProvider7, simpleChapter6.getName(), MainAPIKt.fixUrl(tomatoMTLProvider7, simpleChapter6.getUrl()), false, null, 12, null));
                        }
                        simpleManga = simpleManga5;
                        str6 = str7;
                        tomatoMTLProvider5 = tomatoMTLProvider7;
                        if (list2.isEmpty()) {
                            return null;
                        }
                        String title3 = simpleManga.getTitle();
                        AnonymousClass10 anonymousClass12 = new AnonymousClass10(simpleManga, null);
                        c02041.L$0 = null;
                        c02041.L$1 = null;
                        c02041.L$2 = null;
                        c02041.L$3 = null;
                        c02041.L$4 = null;
                        c02041.L$5 = null;
                        c02041.label = 5;
                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title3, str6, list2, false, anonymousClass12, c02041, 8, null);
                        if (objNewStreamResponse$default == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    tomatoMTLProvider4 = tomatoMTLProvider2;
                    list = arrayList;
                }
                str6 = str29;
                list2 = list;
                tomatoMTLProvider5 = tomatoMTLProvider4;
                if (list2.isEmpty()) {
                    return null;
                }
                String title4 = simpleManga.getTitle();
                AnonymousClass10 anonymousClass13 = new AnonymousClass10(simpleManga, null);
                c02041.L$0 = null;
                c02041.L$1 = null;
                c02041.L$2 = null;
                c02041.L$3 = null;
                c02041.L$4 = null;
                c02041.L$5 = null;
                c02041.label = 5;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title4, str6, list2, false, anonymousClass13, c02041, 8, null);
                if (objNewStreamResponse$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                c02041.L$0 = this;
                c02041.L$1 = str29;
                c02041.L$2 = strSubstringAfter$default;
                c02041.Z$0 = zContains$default;
                c02041.label = 2;
                Object objFetchRegularMangaDetails = fetchRegularMangaDetails(str29, c02041);
                if (objFetchRegularMangaDetails == coroutine_suspended) {
                    return coroutine_suspended;
                }
                tomatoMTLProvider = this;
                str2 = strSubstringAfter$default;
                objNewStreamResponse$default = objFetchRegularMangaDetails;
                simpleManga = (SimpleManga) objNewStreamResponse$default;
                tomatoMTLProvider2 = tomatoMTLProvider;
                arrayList = new ArrayList();
                if (zContains$default) {
                    listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(str2, (CharSequence) "/garden/"), new String[]{"/"}, false, 0, 6, (Object) null);
                    if (listSplit$default.size() >= 2) {
                        str3 = (String) listSplit$default.get(1);
                        String strHexToString2 = tomatoMTLProvider2.hexToString(str3);
                        strResolveGardenSource = tomatoMTLProvider2.resolveGardenSource((String) listSplit$default.get(0), strHexToString2);
                        String str310 = tomatoMTLProvider2.gardenApiBase + "/source/" + strResolveGardenSource + "/chapters?url=" + URLEncoder.encode(strHexToString2, "UTF-8");
                        Requests app3 = MainAPIKt.getApp();
                        Map<String, String> headers3 = tomatoMTLProvider2.getHeaders();
                        c02041.L$0 = tomatoMTLProvider2;
                        c02041.L$1 = str29;
                        c02041.L$2 = simpleManga;
                        c02041.L$3 = arrayList;
                        c02041.L$4 = str3;
                        c02041.L$5 = strResolveGardenSource;
                        c02041.label = 3;
                        i = 0;
                        obj = Requests.get$default(app3, str310, headers3, null, null, null, false, 0, null, 0L, null, false, null, c02041, 4092, null);
                        coroutine_suspended = coroutine_suspended;
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        tomatoMTLProvider3 = tomatoMTLProvider2;
                        simpleManga2 = simpleManga;
                        objNewStreamResponse$default = obj;
                        str4 = str3;
                        str5 = strResolveGardenSource;
                        arrayList = arrayList;
                        JsonNode tree5 = tomatoMTLProvider3.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                        jsonNode = tree5.get("iv");
                        if (jsonNode != null) {
                            strAsText = jsonNode.asText();
                        } else {
                            strAsText = null;
                        }
                        jsonNode2 = tree5.get("enc");
                        if (jsonNode2 != null) {
                            strAsText2 = jsonNode2.asText();
                        } else {
                            strAsText2 = null;
                        }
                        if (strAsText != null) {
                            str19 = str29;
                            simpleManga4 = simpleManga2;
                        } else {
                            str19 = str29;
                            simpleManga4 = simpleManga2;
                        }
                        simpleManga = simpleManga4;
                        coroutine_suspended = coroutine_suspended;
                        list2 = arrayList;
                        tomatoMTLProvider5 = tomatoMTLProvider3;
                        str6 = str19;
                        if (list2.isEmpty()) {
                            return null;
                        }
                        String title5 = simpleManga.getTitle();
                        AnonymousClass10 anonymousClass14 = new AnonymousClass10(simpleManga, null);
                        c02041.L$0 = null;
                        c02041.L$1 = null;
                        c02041.L$2 = null;
                        c02041.L$3 = null;
                        c02041.L$4 = null;
                        c02041.L$5 = null;
                        c02041.label = 5;
                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title5, str6, list2, false, anonymousClass14, c02041, 8, null);
                        if (objNewStreamResponse$default == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        list = arrayList;
                        tomatoMTLProvider4 = tomatoMTLProvider2;
                    }
                    coroutine_suspended = coroutine_suspended;
                    list2 = arrayList;
                    simpleManga = simpleManga2;
                    tomatoMTLProvider5 = tomatoMTLProvider3;
                    str6 = str29;
                    if (list2.isEmpty()) {
                        return null;
                    }
                    String title6 = simpleManga.getTitle();
                    AnonymousClass10 anonymousClass15 = new AnonymousClass10(simpleManga, null);
                    c02041.L$0 = null;
                    c02041.L$1 = null;
                    c02041.L$2 = null;
                    c02041.L$3 = null;
                    c02041.L$4 = null;
                    c02041.L$5 = null;
                    c02041.label = 5;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title6, str6, list2, false, anonymousClass15, c02041, 8, null);
                    if (objNewStreamResponse$default == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    i2 = 0;
                    str8 = (String) CollectionsKt.firstOrNull(StringsKt.split$default((CharSequence) StringsKt.removePrefix(str2, (CharSequence) str36), new String[]{"/"}, false, 0, 6, (Object) null));
                    str9 = str8;
                    if (str9 != null) {
                        String str311 = tomatoMTLProvider2.getMainUrl() + "/catalog/" + str8;
                        Requests app4 = MainAPIKt.getApp();
                        Map<String, String> headers4 = tomatoMTLProvider2.getHeaders();
                        tomatoMTLProvider6 = tomatoMTLProvider2;
                        c02041.L$0 = tomatoMTLProvider6;
                        c02041.L$1 = str29;
                        c02041.L$2 = simpleManga;
                        c02041.L$3 = arrayList;
                        c02041.L$4 = str8;
                        c02041.label = 4;
                        str10 = "/";
                        str11 = str34;
                        str12 = str32;
                        str13 = "Chapter ";
                        list3 = arrayList;
                        str14 = "chapters";
                        tomatoMTLProvider6 = tomatoMTLProvider6;
                        str15 = "data";
                        str16 = "enc";
                        str17 = "iv";
                        obj2 = Requests.get$default(app4, str311, headers4, null, null, null, false, 0, null, 0L, null, false, null, c02041, 4092, null);
                        coroutine_suspended = coroutine_suspended;
                        if (obj2 == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        str7 = str29;
                        simpleManga3 = simpleManga;
                        objNewStreamResponse$default = obj2;
                        list2 = list3;
                        tomatoMTLProvider7 = tomatoMTLProvider6;
                        str18 = str8;
                        tree2 = tomatoMTLProvider7.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                        if (!tree2.isArray()) {
                            if (tree2.isObject()) {
                                jsonNode5 = tree2.get(str17);
                                if (jsonNode5 != null) {
                                    strAsText4 = jsonNode5.asText();
                                } else {
                                    strAsText4 = null;
                                }
                                jsonNode6 = tree2.get(str16);
                                if (jsonNode6 != null) {
                                    strAsText5 = jsonNode6.asText();
                                } else {
                                    strAsText5 = null;
                                }
                                if (strAsText4 != null) {
                                    str23 = str14;
                                    tree3 = tree2.get(str15);
                                    if (tree3 == null) {
                                        tree3 = tree2.get(str23);
                                    }
                                    tree2 = tree3;
                                } else {
                                    str23 = str14;
                                    tree3 = tree2.get(str15);
                                    if (tree3 == null) {
                                        tree3 = tree2.get(str23);
                                    }
                                    tree2 = tree3;
                                }
                            } else {
                                tree2 = null;
                            }
                        }
                        arrayList2 = new ArrayList();
                        arrayList3 = new ArrayList();
                        if (tree2 != null) {
                            it2 = tree2.iterator();
                            i4 = i2;
                            while (it2.hasNext()) {
                                JsonNode next2 = it2.next();
                                i5 = i4 + 1;
                                if (i4 < 0) {
                                    CollectionsKt.throwIndexOverflow();
                                }
                                jsonNode7 = next2;
                                String str312 = str11;
                                jsonNode8 = jsonNode7.get(str312);
                                if (jsonNode8 != null) {
                                    str24 = str12;
                                    jsonNode9 = jsonNode7.get(str24);
                                    if (jsonNode9 != null) {
                                        strAsText6 = jsonNode9.asText();
                                    } else {
                                        strAsText6 = null;
                                    }
                                    if (strAsText6 == null) {
                                        strAsText6 = str13 + i5;
                                    }
                                    str25 = strAsText6;
                                } else {
                                    str24 = str12;
                                    jsonNode9 = jsonNode7.get(str24);
                                    if (jsonNode9 != null) {
                                        strAsText6 = jsonNode9.asText();
                                    } else {
                                        strAsText6 = null;
                                    }
                                    if (strAsText6 == null) {
                                        strAsText6 = str13 + i5;
                                    }
                                    str25 = strAsText6;
                                }
                                jsonNode10 = jsonNode7.get("id");
                                if (jsonNode10 != null) {
                                    jsonNode11 = jsonNode7.get("item_id");
                                    if (jsonNode11 != null) {
                                        strAsText7 = jsonNode11.asText();
                                    } else {
                                        strAsText7 = null;
                                    }
                                    if (strAsText7 != null) {
                                        str26 = str13;
                                        it3 = it2;
                                        strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                            @Override // kotlin.jvm.functions.Function1
                                            public final CharSequence invoke(MatchResult matchResult) {
                                                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                            }
                                        }), "\\/", "/", false, 4, (Object) null);
                                        String strCleanHtml5 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                        SimpleChapter simpleChapter7 = new SimpleChapter();
                                        simpleManga5 = simpleManga3;
                                        str28 = str36;
                                        StringBuilder sbAppend5 = new StringBuilder().append(str28).append(str18);
                                        str27 = str10;
                                        simpleChapter7.setUrl(sbAppend5.append(str27).append(strAsText7).toString());
                                        simpleChapter7.setName(strCleanHtml5);
                                        simpleChapter7.setChapter_number(i5);
                                        arrayList2.add(simpleChapter7);
                                        arrayList3.add(strCleanHtml5);
                                    } else {
                                        jsonNode12 = jsonNode7.get("chapter_id");
                                        if (jsonNode12 != null) {
                                            strAsText8 = jsonNode12.asText();
                                        } else {
                                            strAsText8 = null;
                                        }
                                        if (strAsText8 == null) {
                                            str26 = str13;
                                            it3 = it2;
                                            simpleManga5 = simpleManga3;
                                            str27 = str10;
                                            str28 = str36;
                                        } else {
                                            strAsText7 = strAsText8;
                                            str26 = str13;
                                            it3 = it2;
                                            strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                                @Override // kotlin.jvm.functions.Function1
                                                public final CharSequence invoke(MatchResult matchResult) {
                                                    Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                    return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                                }
                                            }), "\\/", "/", false, 4, (Object) null);
                                            String strCleanHtml6 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                            SimpleChapter simpleChapter8 = new SimpleChapter();
                                            simpleManga5 = simpleManga3;
                                            str28 = str36;
                                            StringBuilder sbAppend6 = new StringBuilder().append(str28).append(str18);
                                            str27 = str10;
                                            simpleChapter8.setUrl(sbAppend6.append(str27).append(strAsText7).toString());
                                            simpleChapter8.setName(strCleanHtml6);
                                            simpleChapter8.setChapter_number(i5);
                                            arrayList2.add(simpleChapter8);
                                            arrayList3.add(strCleanHtml6);
                                        }
                                    }
                                } else {
                                    jsonNode11 = jsonNode7.get("item_id");
                                    if (jsonNode11 != null) {
                                        strAsText7 = jsonNode11.asText();
                                    } else {
                                        strAsText7 = null;
                                    }
                                    if (strAsText7 != null) {
                                        str26 = str13;
                                        it3 = it2;
                                        strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                            @Override // kotlin.jvm.functions.Function1
                                            public final CharSequence invoke(MatchResult matchResult) {
                                                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                            }
                                        }), "\\/", "/", false, 4, (Object) null);
                                        String strCleanHtml7 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                        SimpleChapter simpleChapter9 = new SimpleChapter();
                                        simpleManga5 = simpleManga3;
                                        str28 = str36;
                                        StringBuilder sbAppend7 = new StringBuilder().append(str28).append(str18);
                                        str27 = str10;
                                        simpleChapter9.setUrl(sbAppend7.append(str27).append(strAsText7).toString());
                                        simpleChapter9.setName(strCleanHtml7);
                                        simpleChapter9.setChapter_number(i5);
                                        arrayList2.add(simpleChapter9);
                                        arrayList3.add(strCleanHtml7);
                                    } else {
                                        jsonNode12 = jsonNode7.get("chapter_id");
                                        if (jsonNode12 != null) {
                                            strAsText8 = jsonNode12.asText();
                                        } else {
                                            strAsText8 = null;
                                        }
                                        if (strAsText8 == null) {
                                            str26 = str13;
                                            it3 = it2;
                                            simpleManga5 = simpleManga3;
                                            str27 = str10;
                                            str28 = str36;
                                        } else {
                                            strAsText7 = strAsText8;
                                            str26 = str13;
                                            it3 = it2;
                                            strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                                @Override // kotlin.jvm.functions.Function1
                                                public final CharSequence invoke(MatchResult matchResult) {
                                                    Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                    return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                                }
                                            }), "\\/", "/", false, 4, (Object) null);
                                            String strCleanHtml8 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                            SimpleChapter simpleChapter10 = new SimpleChapter();
                                            simpleManga5 = simpleManga3;
                                            str28 = str36;
                                            StringBuilder sbAppend8 = new StringBuilder().append(str28).append(str18);
                                            str27 = str10;
                                            simpleChapter10.setUrl(sbAppend8.append(str27).append(strAsText7).toString());
                                            simpleChapter10.setName(strCleanHtml8);
                                            simpleChapter10.setChapter_number(i5);
                                            arrayList2.add(simpleChapter10);
                                            arrayList3.add(strCleanHtml8);
                                        }
                                    }
                                }
                                it2 = it3;
                                str10 = str27;
                                str36 = str28;
                                str11 = str312;
                                str12 = str24;
                                str18 = str18;
                                str13 = str26;
                                simpleManga3 = simpleManga5;
                                i4 = i5;
                            }
                            simpleManga5 = simpleManga3;
                            Unit unit2 = Unit.INSTANCE;
                        } else {
                            simpleManga5 = simpleManga3;
                        }
                        if (!arrayList2.isEmpty()) {
                            arrayList4 = arrayList3;
                            if (arrayList4 instanceof Collection) {
                                it = arrayList4.iterator();
                                while (it.hasNext()) {
                                    if (tomatoMTLProvider7.needsTranslation((String) it.next())) {
                                        listTranslateTitles = tomatoMTLProvider7.translateTitles(arrayList3);
                                        i3 = i2;
                                        while (r2.hasNext()) {
                                            int i9 = i3 + 1;
                                            if (i3 < 0) {
                                                CollectionsKt.throwIndexOverflow();
                                            }
                                            simpleChapter = (SimpleChapter) obj3;
                                            if (i3 < listTranslateTitles.size()) {
                                                simpleChapter.setName(listTranslateTitles.get(i3));
                                            }
                                            i3 = i9;
                                        }
                                        break;
                                        break;
                                    }
                                }
                            } else {
                                it = arrayList4.iterator();
                                while (it.hasNext()) {
                                    if (tomatoMTLProvider7.needsTranslation((String) it.next())) {
                                        listTranslateTitles = tomatoMTLProvider7.translateTitles(arrayList3);
                                        i3 = i2;
                                        while (r2.hasNext()) {
                                            int i10 = i3 + 1;
                                            if (i3 < 0) {
                                                CollectionsKt.throwIndexOverflow();
                                            }
                                            simpleChapter = (SimpleChapter) obj3;
                                            if (i3 < listTranslateTitles.size()) {
                                                simpleChapter.setName(listTranslateTitles.get(i3));
                                            }
                                            i3 = i10;
                                        }
                                        break;
                                        break;
                                    }
                                }
                            }
                        }
                        while (r0.hasNext()) {
                            list2.add(MainAPIKt.newChapterData$default(tomatoMTLProvider7, simpleChapter6.getName(), MainAPIKt.fixUrl(tomatoMTLProvider7, simpleChapter6.getUrl()), false, null, 12, null));
                        }
                        simpleManga = simpleManga5;
                        str6 = str7;
                        tomatoMTLProvider5 = tomatoMTLProvider7;
                        if (list2.isEmpty()) {
                            return null;
                        }
                        String title7 = simpleManga.getTitle();
                        AnonymousClass10 anonymousClass16 = new AnonymousClass10(simpleManga, null);
                        c02041.L$0 = null;
                        c02041.L$1 = null;
                        c02041.L$2 = null;
                        c02041.L$3 = null;
                        c02041.L$4 = null;
                        c02041.L$5 = null;
                        c02041.label = 5;
                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title7, str6, list2, false, anonymousClass16, c02041, 8, null);
                        if (objNewStreamResponse$default == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    tomatoMTLProvider4 = tomatoMTLProvider2;
                    list = arrayList;
                }
                str6 = str29;
                list2 = list;
                tomatoMTLProvider5 = tomatoMTLProvider4;
                if (list2.isEmpty()) {
                    return null;
                }
                String title8 = simpleManga.getTitle();
                AnonymousClass10 anonymousClass17 = new AnonymousClass10(simpleManga, null);
                c02041.L$0 = null;
                c02041.L$1 = null;
                c02041.L$2 = null;
                c02041.L$3 = null;
                c02041.L$4 = null;
                c02041.L$5 = null;
                c02041.label = 5;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title8, str6, list2, false, anonymousClass17, c02041, 8, null);
                if (objNewStreamResponse$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i6 == 1) {
            boolean z = c02041.Z$0;
            String str40 = (String) c02041.L$2;
            String str41 = (String) c02041.L$1;
            TomatoMTLProvider tomatoMTLProvider8 = (TomatoMTLProvider) c02041.L$0;
            ResultKt.throwOnFailure(objNewStreamResponse$default);
            tomatoMTLProvider = tomatoMTLProvider8;
            str2 = str40;
            zContains$default = z;
            str29 = str41;
            simpleManga = (SimpleManga) objNewStreamResponse$default;
            tomatoMTLProvider2 = tomatoMTLProvider;
            arrayList = new ArrayList();
            if (zContains$default) {
                listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(str2, (CharSequence) "/garden/"), new String[]{"/"}, false, 0, 6, (Object) null);
                if (listSplit$default.size() >= 2) {
                    str3 = (String) listSplit$default.get(1);
                    String strHexToString3 = tomatoMTLProvider2.hexToString(str3);
                    strResolveGardenSource = tomatoMTLProvider2.resolveGardenSource((String) listSplit$default.get(0), strHexToString3);
                    String str313 = tomatoMTLProvider2.gardenApiBase + "/source/" + strResolveGardenSource + "/chapters?url=" + URLEncoder.encode(strHexToString3, "UTF-8");
                    Requests app5 = MainAPIKt.getApp();
                    Map<String, String> headers5 = tomatoMTLProvider2.getHeaders();
                    c02041.L$0 = tomatoMTLProvider2;
                    c02041.L$1 = str29;
                    c02041.L$2 = simpleManga;
                    c02041.L$3 = arrayList;
                    c02041.L$4 = str3;
                    c02041.L$5 = strResolveGardenSource;
                    c02041.label = 3;
                    i = 0;
                    obj = Requests.get$default(app5, str313, headers5, null, null, null, false, 0, null, 0L, null, false, null, c02041, 4092, null);
                    coroutine_suspended = coroutine_suspended;
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    tomatoMTLProvider3 = tomatoMTLProvider2;
                    simpleManga2 = simpleManga;
                    objNewStreamResponse$default = obj;
                    str4 = str3;
                    str5 = strResolveGardenSource;
                    arrayList = arrayList;
                    JsonNode tree6 = tomatoMTLProvider3.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                    jsonNode = tree6.get("iv");
                    if (jsonNode != null) {
                        strAsText = jsonNode.asText();
                    } else {
                        strAsText = null;
                    }
                    jsonNode2 = tree6.get("enc");
                    if (jsonNode2 != null) {
                        strAsText2 = jsonNode2.asText();
                    } else {
                        strAsText2 = null;
                    }
                    if (strAsText != null) {
                        str19 = str29;
                        simpleManga4 = simpleManga2;
                    } else {
                        str19 = str29;
                        simpleManga4 = simpleManga2;
                    }
                    simpleManga = simpleManga4;
                    coroutine_suspended = coroutine_suspended;
                    list2 = arrayList;
                    tomatoMTLProvider5 = tomatoMTLProvider3;
                    str6 = str19;
                    if (list2.isEmpty()) {
                        return null;
                    }
                    String title9 = simpleManga.getTitle();
                    AnonymousClass10 anonymousClass18 = new AnonymousClass10(simpleManga, null);
                    c02041.L$0 = null;
                    c02041.L$1 = null;
                    c02041.L$2 = null;
                    c02041.L$3 = null;
                    c02041.L$4 = null;
                    c02041.L$5 = null;
                    c02041.label = 5;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title9, str6, list2, false, anonymousClass18, c02041, 8, null);
                    if (objNewStreamResponse$default == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    list = arrayList;
                    tomatoMTLProvider4 = tomatoMTLProvider2;
                }
                coroutine_suspended = coroutine_suspended;
                list2 = arrayList;
                simpleManga = simpleManga2;
                tomatoMTLProvider5 = tomatoMTLProvider3;
                str6 = str29;
                if (list2.isEmpty()) {
                    return null;
                }
                String title10 = simpleManga.getTitle();
                AnonymousClass10 anonymousClass19 = new AnonymousClass10(simpleManga, null);
                c02041.L$0 = null;
                c02041.L$1 = null;
                c02041.L$2 = null;
                c02041.L$3 = null;
                c02041.L$4 = null;
                c02041.L$5 = null;
                c02041.label = 5;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title10, str6, list2, false, anonymousClass19, c02041, 8, null);
                if (objNewStreamResponse$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                i2 = 0;
                str8 = (String) CollectionsKt.firstOrNull(StringsKt.split$default((CharSequence) StringsKt.removePrefix(str2, (CharSequence) str36), new String[]{"/"}, false, 0, 6, (Object) null));
                str9 = str8;
                if (str9 != null) {
                    String str314 = tomatoMTLProvider2.getMainUrl() + "/catalog/" + str8;
                    Requests app6 = MainAPIKt.getApp();
                    Map<String, String> headers6 = tomatoMTLProvider2.getHeaders();
                    tomatoMTLProvider6 = tomatoMTLProvider2;
                    c02041.L$0 = tomatoMTLProvider6;
                    c02041.L$1 = str29;
                    c02041.L$2 = simpleManga;
                    c02041.L$3 = arrayList;
                    c02041.L$4 = str8;
                    c02041.label = 4;
                    str10 = "/";
                    str11 = str34;
                    str12 = str32;
                    str13 = "Chapter ";
                    list3 = arrayList;
                    str14 = "chapters";
                    tomatoMTLProvider6 = tomatoMTLProvider6;
                    str15 = "data";
                    str16 = "enc";
                    str17 = "iv";
                    obj2 = Requests.get$default(app6, str314, headers6, null, null, null, false, 0, null, 0L, null, false, null, c02041, 4092, null);
                    coroutine_suspended = coroutine_suspended;
                    if (obj2 == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    str7 = str29;
                    simpleManga3 = simpleManga;
                    objNewStreamResponse$default = obj2;
                    list2 = list3;
                    tomatoMTLProvider7 = tomatoMTLProvider6;
                    str18 = str8;
                    tree2 = tomatoMTLProvider7.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                    if (!tree2.isArray()) {
                        if (tree2.isObject()) {
                            jsonNode5 = tree2.get(str17);
                            if (jsonNode5 != null) {
                                strAsText4 = jsonNode5.asText();
                            } else {
                                strAsText4 = null;
                            }
                            jsonNode6 = tree2.get(str16);
                            if (jsonNode6 != null) {
                                strAsText5 = jsonNode6.asText();
                            } else {
                                strAsText5 = null;
                            }
                            if (strAsText4 != null) {
                                str23 = str14;
                                tree3 = tree2.get(str15);
                                if (tree3 == null) {
                                    tree3 = tree2.get(str23);
                                }
                                tree2 = tree3;
                            } else {
                                str23 = str14;
                                tree3 = tree2.get(str15);
                                if (tree3 == null) {
                                    tree3 = tree2.get(str23);
                                }
                                tree2 = tree3;
                            }
                        } else {
                            tree2 = null;
                        }
                    }
                    arrayList2 = new ArrayList();
                    arrayList3 = new ArrayList();
                    if (tree2 != null) {
                        it2 = tree2.iterator();
                        i4 = i2;
                        while (it2.hasNext()) {
                            JsonNode next3 = it2.next();
                            i5 = i4 + 1;
                            if (i4 < 0) {
                                CollectionsKt.throwIndexOverflow();
                            }
                            jsonNode7 = next3;
                            String str315 = str11;
                            jsonNode8 = jsonNode7.get(str315);
                            if (jsonNode8 != null) {
                                str24 = str12;
                                jsonNode9 = jsonNode7.get(str24);
                                if (jsonNode9 != null) {
                                    strAsText6 = jsonNode9.asText();
                                } else {
                                    strAsText6 = null;
                                }
                                if (strAsText6 == null) {
                                    strAsText6 = str13 + i5;
                                }
                                str25 = strAsText6;
                            } else {
                                str24 = str12;
                                jsonNode9 = jsonNode7.get(str24);
                                if (jsonNode9 != null) {
                                    strAsText6 = jsonNode9.asText();
                                } else {
                                    strAsText6 = null;
                                }
                                if (strAsText6 == null) {
                                    strAsText6 = str13 + i5;
                                }
                                str25 = strAsText6;
                            }
                            jsonNode10 = jsonNode7.get("id");
                            if (jsonNode10 != null) {
                                jsonNode11 = jsonNode7.get("item_id");
                                if (jsonNode11 != null) {
                                    strAsText7 = jsonNode11.asText();
                                } else {
                                    strAsText7 = null;
                                }
                                if (strAsText7 != null) {
                                    str26 = str13;
                                    it3 = it2;
                                    strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                        @Override // kotlin.jvm.functions.Function1
                                        public final CharSequence invoke(MatchResult matchResult) {
                                            Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                            return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                        }
                                    }), "\\/", "/", false, 4, (Object) null);
                                    String strCleanHtml9 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                    SimpleChapter simpleChapter11 = new SimpleChapter();
                                    simpleManga5 = simpleManga3;
                                    str28 = str36;
                                    StringBuilder sbAppend9 = new StringBuilder().append(str28).append(str18);
                                    str27 = str10;
                                    simpleChapter11.setUrl(sbAppend9.append(str27).append(strAsText7).toString());
                                    simpleChapter11.setName(strCleanHtml9);
                                    simpleChapter11.setChapter_number(i5);
                                    arrayList2.add(simpleChapter11);
                                    arrayList3.add(strCleanHtml9);
                                } else {
                                    jsonNode12 = jsonNode7.get("chapter_id");
                                    if (jsonNode12 != null) {
                                        strAsText8 = jsonNode12.asText();
                                    } else {
                                        strAsText8 = null;
                                    }
                                    if (strAsText8 == null) {
                                        str26 = str13;
                                        it3 = it2;
                                        simpleManga5 = simpleManga3;
                                        str27 = str10;
                                        str28 = str36;
                                    } else {
                                        strAsText7 = strAsText8;
                                        str26 = str13;
                                        it3 = it2;
                                        strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                            @Override // kotlin.jvm.functions.Function1
                                            public final CharSequence invoke(MatchResult matchResult) {
                                                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                            }
                                        }), "\\/", "/", false, 4, (Object) null);
                                        String strCleanHtml10 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                        SimpleChapter simpleChapter12 = new SimpleChapter();
                                        simpleManga5 = simpleManga3;
                                        str28 = str36;
                                        StringBuilder sbAppend10 = new StringBuilder().append(str28).append(str18);
                                        str27 = str10;
                                        simpleChapter12.setUrl(sbAppend10.append(str27).append(strAsText7).toString());
                                        simpleChapter12.setName(strCleanHtml10);
                                        simpleChapter12.setChapter_number(i5);
                                        arrayList2.add(simpleChapter12);
                                        arrayList3.add(strCleanHtml10);
                                    }
                                }
                            } else {
                                jsonNode11 = jsonNode7.get("item_id");
                                if (jsonNode11 != null) {
                                    strAsText7 = jsonNode11.asText();
                                } else {
                                    strAsText7 = null;
                                }
                                if (strAsText7 != null) {
                                    str26 = str13;
                                    it3 = it2;
                                    strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                        @Override // kotlin.jvm.functions.Function1
                                        public final CharSequence invoke(MatchResult matchResult) {
                                            Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                            return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                        }
                                    }), "\\/", "/", false, 4, (Object) null);
                                    String strCleanHtml11 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                    SimpleChapter simpleChapter13 = new SimpleChapter();
                                    simpleManga5 = simpleManga3;
                                    str28 = str36;
                                    StringBuilder sbAppend11 = new StringBuilder().append(str28).append(str18);
                                    str27 = str10;
                                    simpleChapter13.setUrl(sbAppend11.append(str27).append(strAsText7).toString());
                                    simpleChapter13.setName(strCleanHtml11);
                                    simpleChapter13.setChapter_number(i5);
                                    arrayList2.add(simpleChapter13);
                                    arrayList3.add(strCleanHtml11);
                                } else {
                                    jsonNode12 = jsonNode7.get("chapter_id");
                                    if (jsonNode12 != null) {
                                        strAsText8 = jsonNode12.asText();
                                    } else {
                                        strAsText8 = null;
                                    }
                                    if (strAsText8 == null) {
                                        str26 = str13;
                                        it3 = it2;
                                        simpleManga5 = simpleManga3;
                                        str27 = str10;
                                        str28 = str36;
                                    } else {
                                        strAsText7 = strAsText8;
                                        str26 = str13;
                                        it3 = it2;
                                        strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                            @Override // kotlin.jvm.functions.Function1
                                            public final CharSequence invoke(MatchResult matchResult) {
                                                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                            }
                                        }), "\\/", "/", false, 4, (Object) null);
                                        String strCleanHtml12 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                        SimpleChapter simpleChapter14 = new SimpleChapter();
                                        simpleManga5 = simpleManga3;
                                        str28 = str36;
                                        StringBuilder sbAppend12 = new StringBuilder().append(str28).append(str18);
                                        str27 = str10;
                                        simpleChapter14.setUrl(sbAppend12.append(str27).append(strAsText7).toString());
                                        simpleChapter14.setName(strCleanHtml12);
                                        simpleChapter14.setChapter_number(i5);
                                        arrayList2.add(simpleChapter14);
                                        arrayList3.add(strCleanHtml12);
                                    }
                                }
                            }
                            it2 = it3;
                            str10 = str27;
                            str36 = str28;
                            str11 = str315;
                            str12 = str24;
                            str18 = str18;
                            str13 = str26;
                            simpleManga3 = simpleManga5;
                            i4 = i5;
                        }
                        simpleManga5 = simpleManga3;
                        Unit unit3 = Unit.INSTANCE;
                    } else {
                        simpleManga5 = simpleManga3;
                    }
                    if (!arrayList2.isEmpty()) {
                        arrayList4 = arrayList3;
                        if (arrayList4 instanceof Collection) {
                            it = arrayList4.iterator();
                            while (it.hasNext()) {
                                if (tomatoMTLProvider7.needsTranslation((String) it.next())) {
                                    listTranslateTitles = tomatoMTLProvider7.translateTitles(arrayList3);
                                    i3 = i2;
                                    while (r2.hasNext()) {
                                        int i11 = i3 + 1;
                                        if (i3 < 0) {
                                            CollectionsKt.throwIndexOverflow();
                                        }
                                        simpleChapter = (SimpleChapter) obj3;
                                        if (i3 < listTranslateTitles.size()) {
                                            simpleChapter.setName(listTranslateTitles.get(i3));
                                        }
                                        i3 = i11;
                                    }
                                    break;
                                    break;
                                }
                            }
                        } else {
                            it = arrayList4.iterator();
                            while (it.hasNext()) {
                                if (tomatoMTLProvider7.needsTranslation((String) it.next())) {
                                    listTranslateTitles = tomatoMTLProvider7.translateTitles(arrayList3);
                                    i3 = i2;
                                    while (r2.hasNext()) {
                                        int i12 = i3 + 1;
                                        if (i3 < 0) {
                                            CollectionsKt.throwIndexOverflow();
                                        }
                                        simpleChapter = (SimpleChapter) obj3;
                                        if (i3 < listTranslateTitles.size()) {
                                            simpleChapter.setName(listTranslateTitles.get(i3));
                                        }
                                        i3 = i12;
                                    }
                                    break;
                                    break;
                                }
                            }
                        }
                    }
                    while (r0.hasNext()) {
                        list2.add(MainAPIKt.newChapterData$default(tomatoMTLProvider7, simpleChapter6.getName(), MainAPIKt.fixUrl(tomatoMTLProvider7, simpleChapter6.getUrl()), false, null, 12, null));
                    }
                    simpleManga = simpleManga5;
                    str6 = str7;
                    tomatoMTLProvider5 = tomatoMTLProvider7;
                    if (list2.isEmpty()) {
                        return null;
                    }
                    String title11 = simpleManga.getTitle();
                    AnonymousClass10 anonymousClass110 = new AnonymousClass10(simpleManga, null);
                    c02041.L$0 = null;
                    c02041.L$1 = null;
                    c02041.L$2 = null;
                    c02041.L$3 = null;
                    c02041.L$4 = null;
                    c02041.L$5 = null;
                    c02041.label = 5;
                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title11, str6, list2, false, anonymousClass110, c02041, 8, null);
                    if (objNewStreamResponse$default == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                tomatoMTLProvider4 = tomatoMTLProvider2;
                list = arrayList;
            }
            str6 = str29;
            list2 = list;
            tomatoMTLProvider5 = tomatoMTLProvider4;
            if (list2.isEmpty()) {
                return null;
            }
            String title12 = simpleManga.getTitle();
            AnonymousClass10 anonymousClass111 = new AnonymousClass10(simpleManga, null);
            c02041.L$0 = null;
            c02041.L$1 = null;
            c02041.L$2 = null;
            c02041.L$3 = null;
            c02041.L$4 = null;
            c02041.L$5 = null;
            c02041.label = 5;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title12, str6, list2, false, anonymousClass111, c02041, 8, null);
            if (objNewStreamResponse$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else if (i6 == 2) {
            boolean z2 = c02041.Z$0;
            String str42 = (String) c02041.L$2;
            String str43 = (String) c02041.L$1;
            TomatoMTLProvider tomatoMTLProvider9 = (TomatoMTLProvider) c02041.L$0;
            ResultKt.throwOnFailure(objNewStreamResponse$default);
            tomatoMTLProvider = tomatoMTLProvider9;
            zContains$default = z2;
            str29 = str43;
            str2 = str42;
            simpleManga = (SimpleManga) objNewStreamResponse$default;
            tomatoMTLProvider2 = tomatoMTLProvider;
            arrayList = new ArrayList();
            if (zContains$default) {
                try {
                    listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(str2, (CharSequence) "/garden/"), new String[]{"/"}, false, 0, 6, (Object) null);
                    if (listSplit$default.size() >= 2) {
                        str3 = (String) listSplit$default.get(1);
                        String strHexToString4 = tomatoMTLProvider2.hexToString(str3);
                        strResolveGardenSource = tomatoMTLProvider2.resolveGardenSource((String) listSplit$default.get(0), strHexToString4);
                        String str316 = tomatoMTLProvider2.gardenApiBase + "/source/" + strResolveGardenSource + "/chapters?url=" + URLEncoder.encode(strHexToString4, "UTF-8");
                        Requests app7 = MainAPIKt.getApp();
                        Map<String, String> headers7 = tomatoMTLProvider2.getHeaders();
                        c02041.L$0 = tomatoMTLProvider2;
                        c02041.L$1 = str29;
                        c02041.L$2 = simpleManga;
                        c02041.L$3 = arrayList;
                        c02041.L$4 = str3;
                        c02041.L$5 = strResolveGardenSource;
                        c02041.label = 3;
                        i = 0;
                        try {
                            obj = Requests.get$default(app7, str316, headers7, null, null, null, false, 0, null, 0L, null, false, null, c02041, 4092, null);
                            coroutine_suspended = coroutine_suspended;
                            if (obj == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            tomatoMTLProvider3 = tomatoMTLProvider2;
                            simpleManga2 = simpleManga;
                            objNewStreamResponse$default = obj;
                            str4 = str3;
                            str5 = strResolveGardenSource;
                            arrayList = arrayList;
                            JsonNode tree7 = tomatoMTLProvider3.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                            jsonNode = tree7.get("iv");
                            if (jsonNode != null) {
                                strAsText = jsonNode.asText();
                            } else {
                                strAsText = null;
                            }
                            jsonNode2 = tree7.get("enc");
                            if (jsonNode2 != null) {
                                strAsText2 = jsonNode2.asText();
                            } else {
                                strAsText2 = null;
                            }
                            if (strAsText != null) {
                                str19 = str29;
                                simpleManga4 = simpleManga2;
                            } else {
                                str19 = str29;
                                simpleManga4 = simpleManga2;
                            }
                            simpleManga = simpleManga4;
                            coroutine_suspended = coroutine_suspended;
                            list2 = arrayList;
                            tomatoMTLProvider5 = tomatoMTLProvider3;
                            str6 = str19;
                            if (list2.isEmpty()) {
                                return null;
                            }
                            String title13 = simpleManga.getTitle();
                            AnonymousClass10 anonymousClass112 = new AnonymousClass10(simpleManga, null);
                            c02041.L$0 = null;
                            c02041.L$1 = null;
                            c02041.L$2 = null;
                            c02041.L$3 = null;
                            c02041.L$4 = null;
                            c02041.L$5 = null;
                            c02041.label = 5;
                            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title13, str6, list2, false, anonymousClass112, c02041, 8, null);
                            if (objNewStreamResponse$default == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } catch (Exception unused) {
                            coroutine_suspended = coroutine_suspended;
                            tomatoMTLProvider3 = tomatoMTLProvider2;
                            simpleManga2 = simpleManga;
                            arrayList = arrayList;
                        }
                    } else {
                        list = arrayList;
                        tomatoMTLProvider4 = tomatoMTLProvider2;
                    }
                } catch (Exception unused2) {
                    tomatoMTLProvider3 = tomatoMTLProvider2;
                    simpleManga2 = simpleManga;
                }
                coroutine_suspended = coroutine_suspended;
                list2 = arrayList;
                simpleManga = simpleManga2;
                tomatoMTLProvider5 = tomatoMTLProvider3;
                str6 = str29;
                if (list2.isEmpty()) {
                    return null;
                }
                String title14 = simpleManga.getTitle();
                AnonymousClass10 anonymousClass113 = new AnonymousClass10(simpleManga, null);
                c02041.L$0 = null;
                c02041.L$1 = null;
                c02041.L$2 = null;
                c02041.L$3 = null;
                c02041.L$4 = null;
                c02041.L$5 = null;
                c02041.label = 5;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title14, str6, list2, false, anonymousClass113, c02041, 8, null);
                if (objNewStreamResponse$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                i2 = 0;
                try {
                    str8 = (String) CollectionsKt.firstOrNull(StringsKt.split$default((CharSequence) StringsKt.removePrefix(str2, (CharSequence) str36), new String[]{"/"}, false, 0, 6, (Object) null));
                    str9 = str8;
                    if (str9 != null && !StringsKt.isBlank(str9)) {
                        String str317 = tomatoMTLProvider2.getMainUrl() + "/catalog/" + str8;
                        Requests app8 = MainAPIKt.getApp();
                        Map<String, String> headers8 = tomatoMTLProvider2.getHeaders();
                        tomatoMTLProvider6 = tomatoMTLProvider2;
                        try {
                            c02041.L$0 = tomatoMTLProvider6;
                            c02041.L$1 = str29;
                            c02041.L$2 = simpleManga;
                            try {
                                c02041.L$3 = arrayList;
                                c02041.L$4 = str8;
                                c02041.label = 4;
                                str10 = "/";
                                str11 = str34;
                                str12 = str32;
                                str13 = "Chapter ";
                                list3 = arrayList;
                                str14 = "chapters";
                                tomatoMTLProvider6 = tomatoMTLProvider6;
                                str15 = "data";
                                str16 = "enc";
                                str17 = "iv";
                                try {
                                    obj2 = Requests.get$default(app8, str317, headers8, null, null, null, false, 0, null, 0L, null, false, null, c02041, 4092, null);
                                    coroutine_suspended = coroutine_suspended;
                                    if (obj2 == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    str7 = str29;
                                    simpleManga3 = simpleManga;
                                    objNewStreamResponse$default = obj2;
                                    list2 = list3;
                                    tomatoMTLProvider7 = tomatoMTLProvider6;
                                    str18 = str8;
                                    tree2 = tomatoMTLProvider7.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                                    if (!tree2.isArray()) {
                                        if (tree2.isObject()) {
                                            jsonNode5 = tree2.get(str17);
                                            if (jsonNode5 != null) {
                                                strAsText4 = jsonNode5.asText();
                                            } else {
                                                strAsText4 = null;
                                            }
                                            jsonNode6 = tree2.get(str16);
                                            if (jsonNode6 != null) {
                                                strAsText5 = jsonNode6.asText();
                                            } else {
                                                strAsText5 = null;
                                            }
                                            if (strAsText4 != null) {
                                                str23 = str14;
                                                tree3 = tree2.get(str15);
                                                if (tree3 == null) {
                                                    tree3 = tree2.get(str23);
                                                }
                                                tree2 = tree3;
                                            } else {
                                                str23 = str14;
                                                tree3 = tree2.get(str15);
                                                if (tree3 == null) {
                                                    tree3 = tree2.get(str23);
                                                }
                                                tree2 = tree3;
                                            }
                                        } else {
                                            tree2 = null;
                                        }
                                    }
                                    arrayList2 = new ArrayList();
                                    arrayList3 = new ArrayList();
                                    if (tree2 != null) {
                                        it2 = tree2.iterator();
                                        i4 = i2;
                                        while (it2.hasNext()) {
                                            JsonNode next4 = it2.next();
                                            i5 = i4 + 1;
                                            if (i4 < 0) {
                                                CollectionsKt.throwIndexOverflow();
                                            }
                                            jsonNode7 = next4;
                                            String str318 = str11;
                                            jsonNode8 = jsonNode7.get(str318);
                                            if (jsonNode8 != null) {
                                                str24 = str12;
                                                jsonNode9 = jsonNode7.get(str24);
                                                if (jsonNode9 != null) {
                                                    strAsText6 = jsonNode9.asText();
                                                } else {
                                                    strAsText6 = null;
                                                }
                                                if (strAsText6 == null) {
                                                    strAsText6 = str13 + i5;
                                                }
                                                str25 = strAsText6;
                                            } else {
                                                str24 = str12;
                                                jsonNode9 = jsonNode7.get(str24);
                                                if (jsonNode9 != null) {
                                                    strAsText6 = jsonNode9.asText();
                                                } else {
                                                    strAsText6 = null;
                                                }
                                                if (strAsText6 == null) {
                                                    strAsText6 = str13 + i5;
                                                }
                                                str25 = strAsText6;
                                            }
                                            jsonNode10 = jsonNode7.get("id");
                                            if (jsonNode10 != null) {
                                                jsonNode11 = jsonNode7.get("item_id");
                                                if (jsonNode11 != null) {
                                                    strAsText7 = jsonNode11.asText();
                                                } else {
                                                    strAsText7 = null;
                                                }
                                                if (strAsText7 != null) {
                                                    str26 = str13;
                                                    it3 = it2;
                                                    strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                                        @Override // kotlin.jvm.functions.Function1
                                                        public final CharSequence invoke(MatchResult matchResult) {
                                                            Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                            return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                                        }
                                                    }), "\\/", "/", false, 4, (Object) null);
                                                    String strCleanHtml13 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                                    SimpleChapter simpleChapter15 = new SimpleChapter();
                                                    simpleManga5 = simpleManga3;
                                                    str28 = str36;
                                                    StringBuilder sbAppend13 = new StringBuilder().append(str28).append(str18);
                                                    str27 = str10;
                                                    simpleChapter15.setUrl(sbAppend13.append(str27).append(strAsText7).toString());
                                                    simpleChapter15.setName(strCleanHtml13);
                                                    simpleChapter15.setChapter_number(i5);
                                                    arrayList2.add(simpleChapter15);
                                                    arrayList3.add(strCleanHtml13);
                                                } else {
                                                    jsonNode12 = jsonNode7.get("chapter_id");
                                                    if (jsonNode12 != null) {
                                                        strAsText8 = jsonNode12.asText();
                                                    } else {
                                                        strAsText8 = null;
                                                    }
                                                    if (strAsText8 == null) {
                                                        str26 = str13;
                                                        it3 = it2;
                                                        simpleManga5 = simpleManga3;
                                                        str27 = str10;
                                                        str28 = str36;
                                                    } else {
                                                        strAsText7 = strAsText8;
                                                        str26 = str13;
                                                        it3 = it2;
                                                        strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                                            @Override // kotlin.jvm.functions.Function1
                                                            public final CharSequence invoke(MatchResult matchResult) {
                                                                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                                return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                                            }
                                                        }), "\\/", "/", false, 4, (Object) null);
                                                        String strCleanHtml14 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                                        SimpleChapter simpleChapter16 = new SimpleChapter();
                                                        simpleManga5 = simpleManga3;
                                                        str28 = str36;
                                                        StringBuilder sbAppend14 = new StringBuilder().append(str28).append(str18);
                                                        str27 = str10;
                                                        simpleChapter16.setUrl(sbAppend14.append(str27).append(strAsText7).toString());
                                                        simpleChapter16.setName(strCleanHtml14);
                                                        simpleChapter16.setChapter_number(i5);
                                                        arrayList2.add(simpleChapter16);
                                                        arrayList3.add(strCleanHtml14);
                                                    }
                                                }
                                            } else {
                                                jsonNode11 = jsonNode7.get("item_id");
                                                if (jsonNode11 != null) {
                                                    strAsText7 = jsonNode11.asText();
                                                } else {
                                                    strAsText7 = null;
                                                }
                                                if (strAsText7 != null) {
                                                    str26 = str13;
                                                    it3 = it2;
                                                    strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                                        @Override // kotlin.jvm.functions.Function1
                                                        public final CharSequence invoke(MatchResult matchResult) {
                                                            Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                            return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                                        }
                                                    }), "\\/", "/", false, 4, (Object) null);
                                                    String strCleanHtml15 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                                    SimpleChapter simpleChapter17 = new SimpleChapter();
                                                    simpleManga5 = simpleManga3;
                                                    str28 = str36;
                                                    StringBuilder sbAppend15 = new StringBuilder().append(str28).append(str18);
                                                    str27 = str10;
                                                    simpleChapter17.setUrl(sbAppend15.append(str27).append(strAsText7).toString());
                                                    simpleChapter17.setName(strCleanHtml15);
                                                    simpleChapter17.setChapter_number(i5);
                                                    arrayList2.add(simpleChapter17);
                                                    arrayList3.add(strCleanHtml15);
                                                } else {
                                                    jsonNode12 = jsonNode7.get("chapter_id");
                                                    if (jsonNode12 != null) {
                                                        strAsText8 = jsonNode12.asText();
                                                    } else {
                                                        strAsText8 = null;
                                                    }
                                                    if (strAsText8 == null) {
                                                        str26 = str13;
                                                        it3 = it2;
                                                        simpleManga5 = simpleManga3;
                                                        str27 = str10;
                                                        str28 = str36;
                                                    } else {
                                                        strAsText7 = strAsText8;
                                                        str26 = str13;
                                                        it3 = it2;
                                                        strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                                            @Override // kotlin.jvm.functions.Function1
                                                            public final CharSequence invoke(MatchResult matchResult) {
                                                                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                                return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                                            }
                                                        }), "\\/", "/", false, 4, (Object) null);
                                                        String strCleanHtml16 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                                        SimpleChapter simpleChapter18 = new SimpleChapter();
                                                        simpleManga5 = simpleManga3;
                                                        str28 = str36;
                                                        StringBuilder sbAppend16 = new StringBuilder().append(str28).append(str18);
                                                        str27 = str10;
                                                        simpleChapter18.setUrl(sbAppend16.append(str27).append(strAsText7).toString());
                                                        simpleChapter18.setName(strCleanHtml16);
                                                        simpleChapter18.setChapter_number(i5);
                                                        arrayList2.add(simpleChapter18);
                                                        arrayList3.add(strCleanHtml16);
                                                    }
                                                }
                                            }
                                            it2 = it3;
                                            str10 = str27;
                                            str36 = str28;
                                            str11 = str318;
                                            str12 = str24;
                                            str18 = str18;
                                            str13 = str26;
                                            simpleManga3 = simpleManga5;
                                            i4 = i5;
                                        }
                                        simpleManga5 = simpleManga3;
                                        Unit unit4 = Unit.INSTANCE;
                                    } else {
                                        simpleManga5 = simpleManga3;
                                    }
                                    if (!arrayList2.isEmpty()) {
                                        arrayList4 = arrayList3;
                                        if (arrayList4 instanceof Collection) {
                                            it = arrayList4.iterator();
                                            while (it.hasNext()) {
                                                if (tomatoMTLProvider7.needsTranslation((String) it.next())) {
                                                    listTranslateTitles = tomatoMTLProvider7.translateTitles(arrayList3);
                                                    i3 = i2;
                                                    while (r2.hasNext()) {
                                                        int i13 = i3 + 1;
                                                        if (i3 < 0) {
                                                            CollectionsKt.throwIndexOverflow();
                                                        }
                                                        simpleChapter = (SimpleChapter) obj3;
                                                        if (i3 < listTranslateTitles.size()) {
                                                            simpleChapter.setName(listTranslateTitles.get(i3));
                                                        }
                                                        i3 = i13;
                                                    }
                                                    break;
                                                    break;
                                                }
                                            }
                                        } else {
                                            it = arrayList4.iterator();
                                            while (it.hasNext()) {
                                                if (tomatoMTLProvider7.needsTranslation((String) it.next())) {
                                                    listTranslateTitles = tomatoMTLProvider7.translateTitles(arrayList3);
                                                    i3 = i2;
                                                    while (r2.hasNext()) {
                                                        int i14 = i3 + 1;
                                                        if (i3 < 0) {
                                                            CollectionsKt.throwIndexOverflow();
                                                        }
                                                        simpleChapter = (SimpleChapter) obj3;
                                                        if (i3 < listTranslateTitles.size()) {
                                                            simpleChapter.setName(listTranslateTitles.get(i3));
                                                        }
                                                        i3 = i14;
                                                    }
                                                    break;
                                                    break;
                                                }
                                            }
                                        }
                                    }
                                    while (r0.hasNext()) {
                                        list2.add(MainAPIKt.newChapterData$default(tomatoMTLProvider7, simpleChapter6.getName(), MainAPIKt.fixUrl(tomatoMTLProvider7, simpleChapter6.getUrl()), false, null, 12, null));
                                    }
                                    simpleManga = simpleManga5;
                                    str6 = str7;
                                    tomatoMTLProvider5 = tomatoMTLProvider7;
                                    if (list2.isEmpty()) {
                                        return null;
                                    }
                                    String title15 = simpleManga.getTitle();
                                    AnonymousClass10 anonymousClass114 = new AnonymousClass10(simpleManga, null);
                                    c02041.L$0 = null;
                                    c02041.L$1 = null;
                                    c02041.L$2 = null;
                                    c02041.L$3 = null;
                                    c02041.L$4 = null;
                                    c02041.L$5 = null;
                                    c02041.label = 5;
                                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title15, str6, list2, false, anonymousClass114, c02041, 8, null);
                                    if (objNewStreamResponse$default == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                } catch (Exception unused3) {
                                    coroutine_suspended = coroutine_suspended;
                                    str7 = str29;
                                    simpleManga3 = simpleManga;
                                    list2 = list3;
                                    tomatoMTLProvider7 = tomatoMTLProvider6;
                                    simpleManga = simpleManga3;
                                    str6 = str7;
                                    tomatoMTLProvider5 = tomatoMTLProvider7;
                                    if (list2.isEmpty()) {
                                        return null;
                                    }
                                    String title16 = simpleManga.getTitle();
                                    AnonymousClass10 anonymousClass115 = new AnonymousClass10(simpleManga, null);
                                    c02041.L$0 = null;
                                    c02041.L$1 = null;
                                    c02041.L$2 = null;
                                    c02041.L$3 = null;
                                    c02041.L$4 = null;
                                    c02041.L$5 = null;
                                    c02041.label = 5;
                                    objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title16, str6, list2, false, anonymousClass115, c02041, 8, null);
                                    if (objNewStreamResponse$default == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    return objNewStreamResponse$default;
                                }
                            } catch (Exception unused4) {
                                list3 = arrayList;
                                coroutine_suspended = coroutine_suspended;
                                str7 = str29;
                                simpleManga3 = simpleManga;
                                list2 = list3;
                                tomatoMTLProvider7 = tomatoMTLProvider6;
                                simpleManga = simpleManga3;
                                str6 = str7;
                                tomatoMTLProvider5 = tomatoMTLProvider7;
                                if (list2.isEmpty()) {
                                    return null;
                                }
                                String title17 = simpleManga.getTitle();
                                AnonymousClass10 anonymousClass116 = new AnonymousClass10(simpleManga, null);
                                c02041.L$0 = null;
                                c02041.L$1 = null;
                                c02041.L$2 = null;
                                c02041.L$3 = null;
                                c02041.L$4 = null;
                                c02041.L$5 = null;
                                c02041.label = 5;
                                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title17, str6, list2, false, anonymousClass116, c02041, 8, null);
                                if (objNewStreamResponse$default == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                return objNewStreamResponse$default;
                            }
                        } catch (Exception unused5) {
                            list3 = arrayList;
                        }
                    }
                    tomatoMTLProvider4 = tomatoMTLProvider2;
                    list = arrayList;
                } catch (Exception unused6) {
                    tomatoMTLProvider6 = tomatoMTLProvider2;
                    coroutine_suspended = coroutine_suspended;
                    list3 = arrayList;
                }
            }
            str6 = str29;
            list2 = list;
            tomatoMTLProvider5 = tomatoMTLProvider4;
            if (list2.isEmpty()) {
                return null;
            }
            String title18 = simpleManga.getTitle();
            AnonymousClass10 anonymousClass117 = new AnonymousClass10(simpleManga, null);
            c02041.L$0 = null;
            c02041.L$1 = null;
            c02041.L$2 = null;
            c02041.L$3 = null;
            c02041.L$4 = null;
            c02041.L$5 = null;
            c02041.label = 5;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title18, str6, list2, false, anonymousClass117, c02041, 8, null);
            if (objNewStreamResponse$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else if (i6 == 3) {
            str5 = (String) c02041.L$5;
            str4 = (String) c02041.L$4;
            arrayList = (List) c02041.L$3;
            simpleManga2 = (SimpleManga) c02041.L$2;
            str29 = (String) c02041.L$1;
            tomatoMTLProvider3 = (TomatoMTLProvider) c02041.L$0;
            try {
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                i = 0;
                try {
                    JsonNode tree8 = tomatoMTLProvider3.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                    jsonNode = tree8.get("iv");
                    if (jsonNode != null) {
                        strAsText = jsonNode.asText();
                    } else {
                        strAsText = null;
                    }
                    jsonNode2 = tree8.get("enc");
                    if (jsonNode2 != null) {
                        strAsText2 = jsonNode2.asText();
                    } else {
                        strAsText2 = null;
                    }
                    if (strAsText != null || strAsText2 == null || (jsonNode3 = (tree = tomatoMTLProvider3.mapper.readTree(tomatoMTLProvider3.decryptContent(strAsText, strAsText2))).get("success")) == null || !jsonNode3.asBoolean()) {
                        str19 = str29;
                        simpleManga4 = simpleManga2;
                    } else {
                        JsonNode jsonNode13 = tree.get("data");
                        if (jsonNode13 == null) {
                            jsonNode13 = tree.get("chapters");
                        }
                        ArrayList<SimpleChapter> arrayList5 = new ArrayList();
                        ArrayList arrayList6 = new ArrayList();
                        if (jsonNode13 != null) {
                            Iterator<JsonNode> it4 = jsonNode13.iterator();
                            int i15 = i;
                            while (it4.hasNext()) {
                                JsonNode next5 = it4.next();
                                int i16 = i15 + 1;
                                if (i15 < 0) {
                                    CollectionsKt.throwIndexOverflow();
                                }
                                JsonNode jsonNode14 = next5;
                                simpleManga4 = simpleManga2;
                                str32 = str32;
                                try {
                                    JsonNode jsonNode15 = jsonNode14.get(str32);
                                    if (jsonNode15 != null) {
                                        try {
                                            String strAsText10 = jsonNode15.asText();
                                            if (strAsText10 == null) {
                                                str34 = str34;
                                                jsonNode4 = jsonNode14.get(str34);
                                                if (jsonNode4 != null) {
                                                    strAsText3 = jsonNode4.asText();
                                                } else {
                                                    strAsText3 = null;
                                                }
                                                if (strAsText3 == null) {
                                                    str30 = str30;
                                                    strAsText3 = str30 + i16;
                                                } else {
                                                    str30 = str30;
                                                }
                                                str20 = strAsText3;
                                            } else {
                                                str20 = strAsText10;
                                                str30 = str30;
                                            }
                                        } catch (Exception unused7) {
                                            simpleManga2 = simpleManga4;
                                            coroutine_suspended = coroutine_suspended;
                                            list2 = arrayList;
                                            simpleManga = simpleManga2;
                                            tomatoMTLProvider5 = tomatoMTLProvider3;
                                            str6 = str29;
                                            if (list2.isEmpty()) {
                                                return null;
                                            }
                                            String title19 = simpleManga.getTitle();
                                            AnonymousClass10 anonymousClass118 = new AnonymousClass10(simpleManga, null);
                                            c02041.L$0 = null;
                                            c02041.L$1 = null;
                                            c02041.L$2 = null;
                                            c02041.L$3 = null;
                                            c02041.L$4 = null;
                                            c02041.L$5 = null;
                                            c02041.label = 5;
                                            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title19, str6, list2, false, anonymousClass118, c02041, 8, null);
                                            if (objNewStreamResponse$default == coroutine_suspended) {
                                                return coroutine_suspended;
                                            }
                                            return objNewStreamResponse$default;
                                        }
                                    } else {
                                        str34 = str34;
                                        jsonNode4 = jsonNode14.get(str34);
                                        if (jsonNode4 != null) {
                                            strAsText3 = jsonNode4.asText();
                                        } else {
                                            strAsText3 = null;
                                        }
                                        if (strAsText3 == null) {
                                            str30 = str30;
                                            strAsText3 = str30 + i16;
                                        } else {
                                            str30 = str30;
                                        }
                                        str20 = strAsText3;
                                    }
                                    String strCleanHtml17 = tomatoMTLProvider3.cleanHtml(str20);
                                    JsonNode jsonNode16 = jsonNode14.get("url");
                                    String strAsText11 = jsonNode16 != null ? jsonNode16.asText() : null;
                                    if (strAsText11 == null) {
                                        str19 = str29;
                                        str22 = str35;
                                        str21 = str33;
                                    } else {
                                        Intrinsics.checkNotNull(strAsText11);
                                        SimpleChapter simpleChapter19 = new SimpleChapter();
                                        str19 = str29;
                                        String str44 = str31;
                                        try {
                                            str31 = str44;
                                            str21 = str33;
                                            str22 = str35;
                                            simpleChapter19.setUrl(str21 + str5 + str22 + str4 + str22 + URLEncoder.encode(strAsText11, str44) + "-" + i15);
                                            simpleChapter19.setName(strCleanHtml17);
                                            simpleChapter19.setChapter_number(i16);
                                            arrayList5.add(simpleChapter19);
                                            arrayList6.add(strCleanHtml17);
                                        } catch (Exception unused8) {
                                            simpleManga2 = simpleManga4;
                                            str29 = str19;
                                        }
                                    }
                                    str29 = str19;
                                    str33 = str21;
                                    str35 = str22;
                                    i15 = i16;
                                    it4 = it4;
                                    simpleManga2 = simpleManga4;
                                } catch (Exception unused9) {
                                }
                            }
                            str19 = str29;
                            simpleManga4 = simpleManga2;
                            Unit unit5 = Unit.INSTANCE;
                        } else {
                            str19 = str29;
                            simpleManga4 = simpleManga2;
                        }
                        if (!arrayList5.isEmpty()) {
                            ArrayList arrayList7 = arrayList6;
                            if (!(arrayList7 instanceof Collection) || !arrayList7.isEmpty()) {
                                Iterator it5 = arrayList7.iterator();
                                while (it5.hasNext()) {
                                    if (tomatoMTLProvider3.needsTranslation((String) it5.next())) {
                                        try {
                                            List<String> listTranslateTitles2 = tomatoMTLProvider3.translateTitles(arrayList6);
                                            int i17 = i;
                                            for (Object obj4 : arrayList5) {
                                                int i18 = i17 + 1;
                                                if (i17 < 0) {
                                                    CollectionsKt.throwIndexOverflow();
                                                }
                                                SimpleChapter simpleChapter20 = (SimpleChapter) obj4;
                                                if (i17 < listTranslateTitles2.size()) {
                                                    simpleChapter20.setName(listTranslateTitles2.get(i17));
                                                }
                                                i17 = i18;
                                            }
                                            break;
                                        } catch (Exception unused10) {
                                        }
                                    }
                                }
                            }
                        }
                        for (SimpleChapter simpleChapter21 : arrayList5) {
                            arrayList.add(MainAPIKt.newChapterData$default(tomatoMTLProvider3, simpleChapter21.getName(), MainAPIKt.fixUrl(tomatoMTLProvider3, simpleChapter21.getUrl()), false, null, 12, null));
                        }
                    }
                    simpleManga = simpleManga4;
                    coroutine_suspended = coroutine_suspended;
                    list2 = arrayList;
                    tomatoMTLProvider5 = tomatoMTLProvider3;
                    str6 = str19;
                } catch (Exception unused11) {
                }
            } catch (Exception unused12) {
            }
            if (list2.isEmpty()) {
                return null;
            }
            String title110 = simpleManga.getTitle();
            AnonymousClass10 anonymousClass119 = new AnonymousClass10(simpleManga, null);
            c02041.L$0 = null;
            c02041.L$1 = null;
            c02041.L$2 = null;
            c02041.L$3 = null;
            c02041.L$4 = null;
            c02041.L$5 = null;
            c02041.label = 5;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title110, str6, list2, false, anonymousClass119, c02041, 8, null);
            if (objNewStreamResponse$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else if (i6 == 4) {
            str18 = (String) c02041.L$4;
            list2 = (List) c02041.L$3;
            simpleManga3 = (SimpleManga) c02041.L$2;
            str7 = (String) c02041.L$1;
            tomatoMTLProvider7 = (TomatoMTLProvider) c02041.L$0;
            try {
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str12 = str32;
                str13 = "Chapter ";
                str10 = "/";
                str14 = "chapters";
                str15 = "data";
                str11 = str34;
                str16 = "enc";
                str17 = "iv";
                coroutine_suspended = coroutine_suspended;
                i2 = 0;
                try {
                    tree2 = tomatoMTLProvider7.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText());
                    if (!tree2.isArray()) {
                        if (tree2.isObject()) {
                            try {
                                jsonNode5 = tree2.get(str17);
                                if (jsonNode5 != null) {
                                    strAsText4 = jsonNode5.asText();
                                } else {
                                    strAsText4 = null;
                                }
                                jsonNode6 = tree2.get(str16);
                                if (jsonNode6 != null) {
                                    strAsText5 = jsonNode6.asText();
                                } else {
                                    strAsText5 = null;
                                }
                                if (strAsText4 != null || strAsText5 == null) {
                                    str23 = str14;
                                    tree3 = tree2.get(str15);
                                    if (tree3 == null) {
                                        tree3 = tree2.get(str23);
                                    }
                                } else {
                                    tree3 = tomatoMTLProvider7.mapper.readTree(tomatoMTLProvider7.decryptContent(strAsText4, strAsText5));
                                    if (!tree3.isArray()) {
                                        JsonNode jsonNode17 = tree3.get(str15);
                                        if (jsonNode17 == null) {
                                            tree3 = tree3.get(str14);
                                        } else {
                                            tree2 = jsonNode17;
                                        }
                                    }
                                }
                                tree2 = tree3;
                            } catch (Exception unused13) {
                                simpleManga = simpleManga3;
                                str6 = str7;
                                tomatoMTLProvider5 = tomatoMTLProvider7;
                                if (list2.isEmpty()) {
                                    return null;
                                }
                                String title111 = simpleManga.getTitle();
                                AnonymousClass10 anonymousClass1110 = new AnonymousClass10(simpleManga, null);
                                c02041.L$0 = null;
                                c02041.L$1 = null;
                                c02041.L$2 = null;
                                c02041.L$3 = null;
                                c02041.L$4 = null;
                                c02041.L$5 = null;
                                c02041.label = 5;
                                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title111, str6, list2, false, anonymousClass1110, c02041, 8, null);
                                if (objNewStreamResponse$default == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                return objNewStreamResponse$default;
                            }
                        } else {
                            tree2 = null;
                        }
                    }
                    arrayList2 = new ArrayList();
                    arrayList3 = new ArrayList();
                    if (tree2 != null) {
                        it2 = tree2.iterator();
                        i4 = i2;
                        while (it2.hasNext()) {
                            JsonNode next6 = it2.next();
                            i5 = i4 + 1;
                            if (i4 < 0) {
                                CollectionsKt.throwIndexOverflow();
                            }
                            jsonNode7 = next6;
                            String str319 = str11;
                            jsonNode8 = jsonNode7.get(str319);
                            if (jsonNode8 != null || (strAsText9 = jsonNode8.asText()) == null) {
                                str24 = str12;
                                jsonNode9 = jsonNode7.get(str24);
                                if (jsonNode9 != null) {
                                    strAsText6 = jsonNode9.asText();
                                } else {
                                    strAsText6 = null;
                                }
                                if (strAsText6 == null) {
                                    strAsText6 = str13 + i5;
                                }
                                str25 = strAsText6;
                            } else {
                                str25 = strAsText9;
                                str24 = str12;
                            }
                            jsonNode10 = jsonNode7.get("id");
                            if (jsonNode10 != null || (strAsText7 = jsonNode10.asText()) == null) {
                                jsonNode11 = jsonNode7.get("item_id");
                                if (jsonNode11 != null) {
                                    strAsText7 = jsonNode11.asText();
                                } else {
                                    strAsText7 = null;
                                }
                                if (strAsText7 != null) {
                                    try {
                                        str26 = str13;
                                        try {
                                            it3 = it2;
                                            try {
                                                strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                                    @Override // kotlin.jvm.functions.Function1
                                                    public final CharSequence invoke(MatchResult matchResult) {
                                                        Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                        return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                                    }
                                                }), "\\/", "/", false, 4, (Object) null);
                                            } catch (Exception unused14) {
                                                strReplace$default = StringsKt.replace$default(str25, "\\/", "/", false, 4, (Object) null);
                                            }
                                        } catch (Exception unused15) {
                                            it3 = it2;
                                            strReplace$default = StringsKt.replace$default(str25, "\\/", "/", false, 4, (Object) null);
                                            String strCleanHtml18 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                            SimpleChapter simpleChapter110 = new SimpleChapter();
                                            simpleManga5 = simpleManga3;
                                            str28 = str36;
                                            StringBuilder sbAppend17 = new StringBuilder().append(str28).append(str18);
                                            str27 = str10;
                                            simpleChapter110.setUrl(sbAppend17.append(str27).append(strAsText7).toString());
                                            simpleChapter110.setName(strCleanHtml18);
                                            simpleChapter110.setChapter_number(i5);
                                            arrayList2.add(simpleChapter110);
                                            arrayList3.add(strCleanHtml18);
                                            it2 = it3;
                                            str10 = str27;
                                            str36 = str28;
                                            str11 = str319;
                                            str12 = str24;
                                            str18 = str18;
                                            str13 = str26;
                                            simpleManga3 = simpleManga5;
                                            i4 = i5;
                                        }
                                    } catch (Exception unused16) {
                                        str26 = str13;
                                    }
                                    String strCleanHtml19 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                    SimpleChapter simpleChapter111 = new SimpleChapter();
                                    simpleManga5 = simpleManga3;
                                    str28 = str36;
                                    try {
                                        StringBuilder sbAppend18 = new StringBuilder().append(str28).append(str18);
                                        str27 = str10;
                                        simpleChapter111.setUrl(sbAppend18.append(str27).append(strAsText7).toString());
                                        simpleChapter111.setName(strCleanHtml19);
                                        simpleChapter111.setChapter_number(i5);
                                        arrayList2.add(simpleChapter111);
                                        arrayList3.add(strCleanHtml19);
                                    } catch (Exception unused17) {
                                        simpleManga3 = simpleManga5;
                                        simpleManga = simpleManga3;
                                        str6 = str7;
                                        tomatoMTLProvider5 = tomatoMTLProvider7;
                                        if (list2.isEmpty()) {
                                            return null;
                                        }
                                        String title112 = simpleManga.getTitle();
                                        AnonymousClass10 anonymousClass1111 = new AnonymousClass10(simpleManga, null);
                                        c02041.L$0 = null;
                                        c02041.L$1 = null;
                                        c02041.L$2 = null;
                                        c02041.L$3 = null;
                                        c02041.L$4 = null;
                                        c02041.L$5 = null;
                                        c02041.label = 5;
                                        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title112, str6, list2, false, anonymousClass1111, c02041, 8, null);
                                        if (objNewStreamResponse$default == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                        return objNewStreamResponse$default;
                                    }
                                } else {
                                    jsonNode12 = jsonNode7.get("chapter_id");
                                    if (jsonNode12 != null) {
                                        strAsText8 = jsonNode12.asText();
                                    } else {
                                        strAsText8 = null;
                                    }
                                    if (strAsText8 == null) {
                                        str26 = str13;
                                        it3 = it2;
                                        simpleManga5 = simpleManga3;
                                        str27 = str10;
                                        str28 = str36;
                                    } else {
                                        strAsText7 = strAsText8;
                                        str26 = str13;
                                        it3 = it2;
                                        strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                            @Override // kotlin.jvm.functions.Function1
                                            public final CharSequence invoke(MatchResult matchResult) {
                                                Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                                return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                            }
                                        }), "\\/", "/", false, 4, (Object) null);
                                        String strCleanHtml110 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                        SimpleChapter simpleChapter112 = new SimpleChapter();
                                        simpleManga5 = simpleManga3;
                                        str28 = str36;
                                        StringBuilder sbAppend19 = new StringBuilder().append(str28).append(str18);
                                        str27 = str10;
                                        simpleChapter112.setUrl(sbAppend19.append(str27).append(strAsText7).toString());
                                        simpleChapter112.setName(strCleanHtml110);
                                        simpleChapter112.setChapter_number(i5);
                                        arrayList2.add(simpleChapter112);
                                        arrayList3.add(strCleanHtml110);
                                    }
                                }
                            } else {
                                str26 = str13;
                                it3 = it2;
                                strReplace$default = StringsKt.replace$default(new Regex("\\\\u([0-9a-fA-F]{4})").replace(str25, new Function1<MatchResult, CharSequence>() { // from class: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1
                                    @Override // kotlin.jvm.functions.Function1
                                    public final CharSequence invoke(MatchResult matchResult) {
                                        Intrinsics.checkNotNullParameter(matchResult, "matchResult");
                                        return String.valueOf((char) Integer.parseInt(matchResult.getGroupValues().get(1), CharsKt.checkRadix(16)));
                                    }
                                }), "\\/", "/", false, 4, (Object) null);
                                String strCleanHtml111 = tomatoMTLProvider7.cleanHtml(strReplace$default);
                                SimpleChapter simpleChapter113 = new SimpleChapter();
                                simpleManga5 = simpleManga3;
                                str28 = str36;
                                StringBuilder sbAppend110 = new StringBuilder().append(str28).append(str18);
                                str27 = str10;
                                simpleChapter113.setUrl(sbAppend110.append(str27).append(strAsText7).toString());
                                simpleChapter113.setName(strCleanHtml111);
                                simpleChapter113.setChapter_number(i5);
                                arrayList2.add(simpleChapter113);
                                arrayList3.add(strCleanHtml111);
                            }
                            it2 = it3;
                            str10 = str27;
                            str36 = str28;
                            str11 = str319;
                            str12 = str24;
                            str18 = str18;
                            str13 = str26;
                            simpleManga3 = simpleManga5;
                            i4 = i5;
                        }
                        simpleManga5 = simpleManga3;
                        Unit unit6 = Unit.INSTANCE;
                    } else {
                        simpleManga5 = simpleManga3;
                    }
                    if (!arrayList2.isEmpty()) {
                        arrayList4 = arrayList3;
                        if ((arrayList4 instanceof Collection) || !arrayList4.isEmpty()) {
                            it = arrayList4.iterator();
                            while (it.hasNext()) {
                                if (tomatoMTLProvider7.needsTranslation((String) it.next())) {
                                    try {
                                        listTranslateTitles = tomatoMTLProvider7.translateTitles(arrayList3);
                                        i3 = i2;
                                        while (r2.hasNext()) {
                                            int i19 = i3 + 1;
                                            if (i3 < 0) {
                                                CollectionsKt.throwIndexOverflow();
                                            }
                                            simpleChapter = (SimpleChapter) obj3;
                                            if (i3 < listTranslateTitles.size()) {
                                                simpleChapter.setName(listTranslateTitles.get(i3));
                                            }
                                            i3 = i19;
                                        }
                                        break;
                                    } catch (Exception unused18) {
                                    }
                                }
                            }
                        }
                    }
                    while (r0.hasNext()) {
                        list2.add(MainAPIKt.newChapterData$default(tomatoMTLProvider7, simpleChapter6.getName(), MainAPIKt.fixUrl(tomatoMTLProvider7, simpleChapter6.getUrl()), false, null, 12, null));
                    }
                    simpleManga = simpleManga5;
                } catch (Exception unused19) {
                }
            } catch (Exception unused20) {
                coroutine_suspended = coroutine_suspended;
                simpleManga = simpleManga3;
                str6 = str7;
                tomatoMTLProvider5 = tomatoMTLProvider7;
                if (list2.isEmpty()) {
                    return null;
                }
                String title113 = simpleManga.getTitle();
                AnonymousClass10 anonymousClass1112 = new AnonymousClass10(simpleManga, null);
                c02041.L$0 = null;
                c02041.L$1 = null;
                c02041.L$2 = null;
                c02041.L$3 = null;
                c02041.L$4 = null;
                c02041.L$5 = null;
                c02041.label = 5;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title113, str6, list2, false, anonymousClass1112, c02041, 8, null);
                if (objNewStreamResponse$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return objNewStreamResponse$default;
            }
            str6 = str7;
            tomatoMTLProvider5 = tomatoMTLProvider7;
            if (list2.isEmpty()) {
                return null;
            }
            String title114 = simpleManga.getTitle();
            AnonymousClass10 anonymousClass1113 = new AnonymousClass10(simpleManga, null);
            c02041.L$0 = null;
            c02041.L$1 = null;
            c02041.L$2 = null;
            c02041.L$3 = null;
            c02041.L$4 = null;
            c02041.L$5 = null;
            c02041.label = 5;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(tomatoMTLProvider5, title114, str6, list2, false, anonymousClass1113, c02041, 8, null);
            if (objNewStreamResponse$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 5) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(objNewStreamResponse$default);
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.TomatoMTLProvider$load$10, reason: invalid class name */
    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.TomatoMTLProvider$load$10", f = "TomatoMTLProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass10 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ SimpleManga $manga;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass10(SimpleManga simpleManga, Continuation<? super AnonymousClass10> continuation) {
            super(2, continuation);
            this.$manga = simpleManga;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass10 anonymousClass10 = new AnonymousClass10(this.$manga, continuation);
            anonymousClass10.L$0 = obj;
            return anonymousClass10;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass10) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            StreamResponse streamResponse = (StreamResponse) this.L$0;
            streamResponse.setPosterUrl(this.$manga.getThumbnail_url());
            streamResponse.setSynopsis(this.$manga.getDescription());
            streamResponse.setAuthor(this.$manga.getAuthor());
            streamResponse.setStatus(this.$manga.getStatus());
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0140  */
    /* JADX WARN: Code duplicated, block: B:33:0x0145  */
    /* JADX WARN: Code duplicated, block: B:36:0x014e  */
    /* JADX WARN: Code duplicated, block: B:37:0x0153  */
    /* JADX WARN: Code duplicated, block: B:73:0x022d  */
    /* JADX WARN: Code duplicated, block: B:76:0x0239  */
    /* JADX WARN: Code duplicated, block: B:77:0x023e  */
    /* JADX WARN: Code duplicated, block: B:79:0x024a  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:80:0x024f  */
    /* JADX WARN: Code duplicated, block: B:83:0x0253  */
    /* JADX WARN: Code duplicated, block: B:86:0x025d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:88:0x025f  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C02051 c02051;
        Object obj;
        TomatoMTLProvider tomatoMTLProvider;
        Object obj2;
        TomatoMTLProvider tomatoMTLProvider2;
        JsonNode jsonNode;
        String strAsText;
        JsonNode jsonNode2;
        String strAsText2;
        String strAsText3;
        JsonNode jsonNode3;
        JsonNode jsonNode4;
        String text;
        MatchResult matchResultFind$default;
        String strSanitizeChapterContent;
        boolean z;
        String strDecryptContent;
        Element elementSelectFirst;
        String strHtml;
        String translationMode;
        if (continuation instanceof C02051) {
            c02051 = (C02051) continuation;
            if ((c02051.label & Integer.MIN_VALUE) != 0) {
                c02051.label -= Integer.MIN_VALUE;
            } else {
                c02051 = new C02051(continuation);
            }
        } else {
            c02051 = new C02051(continuation);
        }
        Object obj3 = c02051.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02051.label;
        if (i != 0) {
            if (i == 1) {
                tomatoMTLProvider2 = (TomatoMTLProvider) c02051.L$0;
                ResultKt.throwOnFailure(obj3);
                obj2 = obj3;
                JsonNode tree = tomatoMTLProvider2.mapper.readTree(((NiceResponse) obj2).getText());
                jsonNode = tree.get("iv");
                if (jsonNode != null) {
                    strAsText = jsonNode.asText();
                } else {
                    strAsText = null;
                }
                jsonNode2 = tree.get("enc");
                if (jsonNode2 != null) {
                    strAsText2 = jsonNode2.asText();
                } else {
                    strAsText2 = null;
                }
                if (strAsText != null || strAsText2 == null) {
                    return null;
                }
                JsonNode jsonNode5 = tomatoMTLProvider2.mapper.readTree(tomatoMTLProvider2.decryptContent(strAsText, strAsText2)).get("data");
                if (jsonNode5 == null || (jsonNode4 = jsonNode5.get("content")) == null || (strAsText3 = jsonNode4.asText()) == null) {
                    strAsText3 = (jsonNode5 == null || (jsonNode3 = jsonNode5.get("text")) == null) ? null : jsonNode3.asText();
                }
                String str2 = strAsText3;
                if (str2 == null || StringsKt.isBlank(str2)) {
                    return null;
                }
                String strSanitizeChapterContent2 = tomatoMTLProvider2.sanitizeChapterContent(strAsText3);
                String translationMode2 = tomatoMTLProvider2.getTranslationMode();
                if (!Intrinsics.areEqual(translationMode2, "none") && tomatoMTLProvider2.needsTranslation(strSanitizeChapterContent2)) {
                    return tomatoMTLProvider2.translateContent(strSanitizeChapterContent2, translationMode2);
                }
                return tomatoMTLProvider2.formatContent(strSanitizeChapterContent2);
            }
            if (i != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            tomatoMTLProvider = (TomatoMTLProvider) c02051.L$0;
            ResultKt.throwOnFailure(obj3);
            obj = obj3;
            text = ((NiceResponse) obj).getText();
            String str3 = text;
            matchResultFind$default = Regex.find$default(new Regex("[\"']iv[\"']\\s*:\\s*[\"']([^\"']+)[\"']"), str3, 0, 2, null);
            MatchResult matchResultFind$default2 = Regex.find$default(new Regex("[\"']enc[\"']\\s*:\\s*[\"']([^\"']+)[\"']"), str3, 0, 2, null);
            strSanitizeChapterContent = "";
            if (matchResultFind$default != null || matchResultFind$default2 == null) {
                z = true;
                strDecryptContent = "";
            } else {
                z = true;
                strDecryptContent = tomatoMTLProvider.decryptContent(matchResultFind$default.getGroupValues().get(1), matchResultFind$default2.getGroupValues().get(1));
            }
            if (StringsKt.isBlank(strDecryptContent) ^ z) {
                strSanitizeChapterContent = tomatoMTLProvider.sanitizeChapterContent(strDecryptContent);
            } else {
                elementSelectFirst = Jsoup.parse(text).selectFirst("#chapter-content, .chapter-content, #content, .content");
                if (elementSelectFirst != null) {
                    strHtml = elementSelectFirst.html();
                } else {
                    strHtml = null;
                }
                if (strHtml != null) {
                    strSanitizeChapterContent = strHtml;
                }
            }
            if (StringsKt.isBlank(strSanitizeChapterContent)) {
                return null;
            }
            translationMode = tomatoMTLProvider.getTranslationMode();
            if (Intrinsics.areEqual(translationMode, "none") && tomatoMTLProvider.needsTranslation(strSanitizeChapterContent)) {
                return tomatoMTLProvider.translateContent(strSanitizeChapterContent, translationMode);
            }
            return tomatoMTLProvider.formatContent(strSanitizeChapterContent);
        }
        ResultKt.throwOnFailure(obj3);
        String strSubstringAfter$default = StringsKt.substringAfter$default(str, getMainUrl(), (String) null, 2, (Object) null);
        if (StringsKt.contains$default((CharSequence) strSubstringAfter$default, (CharSequence) "/garden/", false, 2, (Object) null)) {
            List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(strSubstringAfter$default, (CharSequence) "/garden/"), new String[]{"/"}, false, 0, 6, (Object) null);
            if (listSplit$default.size() < 3) {
                return "Invalid chapter URL format";
            }
            String strResolveGardenSource = resolveGardenSource((String) listSplit$default.get(0), hexToString((String) listSplit$default.get(1)));
            String strDecode = (String) listSplit$default.get(2);
            int iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) strDecode, "-", 0, false, 6, (Object) null);
            if (iLastIndexOf$default > 0) {
                strDecode = strDecode.substring(0, iLastIndexOf$default);
                Intrinsics.checkNotNullExpressionValue(strDecode, "substring(...)");
            }
            try {
                strDecode = URLDecoder.decode(strDecode, "UTF-8");
            } catch (Exception unused) {
            }
            String str4 = this.gardenApiBase + "/source/" + strResolveGardenSource + "/chapter?url=" + URLEncoder.encode(strDecode, "UTF-8");
            Requests app = MainAPIKt.getApp();
            Map<String, String> headers = getHeaders();
            c02051.L$0 = this;
            c02051.label = 1;
            obj2 = Requests.get$default(app, str4, headers, null, null, null, false, 0, null, 0L, null, false, null, c02051, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            tomatoMTLProvider2 = this;
            JsonNode tree2 = tomatoMTLProvider2.mapper.readTree(((NiceResponse) obj2).getText());
            jsonNode = tree2.get("iv");
            if (jsonNode != null) {
                strAsText = jsonNode.asText();
            } else {
                strAsText = null;
            }
            jsonNode2 = tree2.get("enc");
            if (jsonNode2 != null) {
                strAsText2 = jsonNode2.asText();
            } else {
                strAsText2 = null;
            }
            if (strAsText != null) {
            }
            return null;
        }
        Requests app2 = MainAPIKt.getApp();
        Map<String, String> headers2 = getHeaders();
        c02051.L$0 = this;
        c02051.label = 2;
        obj = Requests.get$default(app2, str, headers2, null, null, null, false, 0, null, 0L, null, false, null, c02051, 4092, null);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        tomatoMTLProvider = this;
        text = ((NiceResponse) obj).getText();
        String str5 = text;
        matchResultFind$default = Regex.find$default(new Regex("[\"']iv[\"']\\s*:\\s*[\"']([^\"']+)[\"']"), str5, 0, 2, null);
        MatchResult matchResultFind$default3 = Regex.find$default(new Regex("[\"']enc[\"']\\s*:\\s*[\"']([^\"']+)[\"']"), str5, 0, 2, null);
        strSanitizeChapterContent = "";
        if (matchResultFind$default != null) {
            z = true;
            strDecryptContent = "";
        } else {
            z = true;
            strDecryptContent = "";
        }
        if (StringsKt.isBlank(strDecryptContent) ^ z) {
            strSanitizeChapterContent = tomatoMTLProvider.sanitizeChapterContent(strDecryptContent);
        } else {
            elementSelectFirst = Jsoup.parse(text).selectFirst("#chapter-content, .chapter-content, #content, .content");
            if (elementSelectFirst != null) {
                strHtml = elementSelectFirst.html();
            } else {
                strHtml = null;
            }
            if (strHtml != null) {
                strSanitizeChapterContent = strHtml;
            }
        }
        if (StringsKt.isBlank(strSanitizeChapterContent)) {
            return null;
        }
        translationMode = tomatoMTLProvider.getTranslationMode();
        if (Intrinsics.areEqual(translationMode, "none")) {
        }
        return tomatoMTLProvider.formatContent(strSanitizeChapterContent);
    }

    private final String sanitizeChapterContent(String raw) {
        String str = raw;
        if (StringsKt.isBlank(str)) {
            return "";
        }
        String strReplace = new Regex("\\{!-- PGC_VOICE:[\\s\\S]*? --\\}\\n[^\\n]*\\n", RegexOption.IGNORE_CASE).replace(StringsKt.replace$default(StringsKt.replace$default(new Regex("</img\\s*>", RegexOption.IGNORE_CASE).replace(str, ""), HTTP.CRLF, "\n", false, 4, (Object) null), " ", Separators.DEFAULT_ROOT_VALUE_SEPARATOR, false, 4, (Object) null), "");
        if (new Regex("<[a-z][\\s\\S]*>", RegexOption.IGNORE_CASE).containsMatchIn(strReplace)) {
            strReplace = Jsoup.parse(strReplace).body().text();
            Intrinsics.checkNotNullExpressionValue(strReplace, "text(...)");
        }
        String strUnescapeEntities = Parser.unescapeEntities(strReplace, false);
        Intrinsics.checkNotNullExpressionValue(strUnescapeEntities, "unescapeEntities(...)");
        List listSplit$default = StringsKt.split$default((CharSequence) strUnescapeEntities, new String[]{"\n"}, false, 0, 6, (Object) null);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSplit$default, 10));
        Iterator it = listSplit$default.iterator();
        while (it.hasNext()) {
            arrayList.add(StringsKt.trim((CharSequence) new Regex("\\s+").replace((String) it.next(), Separators.DEFAULT_ROOT_VALUE_SEPARATOR)).toString());
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (!StringsKt.isBlank((String) obj)) {
                arrayList2.add(obj);
            }
        }
        return CollectionsKt.joinToString$default(arrayList2, "\n", null, null, 0, null, null, 62, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B-\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0007J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J9\u0010\u0011\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\t¨\u0006\u0018"}, d2 = {"Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;", "", "id", "", "name", "baseUrl", "regexp", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getBaseUrl", "()Ljava/lang/String;", "getId", "getName", "getRegexp", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final /* data */ class SourceItem {
        private final String baseUrl;
        private final String id;
        private final String name;
        private final String regexp;

        public static /* synthetic */ SourceItem copy$default(SourceItem sourceItem, String str, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = sourceItem.id;
            }
            if ((i & 2) != 0) {
                str2 = sourceItem.name;
            }
            if ((i & 4) != 0) {
                str3 = sourceItem.baseUrl;
            }
            if ((i & 8) != 0) {
                str4 = sourceItem.regexp;
            }
            return sourceItem.copy(str, str2, str3, str4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getBaseUrl() {
            return this.baseUrl;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getRegexp() {
            return this.regexp;
        }

        public final SourceItem copy(String id, String name, String baseUrl, String regexp) {
            return new SourceItem(id, name, baseUrl, regexp);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SourceItem)) {
                return false;
            }
            SourceItem sourceItem = (SourceItem) other;
            return Intrinsics.areEqual(this.id, sourceItem.id) && Intrinsics.areEqual(this.name, sourceItem.name) && Intrinsics.areEqual(this.baseUrl, sourceItem.baseUrl) && Intrinsics.areEqual(this.regexp, sourceItem.regexp);
        }

        public int hashCode() {
            String str = this.id;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.name;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.baseUrl;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.regexp;
            return iHashCode3 + (str4 != null ? str4.hashCode() : 0);
        }

        public String toString() {
            return "SourceItem(id=" + this.id + ", name=" + this.name + ", baseUrl=" + this.baseUrl + ", regexp=" + this.regexp + ")";
        }

        public SourceItem(String str, String str2, String str3, String str4) {
            this.id = str;
            this.name = str2;
            this.baseUrl = str3;
            this.regexp = str4;
        }

        public final String getId() {
            return this.id;
        }

        public final String getName() {
            return this.name;
        }

        public final String getBaseUrl() {
            return this.baseUrl;
        }

        public final String getRegexp() {
            return this.regexp;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u000e\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u001c\u0010\t\u001a\u0004\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u0006\"\u0004\b\u000b\u0010\bR\u001a\u0010\f\u001a\u00020\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u001c\u0010\u0012\u001a\u0004\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u0006\"\u0004\b\u0014\u0010\bR\u001a\u0010\u0015\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u0006\"\u0004\b\u0017\u0010\bR\u001a\u0010\u0018\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0019\u0010\u0006\"\u0004\b\u001a\u0010\b¨\u0006\u001b"}, d2 = {"Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;", "", "()V", "author", "", "getAuthor", "()Ljava/lang/String;", "setAuthor", "(Ljava/lang/String;)V", "description", "getDescription", "setDescription", NotificationCompat.CATEGORY_STATUS, "Lcom/lagradost/quicknovel/ReleaseStatus;", "getStatus", "()Lcom/lagradost/quicknovel/ReleaseStatus;", "setStatus", "(Lcom/lagradost/quicknovel/ReleaseStatus;)V", "thumbnail_url", "getThumbnail_url", "setThumbnail_url", "title", "getTitle", "setTitle", "url", "getUrl", "setUrl", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    static final class SimpleManga {
        private String author;
        private String description;
        private String thumbnail_url;
        private String url = "";
        private String title = "";
        private ReleaseStatus status = ReleaseStatus.Ongoing;

        public final String getUrl() {
            return this.url;
        }

        public final void setUrl(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.url = str;
        }

        public final String getTitle() {
            return this.title;
        }

        public final void setTitle(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.title = str;
        }

        public final String getThumbnail_url() {
            return this.thumbnail_url;
        }

        public final void setThumbnail_url(String str) {
            this.thumbnail_url = str;
        }

        public final String getAuthor() {
            return this.author;
        }

        public final void setAuthor(String str) {
            this.author = str;
        }

        public final String getDescription() {
            return this.description;
        }

        public final void setDescription(String str) {
            this.description = str;
        }

        public final ReleaseStatus getStatus() {
            return this.status;
        }

        public final void setStatus(ReleaseStatus releaseStatus) {
            Intrinsics.checkNotNullParameter(releaseStatus, "<set-?>");
            this.status = releaseStatus;
        }
    }

    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\b\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u001a\u0010\t\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0010\u0010\f\"\u0004\b\u0011\u0010\u000e¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;", "", "()V", "chapter_number", "", "getChapter_number", "()F", "setChapter_number", "(F)V", "name", "", "getName", "()Ljava/lang/String;", "setName", "(Ljava/lang/String;)V", "url", "getUrl", "setUrl", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final class SimpleChapter {
        private float chapter_number;
        private String url = "";
        private String name = "";

        public final String getUrl() {
            return this.url;
        }

        public final void setUrl(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.url = str;
        }

        public final String getName() {
            return this.name;
        }

        public final void setName(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.name = str;
        }

        public final float getChapter_number() {
            return this.chapter_number;
        }

        public final void setChapter_number(float f) {
            this.chapter_number = f;
        }
    }

    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0006\b\u0002\u0018\u00002\u00020\u0001B\u001b\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\f"}, d2 = {"Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;", "", "mangas", "", "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;", "hasMore", "", "(Ljava/util/List;Z)V", "getHasMore", "()Z", "getMangas", "()Ljava/util/List;", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final class MangasPage {
        private final boolean hasMore;
        private final List<SimpleManga> mangas;

        public MangasPage(List<SimpleManga> mangas, boolean z) {
            Intrinsics.checkNotNullParameter(mangas, "mangas");
            this.mangas = mangas;
            this.hasMore = z;
        }

        public final boolean getHasMore() {
            return this.hasMore;
        }

        public final List<SimpleManga> getMangas() {
            return this.mangas;
        }
    }

    /* JADX INFO: compiled from: TomatoMTLProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001a\u0010\u0007\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\t0\bH\u0002R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u000b"}, d2 = {"Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;", "", "()V", "client", "Lokhttp3/OkHttpClient;", "getClient", "()Lokhttp3/OkHttpClient;", "getCategories", "", "Lkotlin/Pair;", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final OkHttpClient getClient() {
            return TomatoMTLProvider.client;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final List<Pair<String, String>> getCategories() {
            return CollectionsKt.listOf((Object[]) new Pair[]{new Pair("", "Any"), new Pair("1", "Urban"), new Pair("7", "Fantasy"), new Pair("23", "Farming"), new Pair("12", "History"), new Pair("538", "Doujin"), new Pair("8", "Post-apocalyptic Sci-Fi"), new Pair("259", "Fantasy Xianxia"), new Pair("746", "Gaming And Sports"), new Pair("100", "Supernatural"), new Pair("27", "Warlord As A Live-In Son-in-Law"), new Pair("26", "Divine Doctor"), new Pair("10", "Suspense"), new Pair("751", "Suspense And Supernatural"), new Pair("37", "Transmigration"), new Pair("36", "Rebirth"), new Pair("262", "Urban Brainstorming"), new Pair("124", "Urban Cultivation"), new Pair("19", "System"), new Pair("25", "Live-in Son-in-law"), new Pair("20", "Divine Tycoon"), new Pair("261", "Urban Daily Life"), new Pair("522", "Face-Slapping Moments"), new Pair("2", "Urban Life"), new Pair("273", "Ancient History"), new Pair("373", "Journey To The West Derivative"), new Pair("90", "Genius"), new Pair("71", "Myriad Worlds And Realms"), new Pair("17", "Antique Appraisal"), new Pair("263", "Urban Farming"), new Pair("61", "Mystery And Deduction"), new Pair("452", "Alternate History"), new Pair("511", "Eastern Fantasy"), new Pair("16", "Martial Arts"), new Pair("375", "Special Forces"), new Pair("81", "Tomb Raiding"), new Pair("80", "Way Of The Sword"), new Pair("44", "Space/Dimension"), new Pair("384", "Invincible"), new Pair("67", "Three Kingdoms"), new Pair("75", "Food Delivery"), new Pair("42", "Stay-at-Home Dad"), new Pair("11", "Countryside"), new Pair("68", "Apocalypse"), new Pair("516", "Urban Superpowers"), new Pair("40", "Islands"), new Pair("39", "Anime/2D Culture"), new Pair("66", "Prehistoric/Mythical Era"), new Pair("379", "Survival"), new Pair("15", "Sports"), new Pair("91", "Multiple Heroines"), new Pair("92", "Cunning And Manipulative"), new Pair("389", "Single Female Heroine"), new Pair("369", "Villain"), new Pair("381", "Chat Groups"), new Pair("382", "Transmigration Into A Book"), new Pair("374", "Marvel"), new Pair("368", "Naruto"), new Pair("376", "Dragon Ball"), new Pair("371", "PokAcmon"), new Pair("370", "Pirates"), new Pair("367", "Ultraman Doujin"), new Pair("465", "Comprehensive Anime"), new Pair("718", "Anime Derivatives")});
        }
    }
}
