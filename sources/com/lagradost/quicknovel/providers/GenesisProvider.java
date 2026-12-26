package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.io.doubleparser.FastDoubleMath;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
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
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import okhttp3.internal.ws.WebSocketProtocol;

/* JADX INFO: compiled from: GenesisProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u0018\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010\u0019J\u0018\u0010\u001a\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0018\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010\u0019J4\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\f2\b\u0010\u001e\u001a\u0004\u0018\u00010\u00042\b\u0010\u001f\u001a\u0004\u0018\u00010\u00042\b\u0010 \u001a\u0004\u0018\u00010\u0004H\u0096@¢\u0006\u0002\u0010!J\u001c\u0010\"\u001a\b\u0012\u0004\u0012\u00020$0#2\u0006\u0010%\u001a\u00020\u0004H\u0096@¢\u0006\u0002\u0010\u0019R\u0014\u0010\u0003\u001a\u00020\u0004X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0006R\u0016\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0014\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0006¨\u0006&"}, d2 = {"Lcom/lagradost/quicknovel/providers/GenesisProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "api", "", "getApi", "()Ljava/lang/String;", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "getMainUrl", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "kotlin.jvm.PlatformType", "name", "getName", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class GenesisProvider extends MainAPI {
    private final String name = "Genesis";
    private final String mainUrl = "https://genesistudio.com";
    private final String api = "https://api.genesistudio.com";
    private final boolean hasMainPage = true;
    private final int iconId = R.drawable.icon_genesis;
    private final ObjectMapper mapper = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.GenesisProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: GenesisProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.GenesisProvider", f = "GenesisProvider.kt", i = {0, 0, 1, 1, 1, 1, 1}, l = {81, 90, 106}, m = "load", n = {"this", "url", "this", "url", "json", "title", "coverUrl"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return GenesisProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.GenesisProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: GenesisProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.GenesisProvider", f = "GenesisProvider.kt", i = {0, 0, 1, 1, 1, 1, 2}, l = {117, WebSocketProtocol.PAYLOAD_SHORT, 138}, m = "loadHtml", n = {"this", "id", "this", "id", "apiKey", "externalApi", "this"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$0"})
    static final class C00731 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C00731(Continuation<? super C00731> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return GenesisProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.GenesisProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: GenesisProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.GenesisProvider", f = "GenesisProvider.kt", i = {0, 0}, l = {28}, m = "loadMainPage", n = {"this", "url"}, s = {"L$0", "L$1"})
    static final class C00741 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00741(Continuation<? super C00741> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return GenesisProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.GenesisProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: GenesisProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.GenesisProvider", f = "GenesisProvider.kt", i = {0, 0}, l = {FastDoubleMath.DOUBLE_SIGNIFICAND_WIDTH}, m = "search", n = {"this", "query"}, s = {"L$0", "L$1"})
    static final class C00751 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00751(Continuation<? super C00751> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return GenesisProvider.this.search(null, this);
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

    public final String getApi() {
        return this.api;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.MainAPI
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C00741 c00741;
        String str4;
        GenesisProvider genesisProvider;
        JsonNode jsonNode;
        if (continuation instanceof C00741) {
            c00741 = (C00741) continuation;
            if ((c00741.label & Integer.MIN_VALUE) != 0) {
                c00741.label -= Integer.MIN_VALUE;
            } else {
                c00741 = new C00741(continuation);
            }
        } else {
            c00741 = new C00741(continuation);
        }
        Object obj = c00741.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = c00741.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (i > 1) {
                return new HeadMainPageResponse(getMainUrl(), CollectionsKt.emptyList());
            }
            String str5 = getMainUrl() + "/api/directus/novels?status=published&fields=[\"id\",\"novel_title\",\"cover\",\"abbreviation\",\"author\"]&limit=-1";
            Requests app = MainActivity.INSTANCE.getApp();
            c00741.L$0 = this;
            c00741.L$1 = str5;
            c00741.label = 1;
            Object obj2 = Requests.get$default(app, str5, null, null, null, null, false, 0, null, 0L, null, false, null, c00741, 4094, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
            str4 = str5;
            obj = obj2;
            genesisProvider = this;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str4 = (String) c00741.L$1;
            genesisProvider = (GenesisProvider) c00741.L$0;
            ResultKt.throwOnFailure(obj);
        }
        JsonNode tree = genesisProvider.mapper.readTree(((NiceResponse) obj).getText());
        if (!tree.isArray() && (jsonNode = tree.get("data")) != null) {
            tree = jsonNode;
        }
        Intrinsics.checkNotNull(tree);
        ArrayList arrayList = new ArrayList();
        for (JsonNode jsonNode2 : tree) {
            JsonNode jsonNode3 = jsonNode2.get("novel_title");
            Object searchResponse = null;
            String strAsText = jsonNode3 != null ? jsonNode3.asText() : null;
            if (strAsText != null) {
                Intrinsics.checkNotNull(strAsText);
                JsonNode jsonNode4 = jsonNode2.get("abbreviation");
                String strAsText2 = jsonNode4 != null ? jsonNode4.asText() : null;
                if (strAsText2 != null) {
                    Intrinsics.checkNotNull(strAsText2);
                    JsonNode jsonNode5 = jsonNode2.get("cover");
                    String strAsText3 = jsonNode5 != null ? jsonNode5.asText() : null;
                    searchResponse = new SearchResponse(strAsText, MainAPIKt.fixUrl(genesisProvider, "/novels/" + strAsText2), strAsText3 != null ? genesisProvider.api + "/storage/v1/object/public/directus/" + strAsText3 + ".png" : null, null, null, genesisProvider.getName(), null, 88, null);
                }
            }
            if (searchResponse != null) {
                arrayList.add(searchResponse);
            }
        }
        return new HeadMainPageResponse(str4, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:40:0x010a  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C00751 c00751;
        String str2;
        Object obj;
        GenesisProvider genesisProvider;
        SearchResponse searchResponse;
        JsonNode jsonNode;
        if (continuation instanceof C00751) {
            c00751 = (C00751) continuation;
            if ((c00751.label & Integer.MIN_VALUE) != 0) {
                c00751.label -= Integer.MIN_VALUE;
            } else {
                c00751 = new C00751(continuation);
            }
        } else {
            c00751 = new C00751(continuation);
        }
        Object obj2 = c00751.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00751.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj2);
            String str3 = getMainUrl() + "/api/directus/novels?status=published&fields=[\"id\",\"novel_title\",\"cover\",\"abbreviation\",\"author\"]&limit=-1";
            Requests app = MainActivity.INSTANCE.getApp();
            c00751.L$0 = this;
            str2 = str;
            c00751.L$1 = str2;
            c00751.label = 1;
            obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c00751, 4094, null);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            genesisProvider = this;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            String str4 = (String) c00751.L$1;
            GenesisProvider genesisProvider2 = (GenesisProvider) c00751.L$0;
            ResultKt.throwOnFailure(obj2);
            obj = obj2;
            str2 = str4;
            genesisProvider = genesisProvider2;
        }
        String text = ((NiceResponse) obj).getText();
        if (StringsKt.startsWith$default(StringsKt.trim((CharSequence) text).toString(), "<!DOCTYPE", false, 2, (Object) null)) {
            return CollectionsKt.emptyList();
        }
        JsonNode tree = genesisProvider.mapper.readTree(text);
        if (!tree.isArray() && (jsonNode = tree.get("data")) != null) {
            tree = jsonNode;
        }
        Intrinsics.checkNotNull(tree);
        ArrayList arrayList = new ArrayList();
        for (JsonNode jsonNode2 : tree) {
            JsonNode jsonNode3 = jsonNode2.get("novel_title");
            String strAsText = jsonNode3 != null ? jsonNode3.asText() : null;
            if (strAsText == null) {
                searchResponse = null;
            } else {
                Intrinsics.checkNotNull(strAsText);
                if (StringsKt.contains((CharSequence) strAsText, (CharSequence) str2, true)) {
                    JsonNode jsonNode4 = jsonNode2.get("abbreviation");
                    String strAsText2 = jsonNode4 != null ? jsonNode4.asText() : null;
                    if (strAsText2 == null) {
                        searchResponse = null;
                    } else {
                        Intrinsics.checkNotNull(strAsText2);
                        JsonNode jsonNode5 = jsonNode2.get("cover");
                        String strAsText3 = jsonNode5 != null ? jsonNode5.asText() : null;
                        searchResponse = new SearchResponse(strAsText, MainAPIKt.fixUrl(genesisProvider, "/novels/" + strAsText2), strAsText3 != null ? genesisProvider.api + "/storage/v1/object/public/directus/" + strAsText3 + ".png" : null, null, null, genesisProvider.getName(), null, 88, null);
                    }
                } else {
                    searchResponse = null;
                }
            }
            if (searchResponse != null) {
                arrayList.add(searchResponse);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:50:0x020e  */
    /* JADX WARN: Code duplicated, block: B:52:0x021c  */
    /* JADX WARN: Code duplicated, block: B:53:0x0222  */
    /* JADX WARN: Code duplicated, block: B:55:0x0225  */
    /* JADX WARN: Code duplicated, block: B:57:0x0229  */
    /* JADX WARN: Code duplicated, block: B:59:0x0234  */
    /* JADX WARN: Code duplicated, block: B:60:0x0239  */
    /* JADX WARN: Code duplicated, block: B:63:0x023d  */
    /* JADX WARN: Code duplicated, block: B:65:0x0248  */
    /* JADX WARN: Code duplicated, block: B:66:0x024d  */
    /* JADX WARN: Code duplicated, block: B:69:0x0252  */
    /* JADX WARN: Code duplicated, block: B:71:0x0276  */
    /* JADX WARN: Code duplicated, block: B:75:0x02a4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:79:0x0279 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        String str2;
        Object obj;
        GenesisProvider genesisProvider;
        String str3;
        Object obj2;
        String str4;
        Ref.ObjectRef objectRef;
        JsonNode jsonNode;
        String str5;
        GenesisProvider genesisProvider2;
        ArrayList arrayList;
        JsonNode jsonNode2;
        String strAsText;
        String str6;
        JsonNode jsonNode3;
        String strAsText2;
        JsonNode jsonNode4;
        boolean zAsBoolean;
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
        boolean z = true;
        if (i != 0) {
            if (i == 1) {
                String str7 = (String) anonymousClass1.L$1;
                GenesisProvider genesisProvider3 = (GenesisProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                genesisProvider = genesisProvider3;
                obj = objNewStreamResponse$default;
                str2 = str7;
            } else if (i == 2) {
                objectRef = (Ref.ObjectRef) anonymousClass1.L$4;
                str5 = (String) anonymousClass1.L$3;
                JsonNode jsonNode5 = (JsonNode) anonymousClass1.L$2;
                String str8 = (String) anonymousClass1.L$1;
                genesisProvider2 = (GenesisProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objNewStreamResponse$default);
                z = true;
                str3 = "id";
                obj2 = coroutine_suspended;
                jsonNode = jsonNode5;
                str4 = str8;
                JsonNode jsonNode6 = genesisProvider2.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText()).get("data").get("chapters");
                Intrinsics.checkNotNullExpressionValue(jsonNode6, "get(...)");
                arrayList = new ArrayList();
                for (JsonNode jsonNode7 : jsonNode6) {
                    jsonNode2 = jsonNode7.get("chapter_title");
                    if (jsonNode2 != null) {
                        strAsText = jsonNode2.asText();
                    } else {
                        strAsText = null;
                    }
                    if (strAsText == null) {
                        str6 = str3;
                    } else {
                        Intrinsics.checkNotNull(strAsText);
                        str6 = str3;
                        jsonNode3 = jsonNode7.get(str6);
                        if (jsonNode3 != null) {
                            strAsText2 = jsonNode3.asText();
                        } else {
                            strAsText2 = null;
                        }
                        if (strAsText2 == null) {
                            Intrinsics.checkNotNull(strAsText2);
                            jsonNode4 = jsonNode7.get("isUnlocked");
                            if (jsonNode4 != null) {
                                zAsBoolean = jsonNode4.asBoolean();
                            } else {
                                zAsBoolean = z;
                            }
                            if (!zAsBoolean) {
                                GenesisProvider genesisProvider4 = genesisProvider2;
                                chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(genesisProvider4, strAsText, MainAPIKt.fixUrl(genesisProvider4, "/viewer/" + strAsText2), false, null, 12, null);
                            }
                        }
                        if (chapterDataNewChapterData$default != null) {
                            arrayList.add(chapterDataNewChapterData$default);
                        }
                        str3 = str6;
                    }
                    chapterDataNewChapterData$default = null;
                    if (chapterDataNewChapterData$default != null) {
                        arrayList.add(chapterDataNewChapterData$default);
                    }
                    str3 = str6;
                }
                ArrayList arrayList2 = arrayList;
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(jsonNode, objectRef, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.label = 3;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(genesisProvider2, str5, str4, arrayList2, false, anonymousClass2, anonymousClass1, 8, null);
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
        String str9 = getMainUrl() + "/api/directus/novels/by-abbreviation/" + StringsKt.replace$default(StringsKt.replace$default(str, getMainUrl() + "/novels/", "", false, 4, (Object) null), "/novels/", "", false, 4, (Object) null);
        Requests app = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = this;
        str2 = str;
        anonymousClass1.L$1 = str2;
        anonymousClass1.label = 1;
        obj = Requests.get$default(app, str9, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        if (obj == coroutine_suspended) {
            coroutine_suspended = coroutine_suspended;
            return coroutine_suspended;
        }
        coroutine_suspended = coroutine_suspended;
        genesisProvider = this;
        JsonNode tree = genesisProvider.mapper.readTree(((NiceResponse) obj).getText());
        JsonNode jsonNode8 = tree.get("novel_title");
        String strAsText3 = jsonNode8 != null ? jsonNode8.asText() : null;
        if (strAsText3 == null) {
            return null;
        }
        JsonNode jsonNode9 = tree.get("id");
        String strAsText4 = jsonNode9 != null ? jsonNode9.asText() : null;
        if (strAsText4 == null) {
            return null;
        }
        JsonNode jsonNode10 = tree.get("cover");
        String strAsText5 = jsonNode10 != null ? jsonNode10.asText() : null;
        Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
        objectRef2.element = strAsText5 != null ? genesisProvider.api + "/storage/v1/object/public/directus/" + strAsText5 + ".png" : 0;
        String str10 = genesisProvider.getMainUrl() + "/api/novels-chapter/" + strAsText4;
        Requests app2 = MainActivity.INSTANCE.getApp();
        anonymousClass1.L$0 = genesisProvider;
        anonymousClass1.L$1 = str2;
        anonymousClass1.L$2 = tree;
        anonymousClass1.L$3 = strAsText3;
        anonymousClass1.L$4 = objectRef2;
        anonymousClass1.label = 2;
        str3 = "id";
        String str11 = strAsText3;
        GenesisProvider genesisProvider5 = genesisProvider;
        Object obj3 = Requests.get$default(app2, str10, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
        obj2 = coroutine_suspended;
        if (obj3 == obj2) {
            return obj2;
        }
        str4 = str2;
        objNewStreamResponse$default = obj3;
        objectRef = objectRef2;
        jsonNode = tree;
        str5 = str11;
        genesisProvider2 = genesisProvider5;
        JsonNode jsonNode11 = genesisProvider2.mapper.readTree(((NiceResponse) objNewStreamResponse$default).getText()).get("data").get("chapters");
        Intrinsics.checkNotNullExpressionValue(jsonNode11, "get(...)");
        arrayList = new ArrayList();
        while (r1.hasNext()) {
            jsonNode2 = jsonNode7.get("chapter_title");
            if (jsonNode2 != null) {
                strAsText = jsonNode2.asText();
            } else {
                strAsText = null;
            }
            if (strAsText == null) {
                str6 = str3;
            } else {
                Intrinsics.checkNotNull(strAsText);
                str6 = str3;
                jsonNode3 = jsonNode7.get(str6);
                if (jsonNode3 != null) {
                    strAsText2 = jsonNode3.asText();
                } else {
                    strAsText2 = null;
                }
                if (strAsText2 == null) {
                    Intrinsics.checkNotNull(strAsText2);
                    jsonNode4 = jsonNode7.get("isUnlocked");
                    if (jsonNode4 != null) {
                        zAsBoolean = jsonNode4.asBoolean();
                    } else {
                        zAsBoolean = z;
                    }
                    if (!zAsBoolean) {
                        GenesisProvider genesisProvider6 = genesisProvider2;
                        chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(genesisProvider6, strAsText, MainAPIKt.fixUrl(genesisProvider6, "/viewer/" + strAsText2), false, null, 12, null);
                    }
                }
                if (chapterDataNewChapterData$default != null) {
                    arrayList.add(chapterDataNewChapterData$default);
                }
                str3 = str6;
            }
            chapterDataNewChapterData$default = null;
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
            str3 = str6;
        }
        ArrayList arrayList3 = arrayList;
        AnonymousClass2 anonymousClass3 = new AnonymousClass2(jsonNode, objectRef, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.L$2 = null;
        anonymousClass1.L$3 = null;
        anonymousClass1.L$4 = null;
        anonymousClass1.label = 3;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(genesisProvider2, str5, str4, arrayList3, false, anonymousClass3, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj2) {
            return obj2;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.GenesisProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: GenesisProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.GenesisProvider$load$2", f = "GenesisProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ Ref.ObjectRef<String> $coverUrl;
        final /* synthetic */ JsonNode $json;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(JsonNode jsonNode, Ref.ObjectRef<String> objectRef, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$json = jsonNode;
            this.$coverUrl = objectRef;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$json, this.$coverUrl, continuation);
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
            JsonNode jsonNode = this.$json.get("synopsis");
            streamResponse.setSynopsis(jsonNode != null ? jsonNode.asText() : null);
            JsonNode jsonNode2 = this.$json.get("author");
            streamResponse.setAuthor(jsonNode2 != null ? jsonNode2.asText() : null);
            streamResponse.setPosterUrl(this.$coverUrl.element);
            StreamResponse streamResponse2 = streamResponse;
            JsonNode jsonNode3 = this.$json.get("serialization");
            MainAPIKt.setStatus(streamResponse2, jsonNode3 != null ? jsonNode3.asText() : null);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:25:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:27:0x0149 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:28:0x014a  */
    /* JADX WARN: Code duplicated, block: B:31:0x0165  */
    /* JADX WARN: Code duplicated, block: B:33:0x0172  */
    /* JADX WARN: Code duplicated, block: B:36:0x0181  */
    /* JADX WARN: Code duplicated, block: B:39:0x0190  */
    /* JADX WARN: Code duplicated, block: B:42:0x019d  */
    /* JADX WARN: Code duplicated, block: B:44:0x01a0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:46:0x01a3  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x014a -> B:29:0x0151). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.lagradost.quicknovel.MainAPI
    public java.lang.Object loadHtml(java.lang.String r41, kotlin.coroutines.Continuation<? super java.lang.String> r42) {
        /*
            Method dump skipped, instruction units count: 602
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.GenesisProvider.loadHtml(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
