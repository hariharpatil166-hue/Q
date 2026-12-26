package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.JsonPointer;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.DownloadLink;
import com.lagradost.quicknovel.EpubResponse;
import com.lagradost.quicknovel.HeadMainPageResponse;
import com.lagradost.quicknovel.LoadResponse;
import com.lagradost.quicknovel.MainAPI;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import com.lagradost.quicknovel.SearchResponse;
import com.lagradost.quicknovel.common.R;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntRange;
import kotlin.text.StringsKt;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Element;
import org.jsoup.parser.Parser;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: StandardEbooksProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010\u001cJ\u0018\u0010\u001d\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u0005H\u0082@¢\u0006\u0002\u0010\u001cJ\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001b\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010\u001cJ4\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\f2\b\u0010\"\u001a\u0004\u0018\u00010\u00052\b\u0010#\u001a\u0004\u0018\u00010\u00052\b\u0010$\u001a\u0004\u0018\u00010\u0005H\u0096@¢\u0006\u0002\u0010%J\u001c\u0010&\u001a\b\u0012\u0004\u0012\u00020'0\u00152\u0006\u0010\u001b\u001a\u00020\u0005H\u0082@¢\u0006\u0002\u0010\u001cJ\u001c\u0010(\u001a\b\u0012\u0004\u0012\u00020'0\u00152\u0006\u0010\u001b\u001a\u00020\u0005H\u0082@¢\u0006\u0002\u0010\u001cJ\u001e\u0010)\u001a\n\u0012\u0004\u0012\u00020'\u0018\u00010\u00152\u0006\u0010*\u001a\u00020\u0005H\u0096@¢\u0006\u0002\u0010\u001cR\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00020\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0014\u0010\u0012\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011R&\u0010\u0014\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00160\u0015X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018¨\u0006+"}, d2 = {"Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "browserHeaders", "", "", "hasMainPage", "", "getHasMainPage", "()Z", "headers", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "tags", "", "Lkotlin/Pair;", "getTags", "()Ljava/util/List;", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadFromHtmlFallback", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseStandardEbooksHtml", "Lcom/lagradost/quicknovel/SearchResponse;", "parseStandardEbooksOpds", "search", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class StandardEbooksProvider extends MainAPI {
    private final String name = "Standard Ebooks";
    private final String mainUrl = "https://standardebooks.org";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_placeholder;
    private final List<Pair<String, String>> tags = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("All", ""), TuplesKt.to("New Releases", "feeds/opds/new-releases")});
    private final Map<String, String> headers = MapsKt.mapOf(TuplesKt.to("User-Agent", "EpistemeReader/1.0 (Android)"));
    private final Map<String, String> browserHeaders = MapsKt.mapOf(TuplesKt.to("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"));

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StandardEbooksProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StandardEbooksProvider", f = "StandardEbooksProvider.kt", i = {0, 0}, l = {170, 177, 223}, m = "load", n = {"this", "url"}, s = {"L$0", "L$1"})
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
            return StandardEbooksProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StandardEbooksProvider", f = "StandardEbooksProvider.kt", i = {0, 0}, l = {235, 278}, m = "loadFromHtmlFallback", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C01851 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01851(Continuation<? super C01851> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return StandardEbooksProvider.this.loadFromHtmlFallback(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StandardEbooksProvider", f = "StandardEbooksProvider.kt", i = {0}, l = {99}, m = "parseStandardEbooksHtml", n = {"this"}, s = {"L$0"})
    static final class C01891 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01891(Continuation<? super C01891> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return StandardEbooksProvider.this.parseStandardEbooksHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksOpds$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StandardEbooksProvider", f = "StandardEbooksProvider.kt", i = {0}, l = {129}, m = "parseStandardEbooksOpds", n = {"this"}, s = {"L$0"})
    static final class C01901 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01901(Continuation<? super C01901> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return StandardEbooksProvider.this.parseStandardEbooksOpds(null, this);
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) {
        return null;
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

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StandardEbooksProvider$loadMainPage$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$loadMainPage$2", f = "StandardEbooksProvider.kt", i = {0, 1}, l = {69, 73}, m = "invokeSuspend", n = {"urls", "url"}, s = {"L$0", "L$0"})
    static final class C01882 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super HeadMainPageResponse>, Object> {
        final /* synthetic */ int $page;
        final /* synthetic */ String $tag;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ StandardEbooksProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C01882(String str, int i, StandardEbooksProvider standardEbooksProvider, Continuation<? super C01882> continuation) {
            super(2, continuation);
            this.$tag = str;
            this.$page = i;
            this.this$0 = standardEbooksProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C01882 c01882 = new C01882(this.$tag, this.$page, this.this$0, continuation);
            c01882.L$0 = obj;
            return c01882;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super HeadMainPageResponse> continuation) {
            return ((C01882) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            String str;
            StringBuilder sbAppend;
            List list;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i == 1) {
                    list = (List) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    return new HeadMainPageResponse((String) CollectionsKt.first(list), CollectionsKt.flatten((Iterable) obj));
                }
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str = (String) this.L$0;
                ResultKt.throwOnFailure(obj);
                return new HeadMainPageResponse(str, (List) obj);
            }
            ResultKt.throwOnFailure(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            String str2 = this.$tag;
            String str3 = (str2 == null || StringsKt.isBlank(str2) || Intrinsics.areEqual(this.$tag, "null") || Intrinsics.areEqual(this.$tag, "All") || Intrinsics.areEqual(this.$tag, "none")) ? "ebooks" : this.$tag;
            if (!Intrinsics.areEqual(str3, "ebooks")) {
                String str4 = this.this$0.getMainUrl() + "/" + str3;
                this.L$0 = str4;
                this.label = 2;
                Object standardEbooksOpds = this.this$0.parseStandardEbooksOpds(str4, this);
                if (standardEbooksOpds == coroutine_suspended) {
                    return coroutine_suspended;
                }
                str = str4;
                obj = standardEbooksOpds;
                return new HeadMainPageResponse(str, (List) obj);
            }
            int i2 = this.$page;
            int i3 = (i2 * 2) - 1;
            int i4 = i2 * 2;
            String[] strArr = new String[2];
            if (i3 > 1) {
                sbAppend = new StringBuilder().append(this.this$0.getMainUrl()).append("/ebooks?page=").append(i3);
            } else {
                sbAppend = new StringBuilder().append(this.this$0.getMainUrl()).append("/ebooks");
            }
            strArr[0] = sbAppend.toString();
            strArr[1] = this.this$0.getMainUrl() + "/ebooks?page=" + i4;
            List listListOf = CollectionsKt.listOf((Object[]) strArr);
            List list2 = listListOf;
            StandardEbooksProvider standardEbooksProvider = this.this$0;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
            Iterator it = list2.iterator();
            while (it.hasNext()) {
                arrayList.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new StandardEbooksProvider$loadMainPage$2$deferreds$1$1(standardEbooksProvider, (String) it.next(), null), 3, null));
            }
            this.L$0 = listListOf;
            this.label = 1;
            obj = AwaitKt.awaitAll(arrayList, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            list = listListOf;
            return new HeadMainPageResponse((String) CollectionsKt.first(list), CollectionsKt.flatten((Iterable) obj));
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) {
        return CoroutineScopeKt.coroutineScope(new C01882(str3, i, this, null), continuation);
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StandardEbooksProvider$search$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/SearchResponse;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$search$2", f = "StandardEbooksProvider.kt", i = {}, l = {91}, m = "invokeSuspend", n = {}, s = {})
    static final class C01912 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends SearchResponse>>, Object> {
        final /* synthetic */ String $query;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ StandardEbooksProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C01912(String str, StandardEbooksProvider standardEbooksProvider, Continuation<? super C01912> continuation) {
            super(2, continuation);
            this.$query = str;
            this.this$0 = standardEbooksProvider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C01912 c01912 = new C01912(this.$query, this.this$0, continuation);
            c01912.L$0 = obj;
            return c01912;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends SearchResponse>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<SearchResponse>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<SearchResponse>> continuation) {
            return ((C01912) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                String strEncode = URLEncoder.encode(this.$query, "utf-8");
                IntRange intRange = new IntRange(1, 3);
                StandardEbooksProvider standardEbooksProvider = this.this$0;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(intRange, 10));
                Iterator<Integer> it = intRange.iterator();
                while (it.hasNext()) {
                    arrayList.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new StandardEbooksProvider$search$2$deferreds$1$1(standardEbooksProvider, strEncode, ((IntIterator) it).nextInt(), null), 3, null));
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
            List listFlatten = CollectionsKt.flatten((Iterable) obj);
            if (!listFlatten.isEmpty()) {
                return listFlatten;
            }
            return null;
        }
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) {
        return CoroutineScopeKt.coroutineScope(new C01912(str, this, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object parseStandardEbooksHtml(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01891 c01891;
        final StandardEbooksProvider standardEbooksProvider;
        String strText;
        if (continuation instanceof C01891) {
            c01891 = (C01891) continuation;
            if ((c01891.label & Integer.MIN_VALUE) != 0) {
                c01891.label -= Integer.MIN_VALUE;
            } else {
                c01891 = new C01891(continuation);
            }
        } else {
            c01891 = new C01891(continuation);
        }
        Object obj = c01891.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01891.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.browserHeaders;
            c01891.L$0 = this;
            c01891.label = 1;
            Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, c01891, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            standardEbooksProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            standardEbooksProvider = (StandardEbooksProvider) c01891.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = Jsoup.parse(((NiceResponse) obj).getText()).select("ol.ebooks-list li[about]");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            String strAttr = element.attr("about");
            Intrinsics.checkNotNull(strAttr);
            SearchResponse searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            searchResponseNewSearchResponse$default = null;
            if (strAttr.length() <= 0) {
                strAttr = null;
            }
            if (strAttr != null) {
                Element elementSelectFirst = element.selectFirst("p a[property='schema:name']");
                if (elementSelectFirst == null) {
                    elementSelectFirst = element.selectFirst("p a");
                }
                if (elementSelectFirst != null && (strText = elementSelectFirst.text()) != null) {
                    Intrinsics.checkNotNull(strText);
                    String string = StringsKt.trim((CharSequence) strText).toString();
                    if (string != null) {
                        Element elementSelectFirst2 = element.selectFirst("img[src*=images/covers]");
                        final String strAttr2 = elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null;
                        StandardEbooksProvider standardEbooksProvider2 = standardEbooksProvider;
                        searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(standardEbooksProvider2, string, MainAPIKt.fixUrl(standardEbooksProvider2, strAttr), false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksHtml$2$1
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
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:35:0x00db A[PHI: r6
      0x00db: PHI (r6v13 java.lang.String) = (r6v11 java.lang.String), (r6v21 java.lang.String) binds: [B:40:0x00eb, B:33:0x00d8] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:36:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:38:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:39:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:41:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:45:0x010c  */
    /* JADX WARN: Code duplicated, block: B:47:0x012f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0148  */
    /* JADX WARN: Code duplicated, block: B:57:0x0150  */
    /* JADX WARN: Code duplicated, block: B:60:0x0163  */
    /* JADX WARN: Code duplicated, block: B:66:0x0186  */
    /* JADX WARN: Code duplicated, block: B:67:0x018b  */
    /* JADX WARN: Code duplicated, block: B:69:0x019f  */
    /* JADX WARN: Code duplicated, block: B:79:0x0140 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:80:0x0139 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:82:0x0180 A[SYNTHETIC] */
    public final Object parseStandardEbooksOpds(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01901 c01901;
        final StandardEbooksProvider standardEbooksProvider;
        Iterator<Element> it;
        SearchResponse searchResponseNewSearchResponse$default;
        String strText;
        Element elementSelectFirst;
        String strAttr;
        Iterator<Element> it2;
        String str2;
        Element next;
        Element element;
        Iterator<Element> it3;
        Object next2;
        Element element2;
        final String strAttr2;
        String strAttr3;
        String str3;
        String strText2;
        if (continuation instanceof C01901) {
            c01901 = (C01901) continuation;
            if ((c01901.label & Integer.MIN_VALUE) != 0) {
                c01901.label -= Integer.MIN_VALUE;
            } else {
                c01901 = new C01901(continuation);
            }
        } else {
            c01901 = new C01901(continuation);
        }
        Object obj = c01901.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c01901.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.headers;
            c01901.L$0 = this;
            c01901.label = 1;
            Object obj2 = Requests.get$default(app, str, map, null, null, null, false, 0, null, 0L, null, false, null, c01901, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = obj2;
            standardEbooksProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            standardEbooksProvider = (StandardEbooksProvider) c01901.L$0;
            ResultKt.throwOnFailure(obj);
        }
        Elements elementsSelect = Jsoup.parse(((NiceResponse) obj).getText(), "", Parser.xmlParser()).select("entry");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        ArrayList arrayList = new ArrayList();
        Iterator<Element> it4 = elementsSelect.iterator();
        while (it4.hasNext()) {
            Element next3 = it4.next();
            Element elementSelectFirst2 = next3.selectFirst("title");
            if (elementSelectFirst2 == null || (strText = elementSelectFirst2.text()) == null) {
                it = it4;
                searchResponseNewSearchResponse$default = null;
            } else {
                Intrinsics.checkNotNull(strText);
                String string = StringsKt.trim((CharSequence) strText).toString();
                if (string == null) {
                    it = it4;
                    searchResponseNewSearchResponse$default = null;
                } else {
                    Element elementSelectFirst3 = next3.selectFirst("id");
                    if (elementSelectFirst3 == null || (strText2 = elementSelectFirst3.text()) == null) {
                        elementSelectFirst = next3.selectFirst("link[rel=alternate]");
                        if (elementSelectFirst != null) {
                            strAttr = elementSelectFirst.attr("href");
                        } else {
                            strAttr = null;
                        }
                        if (strAttr == null) {
                            it = it4;
                            searchResponseNewSearchResponse$default = null;
                        } else {
                            String str4 = strAttr;
                            Elements elementsSelect2 = next3.select("link");
                            Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
                            it2 = elementsSelect2.iterator();
                            while (true) {
                                if (!it2.hasNext()) {
                                    it = it4;
                                    str2 = null;
                                    next = null;
                                    break;
                                }
                                next = it2.next();
                                String strAttr4 = next.attr("rel");
                                Intrinsics.checkNotNull(strAttr4);
                                str3 = strAttr4;
                                it = it4;
                                Iterator<Element> it5 = it2;
                                str2 = null;
                                if (!StringsKt.contains$default((CharSequence) str3, (CharSequence) "image", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "thumbnail", false, 2, (Object) null)) {
                                    break;
                                }
                                it4 = it;
                                it2 = it5;
                            }
                            element = next;
                            if (element != null || (strAttr2 = element.attr("href")) == null) {
                                Elements elementsSelect3 = next3.select("link");
                                Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
                                it3 = elementsSelect3.iterator();
                                do {
                                    if (!it3.hasNext()) {
                                        next2 = str2;
                                        break;
                                    }
                                    next2 = it3.next();
                                    strAttr3 = ((Element) next2).attr("rel");
                                    Intrinsics.checkNotNullExpressionValue(strAttr3, "attr(...)");
                                } while (!StringsKt.contains((CharSequence) strAttr3, (CharSequence) "thumbnail", true));
                                element2 = (Element) next2;
                                if (element2 != null) {
                                    strAttr2 = element2.attr("href");
                                } else {
                                    strAttr2 = str2;
                                }
                            }
                            searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(standardEbooksProvider, string, str4, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksOpds$2$1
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
                    } else {
                        Intrinsics.checkNotNull(strText2);
                        strAttr = StringsKt.trim((CharSequence) strText2).toString();
                        if (strAttr == null) {
                            elementSelectFirst = next3.selectFirst("link[rel=alternate]");
                            if (elementSelectFirst != null) {
                                strAttr = elementSelectFirst.attr("href");
                            } else {
                                strAttr = null;
                            }
                            if (strAttr == null) {
                                it = it4;
                                searchResponseNewSearchResponse$default = null;
                            } else {
                                String str5 = strAttr;
                                Elements elementsSelect4 = next3.select("link");
                                Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
                                it2 = elementsSelect4.iterator();
                                while (true) {
                                    if (!it2.hasNext()) {
                                        it = it4;
                                        str2 = null;
                                        next = null;
                                        break;
                                    }
                                    next = it2.next();
                                    String strAttr5 = next.attr("rel");
                                    Intrinsics.checkNotNull(strAttr5);
                                    str3 = strAttr5;
                                    it = it4;
                                    Iterator<Element> it6 = it2;
                                    str2 = null;
                                    if (!StringsKt.contains$default((CharSequence) str3, (CharSequence) "image", false, 2, (Object) null)) {
                                    }
                                    it4 = it;
                                    it2 = it6;
                                }
                                element = next;
                                if (element != null) {
                                    Elements elementsSelect5 = next3.select("link");
                                    Intrinsics.checkNotNullExpressionValue(elementsSelect5, "select(...)");
                                    it3 = elementsSelect5.iterator();
                                    do {
                                        if (!it3.hasNext()) {
                                            next2 = str2;
                                            break;
                                        }
                                        next2 = it3.next();
                                        strAttr3 = ((Element) next2).attr("rel");
                                        Intrinsics.checkNotNullExpressionValue(strAttr3, "attr(...)");
                                    } while (!StringsKt.contains((CharSequence) strAttr3, (CharSequence) "thumbnail", true));
                                    element2 = (Element) next2;
                                    if (element2 != null) {
                                        strAttr2 = element2.attr("href");
                                    } else {
                                        strAttr2 = str2;
                                    }
                                } else {
                                    Elements elementsSelect6 = next3.select("link");
                                    Intrinsics.checkNotNullExpressionValue(elementsSelect6, "select(...)");
                                    it3 = elementsSelect6.iterator();
                                    do {
                                        if (!it3.hasNext()) {
                                            next2 = str2;
                                            break;
                                        }
                                        next2 = it3.next();
                                        strAttr3 = ((Element) next2).attr("rel");
                                        Intrinsics.checkNotNullExpressionValue(strAttr3, "attr(...)");
                                    } while (!StringsKt.contains((CharSequence) strAttr3, (CharSequence) "thumbnail", true));
                                    element2 = (Element) next2;
                                    if (element2 != null) {
                                        strAttr2 = element2.attr("href");
                                    } else {
                                        strAttr2 = str2;
                                    }
                                }
                                searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(standardEbooksProvider, string, str5, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksOpds$2$1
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
                        } else {
                            String str6 = strAttr;
                            Elements elementsSelect7 = next3.select("link");
                            Intrinsics.checkNotNullExpressionValue(elementsSelect7, "select(...)");
                            it2 = elementsSelect7.iterator();
                            while (true) {
                                if (!it2.hasNext()) {
                                    it = it4;
                                    str2 = null;
                                    next = null;
                                    break;
                                }
                                next = it2.next();
                                String strAttr6 = next.attr("rel");
                                Intrinsics.checkNotNull(strAttr6);
                                str3 = strAttr6;
                                it = it4;
                                Iterator<Element> it7 = it2;
                                str2 = null;
                                if (!StringsKt.contains$default((CharSequence) str3, (CharSequence) "image", false, 2, (Object) null)) {
                                }
                                it4 = it;
                                it2 = it7;
                            }
                            element = next;
                            if (element != null) {
                                Elements elementsSelect8 = next3.select("link");
                                Intrinsics.checkNotNullExpressionValue(elementsSelect8, "select(...)");
                                it3 = elementsSelect8.iterator();
                                do {
                                    if (!it3.hasNext()) {
                                        next2 = str2;
                                        break;
                                    }
                                    next2 = it3.next();
                                    strAttr3 = ((Element) next2).attr("rel");
                                    Intrinsics.checkNotNullExpressionValue(strAttr3, "attr(...)");
                                } while (!StringsKt.contains((CharSequence) strAttr3, (CharSequence) "thumbnail", true));
                                element2 = (Element) next2;
                                if (element2 != null) {
                                    strAttr2 = element2.attr("href");
                                } else {
                                    strAttr2 = str2;
                                }
                            } else {
                                Elements elementsSelect9 = next3.select("link");
                                Intrinsics.checkNotNullExpressionValue(elementsSelect9, "select(...)");
                                it3 = elementsSelect9.iterator();
                                do {
                                    if (!it3.hasNext()) {
                                        next2 = str2;
                                        break;
                                    }
                                    next2 = it3.next();
                                    strAttr3 = ((Element) next2).attr("rel");
                                    Intrinsics.checkNotNullExpressionValue(strAttr3, "attr(...)");
                                } while (!StringsKt.contains((CharSequence) strAttr3, (CharSequence) "thumbnail", true));
                                element2 = (Element) next2;
                                if (element2 != null) {
                                    strAttr2 = element2.attr("href");
                                } else {
                                    strAttr2 = str2;
                                }
                            }
                            searchResponseNewSearchResponse$default = MainAPIKt.newSearchResponse$default(standardEbooksProvider, string, str6, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksOpds$2$1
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
                }
            }
            if (searchResponseNewSearchResponse$default != null) {
                arrayList.add(searchResponseNewSearchResponse$default);
            }
            it4 = it;
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:143:0x0377 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:144:0x0379  */
    /* JADX WARN: Code duplicated, block: B:149:0x0397  */
    /* JADX WARN: Code duplicated, block: B:154:0x03ad  */
    /* JADX WARN: Code duplicated, block: B:156:0x03b8  */
    /* JADX WARN: Code duplicated, block: B:158:0x03bd  */
    /* JADX WARN: Code duplicated, block: B:160:0x03ca  */
    /* JADX WARN: Code duplicated, block: B:161:0x03cd  */
    /* JADX WARN: Code duplicated, block: B:164:0x03d7  */
    /* JADX WARN: Code duplicated, block: B:167:0x03f0  */
    /* JADX WARN: Code duplicated, block: B:169:0x03f3  */
    /* JADX WARN: Code duplicated, block: B:170:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:31:0x010b  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:91:0x027f  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        Object obj2;
        StandardEbooksProvider standardEbooksProvider;
        Element next;
        String string;
        String string2;
        String strText;
        String str2;
        String str3;
        String str4;
        Object obj3;
        Element next2;
        String str5;
        Iterator<Element> it;
        ArrayList arrayList;
        AnonymousClass1 anonymousClass2;
        String str6;
        String str7;
        String str8;
        int i;
        boolean z;
        Object obj4;
        boolean z2;
        int i2;
        boolean z3;
        int i3;
        Object obj5;
        String str9;
        String upperCase;
        LinkEntry linkEntry;
        String str10;
        String strText2;
        String strText3;
        String string3;
        String strText4;
        String str11 = str;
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
        Object objNewEpubResponse$default = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i4 = anonymousClass1.label;
        if (i4 == 0) {
            ResultKt.throwOnFailure(objNewEpubResponse$default);
            String str12 = getMainUrl() + "/feeds/opds/all?query=" + URLEncoder.encode(StringsKt.substringAfterLast$default(StringsKt.trimEnd(str11, JsonPointer.SEPARATOR), "/", (String) null, 2, (Object) null), "utf-8");
            Requests app = MainActivity.INSTANCE.getApp();
            Map<String, String> map = this.headers;
            anonymousClass1.L$0 = this;
            anonymousClass1.L$1 = str11;
            anonymousClass1.label = 1;
            obj = Requests.get$default(app, str12, map, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4092, null);
            obj2 = coroutine_suspended;
            if (obj == obj2) {
                return obj2;
            }
            standardEbooksProvider = this;
        } else {
            if (i4 != 1) {
                if (i4 == 2) {
                    ResultKt.throwOnFailure(objNewEpubResponse$default);
                }
                if (i4 == 3) {
                    ResultKt.throwOnFailure(objNewEpubResponse$default);
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str11 = (String) anonymousClass1.L$1;
            StandardEbooksProvider standardEbooksProvider2 = (StandardEbooksProvider) anonymousClass1.L$0;
            ResultKt.throwOnFailure(objNewEpubResponse$default);
            standardEbooksProvider = standardEbooksProvider2;
            obj = objNewEpubResponse$default;
            obj2 = coroutine_suspended;
        }
        String str13 = "";
        Elements elementsSelect = Jsoup.parse(((NiceResponse) obj).getText(), "", Parser.xmlParser()).select("entry");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Iterator<Element> it2 = elementsSelect.iterator();
        do {
            if (!it2.hasNext()) {
                next = null;
                break;
            }
            next = it2.next();
            Element elementSelectFirst = next.selectFirst("id");
            if (elementSelectFirst == null || (strText4 = elementSelectFirst.text()) == null) {
                string3 = "";
            } else {
                Intrinsics.checkNotNull(strText4);
                string3 = StringsKt.trim((CharSequence) strText4).toString();
                if (string3 == null) {
                    string3 = "";
                }
            }
            if (Intrinsics.areEqual(string3, str11)) {
                break;
            }
        } while (!Intrinsics.areEqual(StringsKt.trimEnd(string3, JsonPointer.SEPARATOR), StringsKt.trimEnd(str11, JsonPointer.SEPARATOR)));
        Element element = next;
        if (element == null) {
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.label = 2;
            objNewEpubResponse$default = standardEbooksProvider.loadFromHtmlFallback(str11, anonymousClass1);
            return objNewEpubResponse$default == obj2 ? obj2 : objNewEpubResponse$default;
        }
        String str14 = "title";
        Element elementSelectFirst2 = element.selectFirst("title");
        if (elementSelectFirst2 == null || (strText3 = elementSelectFirst2.text()) == null || (string = StringsKt.trim((CharSequence) strText3).toString()) == null) {
            string = "Unknown Book";
        }
        Element elementSelectFirst3 = element.selectFirst("author name");
        String strText5 = elementSelectFirst3 != null ? elementSelectFirst3.text() : null;
        Element elementSelectFirst4 = element.selectFirst("summary");
        if (elementSelectFirst4 == null || (strText2 = elementSelectFirst4.text()) == null || (string2 = StringsKt.trim((CharSequence) strText2).toString()) == null) {
            Element elementSelectFirst5 = element.selectFirst("content");
            string2 = (elementSelectFirst5 == null || (strText = elementSelectFirst5.text()) == null) ? null : StringsKt.trim((CharSequence) strText).toString();
        }
        Elements elementsSelect2 = element.select("link");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        Iterator<Element> it3 = elementsSelect2.iterator();
        while (true) {
            str2 = "rel";
            if (!it3.hasNext()) {
                str3 = str11;
                str4 = str13;
                obj3 = obj2;
                next2 = null;
                break;
            }
            next2 = it3.next();
            String strAttr = next2.attr("rel");
            Intrinsics.checkNotNull(strAttr);
            String str15 = strAttr;
            str4 = str13;
            str3 = str11;
            Iterator<Element> it4 = it3;
            obj3 = obj2;
            if (StringsKt.contains$default((CharSequence) str15, (CharSequence) "image", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str15, (CharSequence) "thumbnail", false, 2, (Object) null)) {
                break;
            }
            str13 = str4;
            it3 = it4;
            str11 = str3;
            obj2 = obj3;
        }
        Element element2 = next2;
        String str16 = "href";
        String strAttr2 = element2 != null ? element2.attr("href") : null;
        Elements elementsSelect3 = element.select("category[scheme*=vocab/subjects]");
        Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
        Elements elements = elementsSelect3;
        String str17 = string;
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
        Iterator<Element> it5 = elements.iterator();
        while (it5.hasNext()) {
            arrayList2.add(it5.next().attr("term"));
        }
        ArrayList arrayList3 = arrayList2;
        Elements elementsSelect4 = element.select("link");
        Intrinsics.checkNotNullExpressionValue(elementsSelect4, "select(...)");
        ArrayList arrayList4 = new ArrayList();
        Iterator<Element> it6 = elementsSelect4.iterator();
        while (it6.hasNext()) {
            Element next3 = it6.next();
            String strAttr3 = next3.attr(str2);
            Intrinsics.checkNotNull(strAttr3);
            if (StringsKt.contains((CharSequence) strAttr3, (CharSequence) "acquisition", true)) {
                String strAttr4 = next3.attr(str16);
                Intrinsics.checkNotNull(strAttr4);
                if (strAttr4.length() <= 0) {
                    strAttr4 = null;
                }
                if (strAttr4 == null) {
                    arrayList = arrayList3;
                    str5 = str16;
                    anonymousClass2 = anonymousClass1;
                    it = it6;
                    str6 = string2;
                    str7 = str14;
                    str8 = str2;
                } else {
                    String strAttr5 = next3.attr("type");
                    if (strAttr5 == null) {
                        strAttr5 = str4;
                    } else {
                        Intrinsics.checkNotNull(strAttr5);
                    }
                    String strAttr6 = next3.attr(str14);
                    if (strAttr6 == null) {
                        strAttr6 = str4;
                    } else {
                        Intrinsics.checkNotNull(strAttr6);
                    }
                    String str18 = strAttr5;
                    str5 = str16;
                    it = it6;
                    boolean z4 = StringsKt.contains((CharSequence) str18, (CharSequence) "epub", true) || StringsKt.contains((CharSequence) str18, (CharSequence) "kepub", true);
                    if (z4) {
                        str7 = str14;
                        String str19 = strAttr4;
                        str8 = str2;
                        arrayList = arrayList3;
                        anonymousClass2 = anonymousClass1;
                        str6 = string2;
                        i = 2;
                        z = false;
                        obj4 = null;
                        if (!StringsKt.contains$default((CharSequence) str19, (CharSequence) "advanced", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str19, (CharSequence) "kepub", false, 2, (Object) null)) {
                            i2 = 0;
                        }
                        z2 = true;
                        if (StringsKt.contains(str18, "xhtml", z2)) {
                            if (z4) {
                                str10 = strAttr4;
                                z3 = false;
                                i3 = 2;
                                obj5 = null;
                                if (StringsKt.contains$default((CharSequence) str10, (CharSequence) "advanced", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str10, (CharSequence) "kepub", false, 2, (Object) null)) {
                                    strAttr6 = "EPUB";
                                }
                                linkEntry = new LinkEntry(i2, strAttr6, MainAPIKt.fixUrl(standardEbooksProvider, strAttr4));
                            } else {
                                z3 = false;
                                i3 = 2;
                                obj5 = null;
                            }
                            str9 = strAttr4;
                            if (StringsKt.contains$default(str9, "advanced", z3, i3, obj5) || !z4) {
                                if (StringsKt.contains((CharSequence) str18, (CharSequence) "kepub", true)) {
                                    strAttr6 = "EPUB (Kobo)";
                                } else if (StringsKt.contains$default((CharSequence) str9, (CharSequence) ".azw3", false, 2, (Object) null)) {
                                    strAttr6 = "AZW3 (Kindle)";
                                } else if (strAttr6.length() <= 0) {
                                    upperCase = StringsKt.substringAfterLast$default(strAttr5, "/", (String) null, 2, (Object) null).toUpperCase(Locale.ROOT);
                                    Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                                    if (upperCase.length() <= 0) {
                                        upperCase = null;
                                    }
                                    if (upperCase == null) {
                                        strAttr6 = "Download";
                                    } else {
                                        strAttr6 = upperCase;
                                    }
                                }
                                linkEntry = new LinkEntry(i2, strAttr6, MainAPIKt.fixUrl(standardEbooksProvider, strAttr4));
                            } else {
                                strAttr6 = "EPUB (Advanced)";
                            }
                            linkEntry = new LinkEntry(i2, strAttr6, MainAPIKt.fixUrl(standardEbooksProvider, strAttr4));
                        }
                    } else {
                        arrayList = arrayList3;
                        anonymousClass2 = anonymousClass1;
                        str6 = string2;
                        str7 = str14;
                        str8 = str2;
                        i = 2;
                        z = false;
                        obj4 = null;
                    }
                    if (z4 && StringsKt.contains$default(strAttr4, "advanced", z, i, obj4)) {
                        i2 = 1;
                        z2 = true;
                    } else {
                        z2 = true;
                        if (StringsKt.contains((CharSequence) str18, (CharSequence) "kepub", true)) {
                            i2 = 2;
                        } else if (StringsKt.contains((CharSequence) str18, (CharSequence) "mobipocket", true)) {
                            i2 = 3;
                        } else if (StringsKt.contains$default((CharSequence) strAttr4, (CharSequence) ".azw3", false, 2, (Object) null)) {
                            z2 = true;
                            i2 = 3;
                        } else {
                            z2 = true;
                            i2 = StringsKt.contains((CharSequence) str18, (CharSequence) "xhtml", true) ? 99 : 50;
                        }
                    }
                    if (StringsKt.contains(str18, "xhtml", z2)) {
                        if (z4) {
                            str10 = strAttr4;
                            z3 = false;
                            i3 = 2;
                            obj5 = null;
                            if (StringsKt.contains$default((CharSequence) str10, (CharSequence) "advanced", false, 2, (Object) null)) {
                            }
                            linkEntry = new LinkEntry(i2, strAttr6, MainAPIKt.fixUrl(standardEbooksProvider, strAttr4));
                        } else {
                            z3 = false;
                            i3 = 2;
                            obj5 = null;
                        }
                        str9 = strAttr4;
                        if (StringsKt.contains$default(str9, "advanced", z3, i3, obj5)) {
                            if (StringsKt.contains((CharSequence) str18, (CharSequence) "kepub", true)) {
                                strAttr6 = "EPUB (Kobo)";
                            } else if (StringsKt.contains$default((CharSequence) str9, (CharSequence) ".azw3", false, 2, (Object) null)) {
                                strAttr6 = "AZW3 (Kindle)";
                            } else if (strAttr6.length() <= 0) {
                                upperCase = StringsKt.substringAfterLast$default(strAttr5, "/", (String) null, 2, (Object) null).toUpperCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                                if (upperCase.length() <= 0) {
                                    upperCase = null;
                                }
                                if (upperCase == null) {
                                    strAttr6 = "Download";
                                } else {
                                    strAttr6 = upperCase;
                                }
                            }
                        } else if (StringsKt.contains((CharSequence) str18, (CharSequence) "kepub", true)) {
                            strAttr6 = "EPUB (Kobo)";
                        } else if (StringsKt.contains$default((CharSequence) str9, (CharSequence) ".azw3", false, 2, (Object) null)) {
                            strAttr6 = "AZW3 (Kindle)";
                        } else if (strAttr6.length() <= 0) {
                            upperCase = StringsKt.substringAfterLast$default(strAttr5, "/", (String) null, 2, (Object) null).toUpperCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                            if (upperCase.length() <= 0) {
                                upperCase = null;
                            }
                            if (upperCase == null) {
                                strAttr6 = "Download";
                            } else {
                                strAttr6 = upperCase;
                            }
                        }
                        linkEntry = new LinkEntry(i2, strAttr6, MainAPIKt.fixUrl(standardEbooksProvider, strAttr4));
                    }
                }
                linkEntry = null;
            } else {
                arrayList = arrayList3;
                str5 = str16;
                anonymousClass2 = anonymousClass1;
                it = it6;
                str6 = string2;
                str7 = str14;
                str8 = str2;
                linkEntry = null;
            }
            if (linkEntry != null) {
                arrayList4.add(linkEntry);
            }
            it6 = it;
            str16 = str5;
            str14 = str7;
            str2 = str8;
            anonymousClass1 = anonymousClass2;
            arrayList3 = arrayList;
            string2 = str6;
        }
        ArrayList arrayList5 = arrayList3;
        AnonymousClass1 anonymousClass3 = anonymousClass1;
        String str20 = string2;
        List<LinkEntry> listSortedWith = CollectionsKt.sortedWith(arrayList4, new Comparator() { // from class: com.lagradost.quicknovel.providers.StandardEbooksProvider$load$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((StandardEbooksProvider.LinkEntry) t).getPriority()), Integer.valueOf(((StandardEbooksProvider.LinkEntry) t2).getPriority()));
            }
        });
        ArrayList arrayList6 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith, 10));
        for (LinkEntry linkEntry2 : listSortedWith) {
            arrayList6.add(new DownloadLink(linkEntry2.getHref(), linkEntry2.getName(), null, null, null, null, 0L, 124, null));
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList7 = new ArrayList();
        for (Object obj6 : arrayList6) {
            if (hashSet.add(((DownloadLink) obj6).getUrl())) {
                arrayList7.add(obj6);
            }
        }
        ArrayList arrayList8 = arrayList7;
        if (arrayList8.isEmpty()) {
            return null;
        }
        AnonymousClass2 anonymousClass4 = new AnonymousClass2(strText5, standardEbooksProvider, strAttr2, str20, arrayList5, null);
        anonymousClass3.L$0 = null;
        anonymousClass3.L$1 = null;
        anonymousClass3.label = 3;
        objNewEpubResponse$default = MainAPIKt.newEpubResponse$default(standardEbooksProvider, str17, str3, arrayList8, false, anonymousClass4, anonymousClass3, 8, null);
        Object obj7 = obj3;
        return objNewEpubResponse$default == obj7 ? obj7 : objNewEpubResponse$default;
    }

    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(d1 = {"\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0004*\u0001\u0000\b\u008a\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0005HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J,\u0010\u0010\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001¢\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0017"}, d2 = {"com/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry", "", "priority", "", "name", "", "href", "(ILjava/lang/String;Ljava/lang/String;)V", "getHref", "()Ljava/lang/String;", "getName", "getPriority", "()I", "component1", "component2", "component3", "copy", "(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class LinkEntry {
        private final String href;
        private final String name;
        private final int priority;

        public static /* synthetic */ LinkEntry copy$default(LinkEntry linkEntry, int i, String str, String str2, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = linkEntry.priority;
            }
            if ((i2 & 2) != 0) {
                str = linkEntry.name;
            }
            if ((i2 & 4) != 0) {
                str2 = linkEntry.href;
            }
            return linkEntry.copy(i, str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getPriority() {
            return this.priority;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getHref() {
            return this.href;
        }

        public final LinkEntry copy(int priority, String name, String href) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(href, "href");
            return new LinkEntry(priority, name, href);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof LinkEntry)) {
                return false;
            }
            LinkEntry linkEntry = (LinkEntry) other;
            return this.priority == linkEntry.priority && Intrinsics.areEqual(this.name, linkEntry.name) && Intrinsics.areEqual(this.href, linkEntry.href);
        }

        public int hashCode() {
            return (((Integer.hashCode(this.priority) * 31) + this.name.hashCode()) * 31) + this.href.hashCode();
        }

        public String toString() {
            return "LinkEntry(priority=" + this.priority + ", name=" + this.name + ", href=" + this.href + ")";
        }

        public LinkEntry(int i, String name, String href) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(href, "href");
            this.priority = i;
            this.name = name;
            this.href = href;
        }

        public final String getHref() {
            return this.href;
        }

        public final String getName() {
            return this.name;
        }

        public final int getPriority() {
            return this.priority;
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StandardEbooksProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/EpubResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$load$2", f = "StandardEbooksProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<EpubResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $authorName;
        final /* synthetic */ String $coverUrl;
        final /* synthetic */ String $synopsis;
        final /* synthetic */ List<String> $tagsList;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ StandardEbooksProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, StandardEbooksProvider standardEbooksProvider, String str2, String str3, List<String> list, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$authorName = str;
            this.this$0 = standardEbooksProvider;
            this.$coverUrl = str2;
            this.$synopsis = str3;
            this.$tagsList = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$authorName, this.this$0, this.$coverUrl, this.$synopsis, this.$tagsList, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(EpubResponse epubResponse, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(epubResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            EpubResponse epubResponse = (EpubResponse) this.L$0;
            epubResponse.setAuthor(this.$authorName);
            epubResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, this.$coverUrl));
            String str = this.$synopsis;
            if (str == null) {
                str = "";
            }
            epubResponse.setSynopsis("[Download-Only Ebook Provider]\n\n" + str);
            List<String> listEmptyList = this.$tagsList;
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            epubResponse.setTags(CollectionsKt.plus((Collection<? extends String>) listEmptyList, "Download-Only"));
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:115:0x02bc  */
    /* JADX WARN: Code duplicated, block: B:120:0x02da  */
    /* JADX WARN: Code duplicated, block: B:125:0x02ef  */
    /* JADX WARN: Code duplicated, block: B:127:0x02fa  */
    /* JADX WARN: Code duplicated, block: B:129:0x02fe  */
    /* JADX WARN: Code duplicated, block: B:131:0x030a  */
    /* JADX WARN: Code duplicated, block: B:132:0x030d  */
    /* JADX WARN: Code duplicated, block: B:135:0x0328  */
    /* JADX WARN: Code duplicated, block: B:137:0x032b  */
    /* JADX WARN: Code duplicated, block: B:138:0x032e  */
    /* JADX WARN: Code duplicated, block: B:29:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:76:0x0204  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    public final Object loadFromHtmlFallback(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        C01851 c01851;
        Object obj;
        StandardEbooksProvider standardEbooksProvider;
        String str2;
        Element next;
        String string;
        String str3;
        String str4;
        String str5;
        Object obj2;
        int i;
        Element next2;
        Object obj3;
        boolean z;
        int i2;
        Object obj4;
        boolean z2;
        String str6;
        String upperCase;
        String str7;
        C0187LinkEntry c0187LinkEntry;
        String str8;
        String strText;
        String strText2;
        String string2;
        String strText3;
        if (continuation instanceof C01851) {
            c01851 = (C01851) continuation;
            if ((c01851.label & Integer.MIN_VALUE) != 0) {
                c01851.label -= Integer.MIN_VALUE;
            } else {
                c01851 = new C01851(continuation);
            }
        } else {
            c01851 = new C01851(continuation);
        }
        Object objNewEpubResponse$default = c01851.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c01851.label;
        if (i3 != 0) {
            if (i3 == 1) {
                String str9 = (String) c01851.L$1;
                StandardEbooksProvider standardEbooksProvider2 = (StandardEbooksProvider) c01851.L$0;
                ResultKt.throwOnFailure(objNewEpubResponse$default);
                str2 = str9;
                standardEbooksProvider = standardEbooksProvider2;
                obj = coroutine_suspended;
            } else {
                if (i3 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objNewEpubResponse$default);
            }
        }
        ResultKt.throwOnFailure(objNewEpubResponse$default);
        Requests app = MainActivity.INSTANCE.getApp();
        String str10 = getMainUrl() + "/feeds/opds/new-releases";
        Map<String, String> map = this.headers;
        c01851.L$0 = this;
        c01851.L$1 = str;
        c01851.label = 1;
        Object obj5 = Requests.get$default(app, str10, map, null, null, null, false, 0, null, 0L, null, false, null, c01851, 4092, null);
        obj = coroutine_suspended;
        if (obj5 == obj) {
            return obj;
        }
        standardEbooksProvider = this;
        str2 = str;
        objNewEpubResponse$default = obj5;
        String str11 = "";
        Elements elementsSelect = Jsoup.parse(((NiceResponse) objNewEpubResponse$default).getText(), "", Parser.xmlParser()).select("entry");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        Iterator<Element> it = elementsSelect.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            Element elementSelectFirst = next.selectFirst("id");
            if (elementSelectFirst == null || (strText3 = elementSelectFirst.text()) == null) {
                string2 = "";
            } else {
                Intrinsics.checkNotNull(strText3);
                string2 = StringsKt.trim((CharSequence) strText3).toString();
                if (string2 == null) {
                    string2 = "";
                }
            }
            if (Intrinsics.areEqual(string2, str2)) {
                break;
            }
        } while (!Intrinsics.areEqual(StringsKt.trimEnd(string2, JsonPointer.SEPARATOR), StringsKt.trimEnd(str2, JsonPointer.SEPARATOR)));
        Element element = next;
        if (element == null) {
            return null;
        }
        Element elementSelectFirst2 = element.selectFirst("title");
        if (elementSelectFirst2 == null || (strText2 = elementSelectFirst2.text()) == null || (string = StringsKt.trim((CharSequence) strText2).toString()) == null) {
            string = "Unknown Book";
        }
        Element elementSelectFirst3 = element.selectFirst("author name");
        String strText4 = elementSelectFirst3 != null ? elementSelectFirst3.text() : null;
        Element elementSelectFirst4 = element.selectFirst("summary");
        String string3 = (elementSelectFirst4 == null || (strText = elementSelectFirst4.text()) == null) ? null : StringsKt.trim((CharSequence) strText).toString();
        Elements elementsSelect2 = element.select("link");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        Iterator<Element> it2 = elementsSelect2.iterator();
        while (true) {
            str3 = "rel";
            if (!it2.hasNext()) {
                str4 = str11;
                str5 = str2;
                obj2 = obj;
                i = 2;
                next2 = null;
                break;
            }
            next2 = it2.next();
            Element element2 = next2;
            String strAttr = element2.attr("rel");
            Intrinsics.checkNotNullExpressionValue(strAttr, "attr(...)");
            str4 = str11;
            str5 = str2;
            obj2 = obj;
            Iterator<Element> it3 = it2;
            i = 2;
            if (StringsKt.contains$default((CharSequence) strAttr, (CharSequence) "image", false, 2, (Object) null)) {
                String strAttr2 = element2.attr("rel");
                Intrinsics.checkNotNullExpressionValue(strAttr2, "attr(...)");
                if (!StringsKt.contains$default((CharSequence) strAttr2, (CharSequence) "thumbnail", false, 2, (Object) null)) {
                    break;
                }
            }
            it2 = it3;
            str11 = str4;
            str2 = str5;
            obj = obj2;
        }
        Element element3 = next2;
        String str12 = "href";
        String strAttr3 = element3 != null ? element3.attr("href") : null;
        Elements elementsSelect3 = element.select("link");
        Intrinsics.checkNotNullExpressionValue(elementsSelect3, "select(...)");
        ArrayList arrayList = new ArrayList();
        Iterator<Element> it4 = elementsSelect3.iterator();
        while (it4.hasNext()) {
            Element next3 = it4.next();
            String strAttr4 = next3.attr(str3);
            Intrinsics.checkNotNull(strAttr4);
            if (StringsKt.contains((CharSequence) strAttr4, (CharSequence) "acquisition", true)) {
                String strAttr5 = next3.attr(str12);
                Intrinsics.checkNotNull(strAttr5);
                if (strAttr5.length() <= 0) {
                    strAttr5 = null;
                }
                if (strAttr5 == null) {
                    c0187LinkEntry = null;
                } else {
                    String strAttr6 = next3.attr("type");
                    if (strAttr6 == null) {
                        strAttr6 = str4;
                    } else {
                        Intrinsics.checkNotNull(strAttr6);
                    }
                    String str13 = strAttr6;
                    if (StringsKt.contains((CharSequence) str13, (CharSequence) "xhtml", true)) {
                        c0187LinkEntry = null;
                    } else {
                        boolean z3 = StringsKt.contains((CharSequence) str13, (CharSequence) "epub", true) || StringsKt.contains((CharSequence) str13, (CharSequence) "kepub", true);
                        if (z3) {
                            str12 = str12;
                            String str14 = strAttr5;
                            it4 = it4;
                            string = string;
                            str3 = str3;
                            obj3 = null;
                            z = false;
                            if (!StringsKt.contains$default((CharSequence) str14, (CharSequence) "advanced", false, i, (Object) null) && !StringsKt.contains$default((CharSequence) str14, (CharSequence) "kepub", false, i, (Object) null)) {
                                i2 = 0;
                            }
                            if (z3) {
                                str8 = strAttr5;
                                c01851 = c01851;
                                obj4 = null;
                                z2 = false;
                                if (StringsKt.contains$default((CharSequence) str8, (CharSequence) "advanced", false, i, (Object) null) && !StringsKt.contains$default((CharSequence) str8, (CharSequence) "kepub", false, i, (Object) null)) {
                                    str7 = "EPUB";
                                }
                                c0187LinkEntry = new C0187LinkEntry(i2, str7, MainAPIKt.fixUrl(standardEbooksProvider, strAttr5));
                            } else {
                                c01851 = c01851;
                                obj4 = null;
                                z2 = false;
                            }
                            str6 = strAttr5;
                            if (StringsKt.contains$default(str6, "advanced", z2, i, obj4) || !z3) {
                                if (StringsKt.contains((CharSequence) str13, (CharSequence) "kepub", true)) {
                                    str7 = "EPUB (Kobo)";
                                } else if (StringsKt.contains$default((CharSequence) str6, (CharSequence) ".azw3", false, i, (Object) null)) {
                                    str7 = "AZW3 (Kindle)";
                                } else {
                                    upperCase = StringsKt.substringAfterLast$default(strAttr6, "/", (String) null, i, (Object) null).toUpperCase(Locale.ROOT);
                                    Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                                    if (upperCase.length() <= 0) {
                                        upperCase = null;
                                    }
                                    if (upperCase == null) {
                                        str7 = "Download";
                                    } else {
                                        str7 = upperCase;
                                    }
                                }
                                c0187LinkEntry = new C0187LinkEntry(i2, str7, MainAPIKt.fixUrl(standardEbooksProvider, strAttr5));
                            } else {
                                str7 = "EPUB (Advanced)";
                            }
                            c0187LinkEntry = new C0187LinkEntry(i2, str7, MainAPIKt.fixUrl(standardEbooksProvider, strAttr5));
                        } else {
                            string = string;
                            str12 = str12;
                            it4 = it4;
                            str3 = str3;
                            obj3 = null;
                            z = false;
                        }
                        if (z3 && StringsKt.contains$default(strAttr5, "advanced", z, i, obj3)) {
                            i2 = 1;
                        } else {
                            i2 = StringsKt.contains((CharSequence) str13, (CharSequence) "kepub", true) ? i : 50;
                        }
                        if (z3) {
                            str8 = strAttr5;
                            c01851 = c01851;
                            obj4 = null;
                            z2 = false;
                            if (StringsKt.contains$default((CharSequence) str8, (CharSequence) "advanced", false, i, (Object) null)) {
                            }
                            c0187LinkEntry = new C0187LinkEntry(i2, str7, MainAPIKt.fixUrl(standardEbooksProvider, strAttr5));
                        } else {
                            c01851 = c01851;
                            obj4 = null;
                            z2 = false;
                        }
                        str6 = strAttr5;
                        if (StringsKt.contains$default(str6, "advanced", z2, i, obj4)) {
                            if (StringsKt.contains((CharSequence) str13, (CharSequence) "kepub", true)) {
                                str7 = "EPUB (Kobo)";
                            } else if (StringsKt.contains$default((CharSequence) str6, (CharSequence) ".azw3", false, i, (Object) null)) {
                                str7 = "AZW3 (Kindle)";
                            } else {
                                upperCase = StringsKt.substringAfterLast$default(strAttr6, "/", (String) null, i, (Object) null).toUpperCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                                if (upperCase.length() <= 0) {
                                    upperCase = null;
                                }
                                if (upperCase == null) {
                                    str7 = "Download";
                                } else {
                                    str7 = upperCase;
                                }
                            }
                        } else if (StringsKt.contains((CharSequence) str13, (CharSequence) "kepub", true)) {
                            str7 = "EPUB (Kobo)";
                        } else if (StringsKt.contains$default((CharSequence) str6, (CharSequence) ".azw3", false, i, (Object) null)) {
                            str7 = "AZW3 (Kindle)";
                        } else {
                            upperCase = StringsKt.substringAfterLast$default(strAttr6, "/", (String) null, i, (Object) null).toUpperCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                            if (upperCase.length() <= 0) {
                                upperCase = null;
                            }
                            if (upperCase == null) {
                                str7 = "Download";
                            } else {
                                str7 = upperCase;
                            }
                        }
                        c0187LinkEntry = new C0187LinkEntry(i2, str7, MainAPIKt.fixUrl(standardEbooksProvider, strAttr5));
                    }
                }
            } else {
                c0187LinkEntry = null;
            }
            if (c0187LinkEntry != null) {
                arrayList.add(c0187LinkEntry);
            }
            str12 = str12;
            it4 = it4;
            str3 = str3;
            string = string;
            c01851 = c01851;
        }
        String str15 = string;
        C01851 c01852 = c01851;
        List<C0187LinkEntry> listSortedWith = CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((StandardEbooksProvider.C0187LinkEntry) t).getPriority()), Integer.valueOf(((StandardEbooksProvider.C0187LinkEntry) t2).getPriority()));
            }
        });
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith, 10));
        for (C0187LinkEntry c0187LinkEntry2 : listSortedWith) {
            arrayList2.add(new DownloadLink(c0187LinkEntry2.getHref(), c0187LinkEntry2.getName(), null, null, null, null, 0L, 124, null));
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList3 = new ArrayList();
        for (Object obj6 : arrayList2) {
            if (hashSet.add(((DownloadLink) obj6).getUrl())) {
                arrayList3.add(obj6);
            }
        }
        ArrayList arrayList4 = arrayList3;
        if (arrayList4.isEmpty()) {
            return null;
        }
        C01862 c01862 = new C01862(strText4, standardEbooksProvider, strAttr3, string3, null);
        c01852.L$0 = null;
        c01852.L$1 = null;
        c01852.label = i;
        objNewEpubResponse$default = MainAPIKt.newEpubResponse$default(standardEbooksProvider, str15, str5, arrayList4, false, c01862, c01852, 8, null);
        Object obj7 = obj2;
        return objNewEpubResponse$default == obj7 ? obj7 : objNewEpubResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$LinkEntry, reason: case insensitive filesystem */
    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(d1 = {"\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0004*\u0001\u0000\b\u008a\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0005HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J,\u0010\u0010\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001¢\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0017"}, d2 = {"com/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry", "", "priority", "", "name", "", "href", "(ILjava/lang/String;Ljava/lang/String;)V", "getHref", "()Ljava/lang/String;", "getName", "getPriority", "()I", "component1", "component2", "component3", "copy", "(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final /* data */ class C0187LinkEntry {
        private final String href;
        private final String name;
        private final int priority;

        public static /* synthetic */ C0187LinkEntry copy$default(C0187LinkEntry c0187LinkEntry, int i, String str, String str2, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = c0187LinkEntry.priority;
            }
            if ((i2 & 2) != 0) {
                str = c0187LinkEntry.name;
            }
            if ((i2 & 4) != 0) {
                str2 = c0187LinkEntry.href;
            }
            return c0187LinkEntry.copy(i, str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getPriority() {
            return this.priority;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getHref() {
            return this.href;
        }

        public final C0187LinkEntry copy(int priority, String name, String href) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(href, "href");
            return new C0187LinkEntry(priority, name, href);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof C0187LinkEntry)) {
                return false;
            }
            C0187LinkEntry c0187LinkEntry = (C0187LinkEntry) other;
            return this.priority == c0187LinkEntry.priority && Intrinsics.areEqual(this.name, c0187LinkEntry.name) && Intrinsics.areEqual(this.href, c0187LinkEntry.href);
        }

        public int hashCode() {
            return (((Integer.hashCode(this.priority) * 31) + this.name.hashCode()) * 31) + this.href.hashCode();
        }

        public String toString() {
            return "LinkEntry(priority=" + this.priority + ", name=" + this.name + ", href=" + this.href + ")";
        }

        public C0187LinkEntry(int i, String name, String href) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(href, "href");
            this.priority = i;
            this.name = name;
            this.href = href;
        }

        public final String getHref() {
            return this.href;
        }

        public final String getName() {
            return this.name;
        }

        public final int getPriority() {
            return this.priority;
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: StandardEbooksProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/EpubResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$2", f = "StandardEbooksProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C01862 extends SuspendLambda implements Function2<EpubResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $authorName;
        final /* synthetic */ String $coverUrl;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ StandardEbooksProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C01862(String str, StandardEbooksProvider standardEbooksProvider, String str2, String str3, Continuation<? super C01862> continuation) {
            super(2, continuation);
            this.$authorName = str;
            this.this$0 = standardEbooksProvider;
            this.$coverUrl = str2;
            this.$synopsis = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C01862 c01862 = new C01862(this.$authorName, this.this$0, this.$coverUrl, this.$synopsis, continuation);
            c01862.L$0 = obj;
            return c01862;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(EpubResponse epubResponse, Continuation<? super Unit> continuation) {
            return ((C01862) create(epubResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            EpubResponse epubResponse = (EpubResponse) this.L$0;
            epubResponse.setAuthor(this.$authorName);
            epubResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, this.$coverUrl));
            String str = this.$synopsis;
            if (str == null) {
                str = "";
            }
            epubResponse.setSynopsis("[Download-Only Ebook Provider]\n\n" + str);
            epubResponse.setTags(CollectionsKt.listOf("Download-Only"));
            return Unit.INSTANCE;
        }
    }
}
