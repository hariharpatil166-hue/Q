package com.lagradost.quicknovel.providers;

import android.net.Uri;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.location.LocationRequestCompat;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.ChapterData;
import com.lagradost.quicknovel.ErrorLoadingException;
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
import java.util.ListIterator;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntRange;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import okhttp3.internal.http.HttpStatusCodesKt;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: SyosetuProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\b\u0018\u00002\u00020\u0001:\u0001?B\u0005¢\u0006\u0002\u0010\u0002J$\u0010%\u001a\b\u0012\u0004\u0012\u00020&0\u00122\u0006\u0010'\u001a\u00020(2\u0006\u0010)\u001a\u00020\u000eH\u0082@¢\u0006\u0002\u0010*J\u0016\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010.J\u0018\u0010/\u001a\u0004\u0018\u00010\u000e2\u0006\u0010-\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010.J4\u00100\u001a\u0002012\u0006\u00102\u001a\u00020\b2\b\u00103\u001a\u0004\u0018\u00010\u000e2\b\u00104\u001a\u0004\u0018\u00010\u000e2\b\u00105\u001a\u0004\u0018\u00010\u000eH\u0096@¢\u0006\u0002\u00106J\u001c\u00107\u001a\b\u0012\u0004\u0012\u0002080\u00122\u0006\u00109\u001a\u00020\u000eH\u0096@¢\u0006\u0002\u0010.J\u001a\u0010:\u001a\u0004\u0018\u00010\u000e2\b\u0010;\u001a\u0004\u0018\u00010\u000eH\u0082@¢\u0006\u0002\u0010.J\"\u0010<\u001a\b\u0012\u0004\u0012\u00020\u000e0\u00122\f\u0010=\u001a\b\u0012\u0004\u0012\u00020\u000e0\u0012H\u0082@¢\u0006\u0002\u0010>R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R&\u0010\u0011\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00130\u0012X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0014\u0010\u0016\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R#\u0010\u0018\u001a\n \u001a*\u0004\u0018\u00010\u00190\u00198BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001d\u0010\u001e\u001a\u0004\b\u001b\u0010\u001cR\u0014\u0010\u001f\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0010R\u000e\u0010!\u001a\u00020\u000eX\u0082D¢\u0006\u0002\n\u0000R&\u0010\"\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00130\u0012X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\u0015R\u000e\u0010$\u001a\u00020\u000eX\u0082D¢\u0006\u0002\n\u0000¨\u0006@"}, d2 = {"Lcom/lagradost/quicknovel/providers/SyosetuProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "lang", "", "getLang", "()Ljava/lang/String;", "mainCategories", "", "Lkotlin/Pair;", "getMainCategories", "()Ljava/util/List;", "mainUrl", "getMainUrl", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "mapper$delegate", "Lkotlin/Lazy;", "name", "getName", "ncodeUrl", "orderBys", "getOrderBys", "translateUrl", "getChapters", "Lcom/lagradost/quicknovel/ChapterData;", "document", "Lorg/jsoup/nodes/Document;", "baseUrl", "(Lorg/jsoup/nodes/Document;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "translateToEn", "text", "translateToEnBulk", "texts", "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "RawNovelItem", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class SyosetuProvider extends MainAPI {
    private final String name = "Syosetu";
    private final String mainUrl = "https://yomou.syosetu.com";
    private final int iconId = R.drawable.icon_syosetu;
    private final int iconBackgroundId = R.color.white;
    private final String lang = "en";
    private final boolean hasMainPage = true;
    private final String ncodeUrl = "https://ncode.syosetu.com";
    private final String translateUrl = "https://translate.googleapis.com/translate_a/single";

    /* JADX INFO: renamed from: mapper$delegate, reason: from kotlin metadata */
    private final Lazy mapper = LazyKt.lazy(new Function0<ObjectMapper>() { // from class: com.lagradost.quicknovel.providers.SyosetuProvider$mapper$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ObjectMapper invoke() {
            return ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        }
    });
    private final List<Pair<String, String>> mainCategories = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("Isekai Fantasy", "i2"), TuplesKt.to("Isekai Romance", "i1"), TuplesKt.to("Isekai Lit/SF/Other", "io"), TuplesKt.to("High Fantasy", "201"), TuplesKt.to("Low Fantasy", "202"), TuplesKt.to("Romance (Fantasy World)", "101"), TuplesKt.to("Romance (Real World)", "102"), TuplesKt.to("Action", "306"), TuplesKt.to("Comedy", "307"), TuplesKt.to("Mystery", "304"), TuplesKt.to("Horror", "305"), TuplesKt.to("Historical", "303"), TuplesKt.to("Human Drama", "302"), TuplesKt.to("Literary Fiction", "301"), TuplesKt.to("VR Game", "401"), TuplesKt.to("Science Fiction", "403"), TuplesKt.to("Space", "402"), TuplesKt.to("Panic/Disaster", "404"), TuplesKt.to("Fairy Tale", "9901"), TuplesKt.to("Poetry", "9902"), TuplesKt.to("Essay", "9903"), TuplesKt.to("Other", "9999")});
    private final List<Pair<String, String>> orderBys = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All Time", "total"), TuplesKt.to("Daily", "daily"), TuplesKt.to("Weekly", "weekly"), TuplesKt.to("Monthly", "monthly"), TuplesKt.to("Quarterly", "quarter"), TuplesKt.to("Yearly", "yearly")});

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SyosetuProvider$getChapters$1, reason: invalid class name */
    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SyosetuProvider", f = "SyosetuProvider.kt", i = {0, 0}, l = {178}, m = "getChapters", n = {"this", "baseNcode"}, s = {"L$0", "L$1"})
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
            return SyosetuProvider.this.getChapters(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SyosetuProvider$load$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SyosetuProvider", f = "SyosetuProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4}, l = {143, 152, 153, 154, 156, 158}, m = "load", n = {"this", "fixedUrl", "this", "fixedUrl", "document", "jpTitle", "jpSynopsis", "jpAuthor", "jpTags", "this", "fixedUrl", "document", "jpAuthor", "jpTags", "translatedTitle", "this", "fixedUrl", "document", "jpAuthor", "translatedTitle", "translatedSynopsis", "this", "fixedUrl", "document", "jpAuthor", "translatedTitle", "translatedSynopsis", "translatedTags"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6"})
    static final class C01971 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        /* synthetic */ Object result;

        C01971(Continuation<? super C01971> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SyosetuProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SyosetuProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SyosetuProvider", f = "SyosetuProvider.kt", i = {}, l = {196}, m = "loadHtml", n = {}, s = {})
    static final class C01981 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C01981(Continuation<? super C01981> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SyosetuProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SyosetuProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SyosetuProvider", f = "SyosetuProvider.kt", i = {0, 0, 1, 1, 1}, l = {124, 131}, m = "loadMainPage", n = {"this", "url", "this", "url", "rawItems"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2"})
    static final class C01991 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C01991(Continuation<? super C01991> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SyosetuProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SyosetuProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SyosetuProvider", f = "SyosetuProvider.kt", i = {0, 1, 1}, l = {HttpStatusCodesKt.HTTP_RESET_CONTENT, 213}, m = "search", n = {"this", "this", "rawItems"}, s = {"L$0", "L$0", "L$1"})
    static final class C02001 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02001(Continuation<? super C02001> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SyosetuProvider.this.search(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SyosetuProvider$translateToEn$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SyosetuProvider", f = "SyosetuProvider.kt", i = {0, 0}, l = {67}, m = "translateToEn", n = {"this", "text"}, s = {"L$0", "L$1"})
    static final class C02011 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02011(Continuation<? super C02011> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SyosetuProvider.this.translateToEn(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SyosetuProvider$translateToEnBulk$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SyosetuProvider", f = "SyosetuProvider.kt", i = {0, 0}, l = {92, HttpStatusCodesKt.HTTP_SWITCHING_PROTOCOLS}, m = "translateToEnBulk", n = {"this", "texts"}, s = {"L$0", "L$1"})
    static final class C02021 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C02021(Continuation<? super C02021> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SyosetuProvider.this.translateToEnBulk(null, this);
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
    public String getLang() {
        return this.lang;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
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

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public final Object translateToEn(String str, Continuation<? super String> continuation) throws Throwable {
        C02011 c02011;
        SyosetuProvider syosetuProvider;
        JsonNode jsonNode;
        String str2 = str;
        if (continuation instanceof C02011) {
            c02011 = (C02011) continuation;
            if ((c02011.label & Integer.MIN_VALUE) != 0) {
                c02011.label -= Integer.MIN_VALUE;
            } else {
                c02011 = new C02011(continuation);
            }
        } else {
            c02011 = new C02011(continuation);
        }
        Object obj = c02011.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02011.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String str3 = str2;
                if (str3 == null || StringsKt.isBlank(str3)) {
                    return str2;
                }
                String str4 = this.translateUrl + "?client=gtx&sl=ja&tl=en&dt=t&q=" + Uri.encode(str);
                Requests app = MainActivity.INSTANCE.getApp();
                Map mapMapOf = MapsKt.mapOf(TuplesKt.to("User-Agent", MainAPIKt.USER_AGENT), TuplesKt.to("Accept", "application/json"));
                c02011.L$0 = this;
                c02011.L$1 = str2;
                c02011.label = 1;
                Object obj2 = Requests.get$default(app, str4, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c02011, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = obj2;
                syosetuProvider = this;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str2 = (String) c02011.L$1;
                syosetuProvider = (SyosetuProvider) c02011.L$0;
                ResultKt.throwOnFailure(obj);
            }
            JsonNode tree = syosetuProvider.getMapper().readTree(((NiceResponse) obj).getText());
            StringBuilder sb = new StringBuilder();
            JsonNode jsonNode2 = tree.get(0);
            if (jsonNode2 != null && jsonNode2.isArray()) {
                Iterator<JsonNode> it = jsonNode2.iterator();
                while (it.hasNext()) {
                    JsonNode next = it.next();
                    String strAsText = (next == null || (jsonNode = next.get(0)) == null) ? null : jsonNode.asText();
                    String str5 = strAsText;
                    if (str5 != null && !StringsKt.isBlank(str5)) {
                        sb.append(strAsText);
                    }
                }
            }
            String string = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            String string2 = StringsKt.trim((CharSequence) string).toString();
            if (StringsKt.isBlank(string2)) {
                string2 = str2;
            }
            return string2;
        } catch (Exception unused) {
            return str2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public final Object translateToEnBulk(List<String> list, Continuation<? super List<String>> continuation) throws Throwable {
        C02021 c02021;
        SyosetuProvider syosetuProvider;
        List<String> list2 = list;
        if (continuation instanceof C02021) {
            c02021 = (C02021) continuation;
            if ((c02021.label & Integer.MIN_VALUE) != 0) {
                c02021.label -= Integer.MIN_VALUE;
            } else {
                c02021 = new C02021(continuation);
            }
        } else {
            c02021 = new C02021(continuation);
        }
        Object objTranslateToEn = c02021.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c02021.label;
        if (i != 0) {
            if (i == 1) {
                list2 = (List) c02021.L$1;
                syosetuProvider = (SyosetuProvider) c02021.L$0;
                ResultKt.throwOnFailure(objTranslateToEn);
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objTranslateToEn);
            }
        }
        ResultKt.throwOnFailure(objTranslateToEn);
        if (list.isEmpty()) {
            return CollectionsKt.emptyList();
        }
        String strJoinToString$default = CollectionsKt.joinToString$default(list2, "\n---LN---\n", null, null, 0, null, null, 62, null);
        c02021.L$0 = this;
        c02021.L$1 = list2;
        c02021.label = 1;
        objTranslateToEn = translateToEn(strJoinToString$default, c02021);
        if (objTranslateToEn == coroutine_suspended) {
            return coroutine_suspended;
        }
        syosetuProvider = this;
        String str = (String) objTranslateToEn;
        if (str != null) {
            List<String> listSplit = new Regex("\\n\\s*---LN---\\s*\\n").split(str, 0);
            if (listSplit.size() == list2.size()) {
                List<String> list3 = listSplit;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list3, 10));
                Iterator<T> it = list3.iterator();
                while (it.hasNext()) {
                    arrayList.add(StringsKt.trim((CharSequence) it.next()).toString());
                }
                return arrayList;
            }
        }
        AnonymousClass3 anonymousClass3 = new AnonymousClass3(list2, syosetuProvider, null);
        c02021.L$0 = null;
        c02021.L$1 = null;
        c02021.label = 2;
        objTranslateToEn = CoroutineScopeKt.coroutineScope(anonymousClass3, c02021);
        return objTranslateToEn == coroutine_suspended ? coroutine_suspended : objTranslateToEn;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SyosetuProvider$translateToEnBulk$3, reason: invalid class name */
    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SyosetuProvider$translateToEnBulk$3", f = "SyosetuProvider.kt", i = {}, l = {LocationRequestCompat.QUALITY_LOW_POWER}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends String>>, Object> {
        final /* synthetic */ List<String> $texts;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ SyosetuProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(List<String> list, SyosetuProvider syosetuProvider, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$texts = list;
            this.this$0 = syosetuProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$texts, this.this$0, continuation);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends String>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<String>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<String>> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                List<String> list = this.$texts;
                SyosetuProvider syosetuProvider = this.this$0;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    arrayList.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new SyosetuProvider$translateToEnBulk$3$1$1(syosetuProvider, (String) it.next(), null), 3, null));
                }
                this.label = 1;
                obj = AwaitKt.awaitAll(arrayList, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return obj;
        }
    }

    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003HÆ\u0003J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\u000b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;", "", "title", "", "href", "(Ljava/lang/String;Ljava/lang/String;)V", "getHref", "()Ljava/lang/String;", "getTitle", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    private static final /* data */ class RawNovelItem {
        private final String href;
        private final String title;

        public static /* synthetic */ RawNovelItem copy$default(RawNovelItem rawNovelItem, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = rawNovelItem.title;
            }
            if ((i & 2) != 0) {
                str2 = rawNovelItem.href;
            }
            return rawNovelItem.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getHref() {
            return this.href;
        }

        public final RawNovelItem copy(String title, String href) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(href, "href");
            return new RawNovelItem(title, href);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof RawNovelItem)) {
                return false;
            }
            RawNovelItem rawNovelItem = (RawNovelItem) other;
            return Intrinsics.areEqual(this.title, rawNovelItem.title) && Intrinsics.areEqual(this.href, rawNovelItem.href);
        }

        public int hashCode() {
            return (this.title.hashCode() * 31) + this.href.hashCode();
        }

        public String toString() {
            return "RawNovelItem(title=" + this.title + ", href=" + this.href + ")";
        }

        public RawNovelItem(String title, String href) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(href, "href");
            this.title = title;
            this.href = href;
        }

        public final String getHref() {
            return this.href;
        }

        public final String getTitle() {
            return this.title;
        }
    }

    /* JADX WARN: Code duplicated, block: B:26:0x007c  */
    /* JADX WARN: Code duplicated, block: B:55:0x01e0  */
    /* JADX WARN: Code duplicated, block: B:57:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:60:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:66:0x01f9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01991 c01991;
        String str4;
        String str5;
        Object obj;
        Object obj2;
        String str6;
        SyosetuProvider syosetuProvider;
        SyosetuProvider syosetuProvider2;
        List list;
        String str7;
        RawNovelItem rawNovelItem;
        List list2;
        ArrayList arrayList;
        int i2;
        RawNovelItem rawNovelItem2;
        String title;
        if (continuation instanceof C01991) {
            c01991 = (C01991) continuation;
            if ((c01991.label & Integer.MIN_VALUE) != 0) {
                c01991.label -= Integer.MIN_VALUE;
            } else {
                c01991 = new C01991(continuation);
            }
        } else {
            c01991 = new C01991(continuation);
        }
        Object obj3 = c01991.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c01991.label;
        if (i3 != 0) {
            if (i3 == 1) {
                String str8 = (String) c01991.L$1;
                SyosetuProvider syosetuProvider3 = (SyosetuProvider) c01991.L$0;
                ResultKt.throwOnFailure(obj3);
                str6 = str8;
                syosetuProvider = syosetuProvider3;
                obj2 = obj3;
                obj = coroutine_suspended;
            } else {
                if (i3 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                list = (List) c01991.L$2;
                str7 = (String) c01991.L$1;
                syosetuProvider2 = (SyosetuProvider) c01991.L$0;
                ResultKt.throwOnFailure(obj3);
            }
            list2 = (List) obj3;
            List list3 = list;
            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list3, 10));
            i2 = 0;
            for (Object obj4 : list3) {
                int i4 = i2 + 1;
                if (i2 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                rawNovelItem2 = (RawNovelItem) obj4;
                title = (String) CollectionsKt.getOrNull(list2, i2);
                if (title == null) {
                    title = rawNovelItem2.getTitle();
                }
                arrayList.add(MainAPIKt.newSearchResponse$default(syosetuProvider2, title, rawNovelItem2.getHref(), false, null, 12, null));
                i2 = i4;
            }
            return new HeadMainPageResponse(str7, arrayList);
        }
        ResultKt.throwOnFailure(obj3);
        String str9 = str2 == null ? "total" : str2;
        if (str == null) {
            str4 = "i2";
        } else {
            str4 = StringsKt.isBlank(str) ^ true ? str : null;
            if (str4 == null) {
                str4 = "i2";
            }
        }
        String mainUrl = getMainUrl();
        if (StringsKt.startsWith$default(str4, "i", false, 2, (Object) null)) {
            String strSubstring = str4.substring(1);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            str5 = "/isekailist/type/" + str9 + "_" + strSubstring + "/?p=" + i;
        } else {
            str5 = "/genrelist/type/" + str9 + "_" + str4 + "/?p=" + i;
        }
        String str10 = mainUrl + "/rank" + str5;
        Requests app = MainActivity.INSTANCE.getApp();
        c01991.L$0 = this;
        c01991.L$1 = str10;
        c01991.label = 1;
        obj = coroutine_suspended;
        obj2 = Requests.get$default(app, str10, null, null, null, null, false, 0, null, 0L, null, false, null, c01991, 4094, null);
        if (obj2 == obj) {
            return obj;
        }
        str6 = str10;
        syosetuProvider = this;
        Elements elementsSelect = ((NiceResponse) obj2).getDocument().select(".p-ranklist-item");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList2 = new ArrayList();
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            Element elementSelectFirst = it.next().selectFirst(".p-ranklist-item__title a");
            if (elementSelectFirst == null) {
                rawNovelItem = null;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String string = StringsKt.trim((CharSequence) strText).toString();
                String strAttr = elementSelectFirst.attr("href");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                rawNovelItem = new RawNovelItem(string, strAttr);
            }
            if (rawNovelItem != null) {
                arrayList2.add(rawNovelItem);
            }
        }
        ArrayList arrayList3 = arrayList2;
        ArrayList arrayList4 = arrayList3;
        ArrayList arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList4, 10));
        Iterator it2 = arrayList4.iterator();
        while (it2.hasNext()) {
            arrayList5.add(((RawNovelItem) it2.next()).getTitle());
        }
        c01991.L$0 = syosetuProvider;
        c01991.L$1 = str6;
        c01991.L$2 = arrayList3;
        c01991.label = 2;
        Object objTranslateToEnBulk = syosetuProvider.translateToEnBulk(arrayList5, c01991);
        if (objTranslateToEnBulk == obj) {
            return obj;
        }
        obj3 = objTranslateToEnBulk;
        syosetuProvider2 = syosetuProvider;
        list = arrayList3;
        str7 = str6;
        list2 = (List) obj3;
        List list4 = list;
        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list4, 10));
        i2 = 0;
        while (r1.hasNext()) {
            int i5 = i2 + 1;
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            rawNovelItem2 = (RawNovelItem) obj4;
            title = (String) CollectionsKt.getOrNull(list2, i2);
            if (title == null) {
                title = rawNovelItem2.getTitle();
            }
            arrayList.add(MainAPIKt.newSearchResponse$default(syosetuProvider2, title, rawNovelItem2.getHref(), false, null, 12, null));
            i2 = i5;
        }
        return new HeadMainPageResponse(str7, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0137  */
    /* JADX WARN: Code duplicated, block: B:25:0x013c  */
    /* JADX WARN: Code duplicated, block: B:27:0x013f  */
    /* JADX WARN: Code duplicated, block: B:29:0x0147  */
    /* JADX WARN: Code duplicated, block: B:30:0x014c  */
    /* JADX WARN: Code duplicated, block: B:33:0x0155  */
    /* JADX WARN: Code duplicated, block: B:34:0x015a  */
    /* JADX WARN: Code duplicated, block: B:38:0x017f A[LOOP:0: B:36:0x0179->B:38:0x017f, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:41:0x01a6 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:42:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:46:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:49:0x01d0 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:50:0x01d1  */
    /* JADX WARN: Code duplicated, block: B:53:0x01ed A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:56:0x0207 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:57:0x0208  */
    /* JADX WARN: Code duplicated, block: B:60:0x0242 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:61:0x0243 A[PHI: r1
      0x0243: PHI (r1v21 java.lang.Object) = (r1v19 java.lang.Object), (r1v1 java.lang.Object) binds: [B:59:0x0240, B:12:0x0031] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:62:0x0244  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C01971 c01971;
        Object obj;
        SyosetuProvider syosetuProvider;
        String str2;
        Document document;
        Element elementSelectFirst;
        String strText;
        Element elementSelectFirst2;
        String strText2;
        Element elementSelectFirst3;
        String strText3;
        ArrayList arrayList;
        Iterator<Element> it;
        ArrayList arrayList2;
        Object objTranslateToEn;
        String str3;
        SyosetuProvider syosetuProvider2;
        List<String> list;
        Document document2;
        String str4;
        String str5;
        String str6;
        String str7;
        Object obj2;
        Object objTranslateToEn2;
        String str8;
        String str9;
        String str10;
        Object objTranslateToEnBulk;
        List list2;
        Object chapters;
        String str11;
        String str12;
        List list3;
        String str13;
        String str14;
        Document document3;
        if (continuation instanceof C01971) {
            c01971 = (C01971) continuation;
            if ((c01971.label & Integer.MIN_VALUE) != 0) {
                c01971.label -= Integer.MIN_VALUE;
            } else {
                c01971 = new C01971(continuation);
            }
        } else {
            c01971 = new C01971(continuation);
        }
        Object objNewStreamResponse$default = c01971.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (c01971.label) {
            case 0:
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                String strReplace$default = StringsKt.replace$default(str, getMainUrl(), this.ncodeUrl, false, 4, (Object) null);
                Requests app = MainActivity.INSTANCE.getApp();
                c01971.L$0 = this;
                c01971.L$1 = strReplace$default;
                c01971.label = 1;
                Object obj3 = Requests.get$default(app, strReplace$default, null, null, null, null, false, 0, null, 0L, null, false, null, c01971, 4094, null);
                obj = coroutine_suspended;
                if (obj3 == obj) {
                    return obj;
                }
                syosetuProvider = this;
                str2 = strReplace$default;
                objNewStreamResponse$default = obj3;
                document = ((NiceResponse) objNewStreamResponse$default).getDocument();
                elementSelectFirst = document.selectFirst(".p-novel__title, .novel_title");
                if (elementSelectFirst != null) {
                    strText = elementSelectFirst.text();
                } else {
                    strText = null;
                }
                if (strText != null) {
                    throw new ErrorLoadingException("Title not found");
                }
                elementSelectFirst2 = document.selectFirst("#novel_ex, .p-novel__summary");
                if (elementSelectFirst2 != null) {
                    strText2 = elementSelectFirst2.text();
                } else {
                    strText2 = null;
                }
                elementSelectFirst3 = document.selectFirst(".p-novel__author a, .novel_writername a");
                if (elementSelectFirst3 != null) {
                    strText3 = elementSelectFirst3.text();
                } else {
                    strText3 = null;
                }
                Elements elementsSelect = document.select(".p-novel__tag a, .novel_key a");
                Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
                Elements elements = elementsSelect;
                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
                it = elements.iterator();
                while (it.hasNext()) {
                    arrayList.add(it.next().text());
                }
                arrayList2 = arrayList;
                c01971.L$0 = syosetuProvider;
                c01971.L$1 = str2;
                c01971.L$2 = document;
                c01971.L$3 = strText;
                c01971.L$4 = strText2;
                c01971.L$5 = strText3;
                c01971.L$6 = arrayList2;
                c01971.label = 2;
                objTranslateToEn = syosetuProvider.translateToEn(strText, c01971);
                if (objTranslateToEn == obj) {
                    return obj;
                }
                str3 = str2;
                syosetuProvider2 = syosetuProvider;
                list = arrayList2;
                document2 = document;
                objNewStreamResponse$default = objTranslateToEn;
                str4 = strText;
                String str15 = strText3;
                str5 = strText2;
                str6 = str15;
                str7 = (String) objNewStreamResponse$default;
                if (str7 != null) {
                    str4 = str7;
                }
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str6;
                c01971.L$4 = list;
                c01971.L$5 = str4;
                obj2 = null;
                c01971.L$6 = null;
                c01971.label = 3;
                objTranslateToEn2 = syosetuProvider2.translateToEn(str5, c01971);
                if (objTranslateToEn2 == obj) {
                    return obj;
                }
                String str16 = str4;
                str8 = str6;
                str9 = str16;
                str10 = (String) objTranslateToEn2;
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str8;
                c01971.L$4 = str9;
                c01971.L$5 = str10;
                c01971.label = 4;
                objTranslateToEnBulk = syosetuProvider2.translateToEnBulk(list, c01971);
                if (objTranslateToEnBulk == obj) {
                    return obj;
                }
                list2 = (List) objTranslateToEnBulk;
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str8;
                c01971.L$4 = str9;
                c01971.L$5 = str10;
                c01971.L$6 = list2;
                c01971.label = 5;
                chapters = syosetuProvider2.getChapters(document2, str3, c01971);
                if (chapters == obj) {
                    return obj;
                }
                str11 = str3;
                str12 = str9;
                Document document4 = document2;
                list3 = list2;
                str13 = str10;
                str14 = str8;
                document3 = document4;
                SyosetuProvider syosetuProvider3 = syosetuProvider2;
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(str13, str14, document3, list3, null);
                c01971.L$0 = obj2;
                c01971.L$1 = obj2;
                c01971.L$2 = obj2;
                c01971.L$3 = obj2;
                c01971.L$4 = obj2;
                c01971.L$5 = obj2;
                c01971.L$6 = obj2;
                c01971.label = 6;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(syosetuProvider3, str12, str11, (List) chapters, false, anonymousClass2, c01971, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
                return objNewStreamResponse$default;
            case 1:
                String str17 = (String) c01971.L$1;
                syosetuProvider = (SyosetuProvider) c01971.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str2 = str17;
                obj = coroutine_suspended;
                document = ((NiceResponse) objNewStreamResponse$default).getDocument();
                elementSelectFirst = document.selectFirst(".p-novel__title, .novel_title");
                if (elementSelectFirst != null) {
                    strText = elementSelectFirst.text();
                } else {
                    strText = null;
                }
                if (strText != null) {
                    throw new ErrorLoadingException("Title not found");
                }
                elementSelectFirst2 = document.selectFirst("#novel_ex, .p-novel__summary");
                if (elementSelectFirst2 != null) {
                    strText2 = elementSelectFirst2.text();
                } else {
                    strText2 = null;
                }
                elementSelectFirst3 = document.selectFirst(".p-novel__author a, .novel_writername a");
                if (elementSelectFirst3 != null) {
                    strText3 = elementSelectFirst3.text();
                } else {
                    strText3 = null;
                }
                Elements elementsSelect2 = document.select(".p-novel__tag a, .novel_key a");
                Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                Elements elements2 = elementsSelect2;
                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements2, 10));
                it = elements2.iterator();
                while (it.hasNext()) {
                    arrayList.add(it.next().text());
                }
                arrayList2 = arrayList;
                c01971.L$0 = syosetuProvider;
                c01971.L$1 = str2;
                c01971.L$2 = document;
                c01971.L$3 = strText;
                c01971.L$4 = strText2;
                c01971.L$5 = strText3;
                c01971.L$6 = arrayList2;
                c01971.label = 2;
                objTranslateToEn = syosetuProvider.translateToEn(strText, c01971);
                if (objTranslateToEn == obj) {
                    return obj;
                }
                str3 = str2;
                syosetuProvider2 = syosetuProvider;
                list = arrayList2;
                document2 = document;
                objNewStreamResponse$default = objTranslateToEn;
                str4 = strText;
                String str18 = strText3;
                str5 = strText2;
                str6 = str18;
                str7 = (String) objNewStreamResponse$default;
                if (str7 != null) {
                    str4 = str7;
                }
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str6;
                c01971.L$4 = list;
                c01971.L$5 = str4;
                obj2 = null;
                c01971.L$6 = null;
                c01971.label = 3;
                objTranslateToEn2 = syosetuProvider2.translateToEn(str5, c01971);
                if (objTranslateToEn2 == obj) {
                    return obj;
                }
                String str19 = str4;
                str8 = str6;
                str9 = str19;
                str10 = (String) objTranslateToEn2;
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str8;
                c01971.L$4 = str9;
                c01971.L$5 = str10;
                c01971.label = 4;
                objTranslateToEnBulk = syosetuProvider2.translateToEnBulk(list, c01971);
                if (objTranslateToEnBulk == obj) {
                    return obj;
                }
                list2 = (List) objTranslateToEnBulk;
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str8;
                c01971.L$4 = str9;
                c01971.L$5 = str10;
                c01971.L$6 = list2;
                c01971.label = 5;
                chapters = syosetuProvider2.getChapters(document2, str3, c01971);
                if (chapters == obj) {
                    return obj;
                }
                str11 = str3;
                str12 = str9;
                Document document5 = document2;
                list3 = list2;
                str13 = str10;
                str14 = str8;
                document3 = document5;
                SyosetuProvider syosetuProvider4 = syosetuProvider2;
                AnonymousClass2 anonymousClass3 = new AnonymousClass2(str13, str14, document3, list3, null);
                c01971.L$0 = obj2;
                c01971.L$1 = obj2;
                c01971.L$2 = obj2;
                c01971.L$3 = obj2;
                c01971.L$4 = obj2;
                c01971.L$5 = obj2;
                c01971.L$6 = obj2;
                c01971.label = 6;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(syosetuProvider4, str12, str11, (List) chapters, false, anonymousClass3, c01971, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
                return objNewStreamResponse$default;
            case 2:
                List<String> list4 = (List) c01971.L$6;
                String str20 = (String) c01971.L$5;
                str5 = (String) c01971.L$4;
                str4 = (String) c01971.L$3;
                document2 = (Document) c01971.L$2;
                String str21 = (String) c01971.L$1;
                SyosetuProvider syosetuProvider5 = (SyosetuProvider) c01971.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                obj = coroutine_suspended;
                list = list4;
                str6 = str20;
                str3 = str21;
                syosetuProvider2 = syosetuProvider5;
                str7 = (String) objNewStreamResponse$default;
                if (str7 != null) {
                    str4 = str7;
                }
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str6;
                c01971.L$4 = list;
                c01971.L$5 = str4;
                obj2 = null;
                c01971.L$6 = null;
                c01971.label = 3;
                objTranslateToEn2 = syosetuProvider2.translateToEn(str5, c01971);
                if (objTranslateToEn2 == obj) {
                    return obj;
                }
                String str110 = str4;
                str8 = str6;
                str9 = str110;
                str10 = (String) objTranslateToEn2;
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str8;
                c01971.L$4 = str9;
                c01971.L$5 = str10;
                c01971.label = 4;
                objTranslateToEnBulk = syosetuProvider2.translateToEnBulk(list, c01971);
                if (objTranslateToEnBulk == obj) {
                    return obj;
                }
                list2 = (List) objTranslateToEnBulk;
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str8;
                c01971.L$4 = str9;
                c01971.L$5 = str10;
                c01971.L$6 = list2;
                c01971.label = 5;
                chapters = syosetuProvider2.getChapters(document2, str3, c01971);
                if (chapters == obj) {
                    return obj;
                }
                str11 = str3;
                str12 = str9;
                Document document6 = document2;
                list3 = list2;
                str13 = str10;
                str14 = str8;
                document3 = document6;
                SyosetuProvider syosetuProvider6 = syosetuProvider2;
                AnonymousClass2 anonymousClass4 = new AnonymousClass2(str13, str14, document3, list3, null);
                c01971.L$0 = obj2;
                c01971.L$1 = obj2;
                c01971.L$2 = obj2;
                c01971.L$3 = obj2;
                c01971.L$4 = obj2;
                c01971.L$5 = obj2;
                c01971.L$6 = obj2;
                c01971.label = 6;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(syosetuProvider6, str12, str11, (List) chapters, false, anonymousClass4, c01971, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
                return objNewStreamResponse$default;
            case 3:
                str9 = (String) c01971.L$5;
                list = (List) c01971.L$4;
                String str22 = (String) c01971.L$3;
                Document document7 = (Document) c01971.L$2;
                String str23 = (String) c01971.L$1;
                syosetuProvider2 = (SyosetuProvider) c01971.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str3 = str23;
                obj = coroutine_suspended;
                document2 = document7;
                str8 = str22;
                objTranslateToEn2 = objNewStreamResponse$default;
                obj2 = null;
                str10 = (String) objTranslateToEn2;
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str8;
                c01971.L$4 = str9;
                c01971.L$5 = str10;
                c01971.label = 4;
                objTranslateToEnBulk = syosetuProvider2.translateToEnBulk(list, c01971);
                if (objTranslateToEnBulk == obj) {
                    return obj;
                }
                list2 = (List) objTranslateToEnBulk;
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str8;
                c01971.L$4 = str9;
                c01971.L$5 = str10;
                c01971.L$6 = list2;
                c01971.label = 5;
                chapters = syosetuProvider2.getChapters(document2, str3, c01971);
                if (chapters == obj) {
                    return obj;
                }
                str11 = str3;
                str12 = str9;
                Document document8 = document2;
                list3 = list2;
                str13 = str10;
                str14 = str8;
                document3 = document8;
                SyosetuProvider syosetuProvider7 = syosetuProvider2;
                AnonymousClass2 anonymousClass5 = new AnonymousClass2(str13, str14, document3, list3, null);
                c01971.L$0 = obj2;
                c01971.L$1 = obj2;
                c01971.L$2 = obj2;
                c01971.L$3 = obj2;
                c01971.L$4 = obj2;
                c01971.L$5 = obj2;
                c01971.L$6 = obj2;
                c01971.label = 6;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(syosetuProvider7, str12, str11, (List) chapters, false, anonymousClass5, c01971, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
                return objNewStreamResponse$default;
            case 4:
                String str24 = (String) c01971.L$5;
                String str25 = (String) c01971.L$4;
                String str26 = (String) c01971.L$3;
                Document document9 = (Document) c01971.L$2;
                String str27 = (String) c01971.L$1;
                syosetuProvider2 = (SyosetuProvider) c01971.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                str3 = str27;
                obj = coroutine_suspended;
                document2 = document9;
                str8 = str26;
                str10 = str24;
                str9 = str25;
                objTranslateToEnBulk = objNewStreamResponse$default;
                obj2 = null;
                list2 = (List) objTranslateToEnBulk;
                c01971.L$0 = syosetuProvider2;
                c01971.L$1 = str3;
                c01971.L$2 = document2;
                c01971.L$3 = str8;
                c01971.L$4 = str9;
                c01971.L$5 = str10;
                c01971.L$6 = list2;
                c01971.label = 5;
                chapters = syosetuProvider2.getChapters(document2, str3, c01971);
                if (chapters == obj) {
                    return obj;
                }
                str11 = str3;
                str12 = str9;
                Document document10 = document2;
                list3 = list2;
                str13 = str10;
                str14 = str8;
                document3 = document10;
                SyosetuProvider syosetuProvider8 = syosetuProvider2;
                AnonymousClass2 anonymousClass6 = new AnonymousClass2(str13, str14, document3, list3, null);
                c01971.L$0 = obj2;
                c01971.L$1 = obj2;
                c01971.L$2 = obj2;
                c01971.L$3 = obj2;
                c01971.L$4 = obj2;
                c01971.L$5 = obj2;
                c01971.L$6 = obj2;
                c01971.label = 6;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(syosetuProvider8, str12, str11, (List) chapters, false, anonymousClass6, c01971, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
                return objNewStreamResponse$default;
            case 5:
                List list5 = (List) c01971.L$6;
                str13 = (String) c01971.L$5;
                String str28 = (String) c01971.L$4;
                String str29 = (String) c01971.L$3;
                Document document11 = (Document) c01971.L$2;
                String str30 = (String) c01971.L$1;
                SyosetuProvider syosetuProvider9 = (SyosetuProvider) c01971.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                chapters = objNewStreamResponse$default;
                str11 = str30;
                syosetuProvider2 = syosetuProvider9;
                obj2 = null;
                obj = coroutine_suspended;
                str12 = str28;
                str14 = str29;
                document3 = document11;
                list3 = list5;
                SyosetuProvider syosetuProvider10 = syosetuProvider2;
                AnonymousClass2 anonymousClass7 = new AnonymousClass2(str13, str14, document3, list3, null);
                c01971.L$0 = obj2;
                c01971.L$1 = obj2;
                c01971.L$2 = obj2;
                c01971.L$3 = obj2;
                c01971.L$4 = obj2;
                c01971.L$5 = obj2;
                c01971.L$6 = obj2;
                c01971.label = 6;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(syosetuProvider10, str12, str11, (List) chapters, false, anonymousClass7, c01971, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
                return objNewStreamResponse$default;
            case 6:
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                return objNewStreamResponse$default;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.SyosetuProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: SyosetuProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.SyosetuProvider$load$2", f = "SyosetuProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Document $document;
        final /* synthetic */ String $jpAuthor;
        final /* synthetic */ String $translatedSynopsis;
        final /* synthetic */ List<String> $translatedTags;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, Document document, List<String> list, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$translatedSynopsis = str;
            this.$jpAuthor = str2;
            this.$document = document;
            this.$translatedTags = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$translatedSynopsis, this.$jpAuthor, this.$document, this.$translatedTags, continuation);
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
            streamResponse.setPosterUrl("");
            streamResponse.setSynopsis(this.$translatedSynopsis);
            streamResponse.setAuthor(this.$jpAuthor);
            Element elementSelectFirst = this.$document.selectFirst(".p-novel__type, #noveltype_notend");
            String strText = elementSelectFirst != null ? elementSelectFirst.text() : null;
            if (StringsKt.contains$default((CharSequence) (strText != null ? strText : ""), (CharSequence) "完結", false, 2, (Object) null)) {
                MainAPIKt.setStatus(streamResponse, "complete");
            } else {
                MainAPIKt.setStatus(streamResponse, "ongoing");
            }
            streamResponse.setTags(this.$translatedTags);
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:50:0x0162  */
    /* JADX WARN: Code duplicated, block: B:55:0x0185 A[LOOP:2: B:53:0x017f->B:55:0x0185, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object getChapters(Document document, String str, Continuation<? super List<ChapterData>> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        SyosetuProvider syosetuProvider;
        String str2;
        Document document2;
        Element element;
        String str3;
        int i;
        int iIntValue;
        ArrayList arrayList;
        Iterator<Integer> it;
        String strAttr;
        Object objPrevious;
        Integer intOrNull;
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
        Object obj2 = null;
        String str4 = "href";
        int i3 = 0;
        String str5 = "/";
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            String strRemoveSuffix = StringsKt.removeSuffix(StringsKt.replace$default(str, getMainUrl(), this.ncodeUrl, false, 4, (Object) null), (CharSequence) "/");
            Element elementSelectFirst = document.selectFirst(".c-pager__item--last");
            if (elementSelectFirst != null) {
                String strAttr2 = elementSelectFirst.attr("href");
                Intrinsics.checkNotNull(strAttr2);
                if (!StringsKt.startsWith$default(strAttr2, "http", false, 2, (Object) null)) {
                    strAttr2 = this.ncodeUrl + strAttr2;
                }
                String str6 = strAttr2;
                Requests app = MainActivity.INSTANCE.getApp();
                Intrinsics.checkNotNull(str6);
                anonymousClass1.L$0 = this;
                anonymousClass1.L$1 = strRemoveSuffix;
                anonymousClass1.label = 1;
                Object obj3 = Requests.get$default(app, str6, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
                if (obj3 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                str2 = strRemoveSuffix;
                obj = obj3;
                syosetuProvider = this;
            } else {
                i3 = 0;
                str5 = "/";
                str4 = "href";
                obj2 = null;
                syosetuProvider = this;
                str2 = strRemoveSuffix;
                document2 = document;
            }
            Elements elementsSelect = document2.select(".p-eplist__sublist a, .novel_sublist2 a");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            element = (Element) CollectionsKt.lastOrNull((List) elementsSelect);
            if (element == null && (strAttr = element.attr(str4)) != null) {
                String str7 = strAttr;
                i = 1;
                String[] strArr = new String[1];
                str3 = str5;
                strArr[i3] = str3;
                List listSplit$default = StringsKt.split$default((CharSequence) str7, strArr, false, 0, 6, (Object) null);
                if (listSplit$default != null) {
                    ListIterator listIterator = listSplit$default.listIterator(listSplit$default.size());
                    loop0: while (true) {
                        if (!listIterator.hasPrevious()) {
                            objPrevious = obj2;
                            break;
                        }
                        objPrevious = listIterator.previous();
                        String str8 = (String) objPrevious;
                        if (str8.length() > 0) {
                            int i4 = i3;
                            while (true) {
                                if (i4 >= str8.length()) {
                                    break loop0;
                                }
                                if (!Character.isDigit(str8.charAt(i4))) {
                                    break;
                                }
                                i4++;
                            }
                        }
                    }
                    String str9 = (String) objPrevious;
                    if (str9 != null && (intOrNull = StringsKt.toIntOrNull(str9)) != null) {
                        iIntValue = intOrNull.intValue();
                    }
                }
                IntRange intRange = new IntRange(i, iIntValue);
                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(intRange, 10));
                it = intRange.iterator();
                while (it.hasNext()) {
                    int iNextInt = ((IntIterator) it).nextInt();
                    arrayList.add(MainAPIKt.newChapterData$default(syosetuProvider, "Episode " + iNextInt, str2 + str3 + iNextInt + str3, false, null, 12, null));
                }
                return arrayList;
            }
            str3 = str5;
            i = 1;
            iIntValue = i3;
            IntRange intRange2 = new IntRange(i, iIntValue);
            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(intRange2, 10));
            it = intRange2.iterator();
            while (it.hasNext()) {
                int iNextInt2 = ((IntIterator) it).nextInt();
                arrayList.add(MainAPIKt.newChapterData$default(syosetuProvider, "Episode " + iNextInt2, str2 + str3 + iNextInt2 + str3, false, null, 12, null));
            }
            return arrayList;
        }
        if (i2 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        str2 = (String) anonymousClass1.L$1;
        syosetuProvider = (SyosetuProvider) anonymousClass1.L$0;
        ResultKt.throwOnFailure(obj);
        document2 = ((NiceResponse) obj).getDocument();
        Elements elementsSelect2 = document2.select(".p-eplist__sublist a, .novel_sublist2 a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        element = (Element) CollectionsKt.lastOrNull((List) elementsSelect2);
        if (element == null) {
            str3 = str5;
            i = 1;
            iIntValue = i3;
        } else {
            str3 = str5;
            i = 1;
            iIntValue = i3;
        }
        IntRange intRange3 = new IntRange(i, iIntValue);
        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(intRange3, 10));
        it = intRange3.iterator();
        while (it.hasNext()) {
            int iNextInt3 = ((IntIterator) it).nextInt();
            arrayList.add(MainAPIKt.newChapterData$default(syosetuProvider, "Episode " + iNextInt3, str2 + str3 + iNextInt3 + str3, false, null, 12, null));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01981 c01981;
        if (continuation instanceof C01981) {
            c01981 = (C01981) continuation;
            if ((c01981.label & Integer.MIN_VALUE) != 0) {
                c01981.label -= Integer.MIN_VALUE;
            } else {
                c01981 = new C01981(continuation);
            }
        } else {
            c01981 = new C01981(continuation);
        }
        Object obj = c01981.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01981.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            c01981.label = 1;
            Object obj2 = Requests.get$default(app, str, null, null, null, null, false, 0, null, 0L, null, false, null, c01981, 4094, null);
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
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst(".p-novel__body, #novel_honbun");
        if (elementSelectFirst == null) {
            return null;
        }
        elementSelectFirst.select(".p-novel__parent, .p-novel__number, .c-ad, .p-novel__action, .novel_bn").remove();
        return elementSelectFirst.html();
    }

    /* JADX WARN: Code duplicated, block: B:40:0x0161  */
    /* JADX WARN: Code duplicated, block: B:42:0x0169  */
    /* JADX WARN: Code duplicated, block: B:45:0x0176  */
    /* JADX WARN: Code duplicated, block: B:51:0x017a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C02001 c02001;
        Object obj;
        Object obj2;
        SyosetuProvider syosetuProvider;
        ArrayList arrayList;
        SyosetuProvider syosetuProvider2;
        RawNovelItem rawNovelItem;
        List list;
        ArrayList arrayList2;
        int i;
        RawNovelItem rawNovelItem2;
        String title;
        if (continuation instanceof C02001) {
            c02001 = (C02001) continuation;
            if ((c02001.label & Integer.MIN_VALUE) != 0) {
                c02001.label -= Integer.MIN_VALUE;
            } else {
                c02001 = new C02001(continuation);
            }
        } else {
            c02001 = new C02001(continuation);
        }
        Object obj3 = c02001.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c02001.label;
        if (i2 != 0) {
            if (i2 == 1) {
                SyosetuProvider syosetuProvider3 = (SyosetuProvider) c02001.L$0;
                ResultKt.throwOnFailure(obj3);
                syosetuProvider = syosetuProvider3;
                obj2 = obj3;
                obj = coroutine_suspended;
            } else {
                if (i2 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                arrayList = (List) c02001.L$1;
                syosetuProvider2 = (SyosetuProvider) c02001.L$0;
                ResultKt.throwOnFailure(obj3);
            }
            list = (List) obj3;
            Iterable iterable = arrayList;
            arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable, 10));
            i = 0;
            for (Object obj4 : iterable) {
                int i3 = i + 1;
                if (i < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                rawNovelItem2 = (RawNovelItem) obj4;
                title = (String) CollectionsKt.getOrNull(list, i);
                if (title == null) {
                    title = rawNovelItem2.getTitle();
                }
                arrayList2.add(MainAPIKt.newSearchResponse$default(syosetuProvider2, title, rawNovelItem2.getHref(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.SyosetuProvider$search$2$1
                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ Unit invoke(SearchResponse searchResponse) {
                        invoke2(searchResponse);
                        return Unit.INSTANCE;
                    }

                    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2(SearchResponse newSearchResponse) {
                        Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                        newSearchResponse.setPosterUrl("");
                    }
                }, 4, null));
                i = i3;
            }
            return arrayList2;
        }
        ResultKt.throwOnFailure(obj3);
        String str2 = getMainUrl() + "/search.php?search_type=novel&word=" + Uri.encode(str) + "&order=hyoka";
        Requests app = MainActivity.INSTANCE.getApp();
        c02001.L$0 = this;
        c02001.label = 1;
        obj = coroutine_suspended;
        obj2 = Requests.get$default(app, str2, null, null, null, null, false, 0, null, 0L, null, false, null, c02001, 4094, null);
        if (obj2 == obj) {
            return obj;
        }
        syosetuProvider = this;
        Elements elementsSelect = ((NiceResponse) obj2).getDocument().select("div.searchkekka_box");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList3 = new ArrayList();
        Iterator<Element> it = elementsSelect.iterator();
        while (it.hasNext()) {
            Element elementSelectFirst = it.next().selectFirst(".novel_h a");
            if (elementSelectFirst == null) {
                rawNovelItem = null;
            } else {
                Intrinsics.checkNotNull(elementSelectFirst);
                String strText = elementSelectFirst.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String string = StringsKt.trim((CharSequence) strText).toString();
                String strAttr = elementSelectFirst.attr("href");
                Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
                rawNovelItem = new RawNovelItem(string, strAttr);
            }
            if (rawNovelItem != null) {
                arrayList3.add(rawNovelItem);
            }
        }
        arrayList = arrayList3;
        ArrayList arrayList4 = arrayList;
        ArrayList arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList4, 10));
        Iterator it2 = arrayList4.iterator();
        while (it2.hasNext()) {
            arrayList5.add(((RawNovelItem) it2.next()).getTitle());
        }
        c02001.L$0 = syosetuProvider;
        c02001.L$1 = arrayList;
        c02001.label = 2;
        Object objTranslateToEnBulk = syosetuProvider.translateToEnBulk(arrayList5, c02001);
        if (objTranslateToEnBulk == obj) {
            return obj;
        }
        obj3 = objTranslateToEnBulk;
        syosetuProvider2 = syosetuProvider;
        list = (List) obj3;
        Iterable iterable2 = arrayList;
        arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable2, 10));
        i = 0;
        while (r3.hasNext()) {
            int i4 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            rawNovelItem2 = (RawNovelItem) obj4;
            title = (String) CollectionsKt.getOrNull(list, i);
            if (title == null) {
                title = rawNovelItem2.getTitle();
            }
            arrayList2.add(MainAPIKt.newSearchResponse$default(syosetuProvider2, title, rawNovelItem2.getHref(), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.SyosetuProvider$search$2$1
                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(SearchResponse searchResponse) {
                    invoke2(searchResponse);
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(SearchResponse newSearchResponse) {
                    Intrinsics.checkNotNullParameter(newSearchResponse, "$this$newSearchResponse");
                    newSearchResponse.setPosterUrl("");
                }
            }, 4, null));
            i = i4;
        }
        return arrayList2;
    }
}
