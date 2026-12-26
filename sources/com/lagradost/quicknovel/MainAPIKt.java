package com.lagradost.quicknovel;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.core.JsonPointer;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.module.kotlin.ExtensionsKt;
import com.lagradost.nicehttp.Requests;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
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
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000¢\u0001\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a(\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u00032\u0016\b\u0002\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0013\u001a\u0012\u0010\u0014\u001a\u00020\u00152\n\u0010\u0016\u001a\u00060\u0017j\u0002`\u0018\u001a\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0019\u001a\u00020\u001a\u001a'\u0010\u001b\u001a\u0004\u0018\u0001H\u001c\"\u0004\b\u0000\u0010\u001c2\f\u0010\u001d\u001a\b\u0012\u0004\u0012\u0002H\u001c0\u001eH\u0086\bø\u0001\u0000¢\u0006\u0002\u0010\u001f\u001a5\u0010 \u001a\u00020\u00032\u0006\u0010!\u001a\u00020\u00032\n\b\u0002\u0010\"\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010#\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u0010$\u001a\u00020%¢\u0006\u0002\u0010&\u001a\u0012\u0010'\u001a\u00020\u0003*\u00020(2\u0006\u0010\u0011\u001a\u00020\u0003\u001a\u0016\u0010)\u001a\u0004\u0018\u00010\u0003*\u00020(2\b\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u001a?\u0010*\u001a\u00020+*\u00020(2\u0006\u0010,\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00032\b\b\u0002\u0010-\u001a\u00020%2\u0019\b\u0002\u0010.\u001a\u0013\u0012\u0004\u0012\u00020+\u0012\u0004\u0012\u00020\u00150/¢\u0006\u0002\b0\u001ag\u00101\u001a\u000202*\u00020(2\u0006\u0010,\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00032\u000e\b\u0002\u00103\u001a\b\u0012\u0004\u0012\u000205042\b\b\u0002\u0010-\u001a\u00020%2)\b\u0002\u0010.\u001a#\b\u0001\u0012\u0004\u0012\u000202\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001507\u0012\u0006\u0012\u0004\u0018\u00010806¢\u0006\u0002\b0H\u0086@¢\u0006\u0002\u00109\u001a?\u0010:\u001a\u00020;*\u00020(2\u0006\u0010,\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00032\b\b\u0002\u0010-\u001a\u00020%2\u0019\b\u0002\u0010.\u001a\u0013\u0012\u0004\u0012\u00020;\u0012\u0004\u0012\u00020\u00150/¢\u0006\u0002\b0\u001ae\u0010<\u001a\u00020=*\u00020(2\u0006\u0010,\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00032\f\u0010>\u001a\b\u0012\u0004\u0012\u00020+042\b\b\u0002\u0010-\u001a\u00020%2)\b\u0002\u0010.\u001a#\b\u0001\u0012\u0004\u0012\u00020=\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u001507\u0012\u0006\u0012\u0004\u0018\u00010806¢\u0006\u0002\b0H\u0086@¢\u0006\u0002\u00109\u001a\u0014\u0010?\u001a\u00020%*\u00020@2\b\u0010A\u001a\u0004\u0018\u00010\u0003\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0086T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0086T¢\u0006\u0002\n\u0000\"\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b\"\u0019\u0010\f\u001a\u0004\u0018\u00010\u0003*\u0004\u0018\u00010\u00038F¢\u0006\u0006\u001a\u0004\b\r\u0010\u000e\u0082\u0002\u0007\n\u0005\b\u009920\u0001¨\u0006B"}, d2 = {"API_VERSION", "", "USER_AGENT", "", "app", "Lcom/lagradost/nicehttp/Requests;", "getApp", "()Lcom/lagradost/nicehttp/Requests;", "mapper", "Lcom/fasterxml/jackson/databind/ObjectMapper;", "getMapper", "()Lcom/fasterxml/jackson/databind/ObjectMapper;", "textClean", "getTextClean", "(Ljava/lang/String;)Ljava/lang/String;", "img", "Lcom/lagradost/quicknovel/UiImage;", "url", "headers", "", "logError", "", "e", "Ljava/lang/Exception;", "Lkotlin/Exception;", "t", "", "safe", "T", NotificationCompat.CATEGORY_CALL, "Lkotlin/Function0;", "(Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;", "stripHtml", "txt", "chapterName", "chapterIndex", "stripAuthorNotes", "", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)Ljava/lang/String;", "fixUrl", "Lcom/lagradost/quicknovel/MainAPI;", "fixUrlNull", "newChapterData", "Lcom/lagradost/quicknovel/ChapterData;", "name", "fix", "initializer", "Lkotlin/Function1;", "Lkotlin/ExtensionFunctionType;", "newEpubResponse", "Lcom/lagradost/quicknovel/EpubResponse;", "links", "", "Lcom/lagradost/quicknovel/DownloadLink;", "Lkotlin/Function2;", "Lkotlin/coroutines/Continuation;", "", "(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "newSearchResponse", "Lcom/lagradost/quicknovel/SearchResponse;", "newStreamResponse", "Lcom/lagradost/quicknovel/StreamResponse;", "data", "setStatus", "Lcom/lagradost/quicknovel/LoadResponse;", NotificationCompat.CATEGORY_STATUS, "common_release"}, k = 2, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class MainAPIKt {
    public static final int API_VERSION = 5;
    public static final String USER_AGENT = "Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.93 Safari/537.36";
    private static final Requests app = MainActivity.INSTANCE.getApp();
    private static final ObjectMapper mapper;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.MainAPIKt$newEpubResponse$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainAPI.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.MainAPIKt", f = "MainAPI.kt", i = {0}, l = {351}, m = "newEpubResponse", n = {"builder"}, s = {"L$0"})
    static final class C00331 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00331(Continuation<? super C00331> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainAPIKt.newEpubResponse(null, null, null, null, false, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.MainAPIKt$newStreamResponse$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainAPI.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.MainAPIKt", f = "MainAPI.kt", i = {0}, l = {287}, m = "newStreamResponse", n = {"builder"}, s = {"L$0"})
    static final class C00351 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00351(Continuation<? super C00351> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainAPIKt.newStreamResponse(null, null, null, null, false, null, this);
        }
    }

    static {
        ObjectMapper objectMapperConfigure = ExtensionsKt.jacksonObjectMapper().configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        Intrinsics.checkNotNullExpressionValue(objectMapperConfigure, "configure(...)");
        mapper = objectMapperConfigure;
    }

    public static final Requests getApp() {
        return app;
    }

    public static final ObjectMapper getMapper() {
        return mapper;
    }

    public static final void logError(Exception e) {
        Intrinsics.checkNotNullParameter(e, "e");
        e.printStackTrace();
    }

    public static final void logError(Throwable t) {
        Intrinsics.checkNotNullParameter(t, "t");
        t.printStackTrace();
    }

    public static final <T> T safe(Function0<? extends T> call) {
        Intrinsics.checkNotNullParameter(call, "call");
        try {
            return call.invoke();
        } catch (Exception unused) {
            return null;
        }
    }

    public static /* synthetic */ UiImage img$default(String str, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = null;
        }
        return img(str, map);
    }

    public static final UiImage img(String str, Map<String, String> map) {
        return new UiImage.Image(str, map);
    }

    public static final String fixUrlNull(MainAPI mainAPI, String str) {
        Intrinsics.checkNotNullParameter(mainAPI, "<this>");
        String str2 = str;
        if (str2 == null || str2.length() == 0) {
            return null;
        }
        return fixUrl(mainAPI, str);
    }

    public static final String fixUrl(MainAPI mainAPI, String url) {
        Intrinsics.checkNotNullParameter(mainAPI, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        if (StringsKt.startsWith$default(url, "http", false, 2, (Object) null)) {
            return url;
        }
        if (StringsKt.startsWith$default(url, "//", false, 2, (Object) null)) {
            return "https:" + url;
        }
        if (StringsKt.startsWith$default((CharSequence) url, JsonPointer.SEPARATOR, false, 2, (Object) null)) {
            return mainAPI.getMainUrl() + url;
        }
        return mainAPI.getMainUrl() + "/" + url;
    }

    public static final String getTextClean(String str) {
        if (str != null) {
            String strReplace = new Regex("\\.([A-z]|\\+)").replace(str, "$1");
            if (strReplace != null) {
                return new Regex("\\+([A-z])").replace(strReplace, "$1");
            }
        }
        return null;
    }

    public static /* synthetic */ String stripHtml$default(String str, String str2, Integer num, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            num = null;
        }
        if ((i & 8) != 0) {
            z = false;
        }
        return stripHtml(str, str2, num, z);
    }

    public static final String stripHtml(String txt, String str, Integer num, boolean z) {
        Intrinsics.checkNotNullParameter(txt, "txt");
        Document document = Jsoup.parse(txt);
        if (z) {
            try {
                document.select("div.qnauthornotecontainer").remove();
            } catch (Exception e) {
                logError(e);
            }
        }
        String strHtml = document.html();
        Intrinsics.checkNotNullExpressionValue(strHtml, "html(...)");
        return strHtml;
    }

    public static /* synthetic */ SearchResponse newSearchResponse$default(MainAPI mainAPI, String str, String str2, boolean z, Function1 function1, int i, Object obj) {
        if ((i & 4) != 0) {
            z = true;
        }
        if ((i & 8) != 0) {
            function1 = new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.MainAPIKt.newSearchResponse.1
                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(SearchResponse searchResponse) {
                    Intrinsics.checkNotNullParameter(searchResponse, "$this$null");
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(SearchResponse searchResponse) {
                    invoke2(searchResponse);
                    return Unit.INSTANCE;
                }
            };
        }
        return newSearchResponse(mainAPI, str, str2, z, function1);
    }

    public static final SearchResponse newSearchResponse(MainAPI mainAPI, String name, String url, boolean z, Function1<? super SearchResponse, Unit> initializer) {
        Intrinsics.checkNotNullParameter(mainAPI, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(initializer, "initializer");
        if (z) {
            url = fixUrl(mainAPI, url);
        }
        SearchResponse searchResponse = new SearchResponse(name, url, null, null, null, mainAPI.getName(), null, 92, null);
        initializer.invoke(searchResponse);
        return searchResponse;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0037, code lost:
    
        if (r3.equals("on_going") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0041, code lost:
    
        if (r3.equals("on-going") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x004b, code lost:
    
        if (r3.equals("pause") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0055, code lost:
    
        if (r3.equals("stub") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x005e, code lost:
    
        if (r3.equals("drop") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0061, code lost:
    
        r3 = com.lagradost.quicknovel.ReleaseStatus.Dropped;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x006a, code lost:
    
        if (r3.equals("done") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0073, code lost:
    
        if (r3.equals("complete") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x007c, code lost:
    
        if (r3.equals("paused") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x0085, code lost:
    
        if (r3.equals("hiatus") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0088, code lost:
    
        r3 = com.lagradost.quicknovel.ReleaseStatus.Paused;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x0091, code lost:
    
        if (r3.equals("ongoing") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x0094, code lost:
    
        r3 = com.lagradost.quicknovel.ReleaseStatus.Ongoing;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x009d, code lost:
    
        if (r3.equals("completed") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x00a0, code lost:
    
        r3 = com.lagradost.quicknovel.ReleaseStatus.Completed;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x00a9, code lost:
    
        if (r3.equals("stubbed") == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x00ac, code lost:
    
        r3 = com.lagradost.quicknovel.ReleaseStatus.Stubbed;
     */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x00ae, code lost:
    
        r2.setStatus(r3);
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x00b2, code lost:
    
        return true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:9:0x002d, code lost:
    
        if (r3.equals("dropped") == false) goto L54;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public static final boolean setStatus(com.lagradost.quicknovel.LoadResponse r2, java.lang.String r3) {
        /*
            Method dump skipped, instruction units count: 234
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.MainAPIKt.setStatus(com.lagradost.quicknovel.LoadResponse, java.lang.String):boolean");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object newStreamResponse(MainAPI mainAPI, String str, String str2, List<ChapterData> list, boolean z, Function2<? super StreamResponse, ? super Continuation<? super Unit>, ? extends Object> function2, Continuation<? super StreamResponse> continuation) throws Throwable {
        C00351 c00351;
        if (continuation instanceof C00351) {
            c00351 = (C00351) continuation;
            if ((c00351.label & Integer.MIN_VALUE) != 0) {
                c00351.label -= Integer.MIN_VALUE;
            } else {
                c00351 = new C00351(continuation);
            }
        } else {
            c00351 = new C00351(continuation);
        }
        Object obj = c00351.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00351.label;
        if (i != 0) {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            StreamResponse streamResponse = (StreamResponse) c00351.L$0;
            ResultKt.throwOnFailure(obj);
            return streamResponse;
        }
        ResultKt.throwOnFailure(obj);
        String strFixUrl = str2;
        if (z) {
            strFixUrl = fixUrl(mainAPI, strFixUrl);
        }
        StreamResponse streamResponse2 = new StreamResponse(strFixUrl, str, list, mainAPI.getName(), null, null, null, null, null, null, null, null, null, null, null, 32752, null);
        c00351.L$0 = streamResponse2;
        c00351.label = 1;
        return function2.invoke(streamResponse2, c00351) == coroutine_suspended ? coroutine_suspended : streamResponse2;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX INFO: renamed from: com.lagradost.quicknovel.MainAPIKt$newStreamResponse$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainAPI.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.MainAPIKt$newStreamResponse$2", f = "MainAPI.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C00362 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        int label;

        C00362(Continuation<? super C00362> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C00362(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(StreamResponse streamResponse, Continuation<? super Unit> continuation) {
            return ((C00362) create(streamResponse, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return Unit.INSTANCE;
        }
    }

    public static /* synthetic */ Object newStreamResponse$default(MainAPI mainAPI, String str, String str2, List list, boolean z, Function2 function2, Continuation continuation, int i, Object obj) {
        if ((i & 8) != 0) {
            z = true;
        }
        boolean z2 = z;
        if ((i & 16) != 0) {
            function2 = new C00362(null);
        }
        return newStreamResponse(mainAPI, str, str2, list, z2, function2, continuation);
    }

    public static /* synthetic */ ChapterData newChapterData$default(MainAPI mainAPI, String str, String str2, boolean z, Function1 function1, int i, Object obj) {
        if ((i & 4) != 0) {
            z = true;
        }
        if ((i & 8) != 0) {
            function1 = new Function1<ChapterData, Unit>() { // from class: com.lagradost.quicknovel.MainAPIKt.newChapterData.1
                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(ChapterData chapterData) {
                    Intrinsics.checkNotNullParameter(chapterData, "$this$null");
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(ChapterData chapterData) {
                    invoke2(chapterData);
                    return Unit.INSTANCE;
                }
            };
        }
        return newChapterData(mainAPI, str, str2, z, function1);
    }

    public static final ChapterData newChapterData(MainAPI mainAPI, String name, String url, boolean z, Function1<? super ChapterData, Unit> initializer) {
        Intrinsics.checkNotNullParameter(mainAPI, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(initializer, "initializer");
        if (z) {
            url = fixUrl(mainAPI, url);
        }
        ChapterData chapterData = new ChapterData(name, url, null, null, 12, null);
        initializer.invoke(chapterData);
        return chapterData;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object newEpubResponse(MainAPI mainAPI, String str, String str2, List<DownloadLink> list, boolean z, Function2<? super EpubResponse, ? super Continuation<? super Unit>, ? extends Object> function2, Continuation<? super EpubResponse> continuation) throws Throwable {
        C00331 c00331;
        if (continuation instanceof C00331) {
            c00331 = (C00331) continuation;
            if ((c00331.label & Integer.MIN_VALUE) != 0) {
                c00331.label -= Integer.MIN_VALUE;
            } else {
                c00331 = new C00331(continuation);
            }
        } else {
            c00331 = new C00331(continuation);
        }
        Object obj = c00331.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c00331.label;
        if (i != 0) {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            EpubResponse epubResponse = (EpubResponse) c00331.L$0;
            ResultKt.throwOnFailure(obj);
            return epubResponse;
        }
        ResultKt.throwOnFailure(obj);
        String strFixUrl = str2;
        if (z) {
            strFixUrl = fixUrl(mainAPI, strFixUrl);
        }
        EpubResponse epubResponse2 = new EpubResponse(strFixUrl, str, list, mainAPI.getName(), null, null, null, null, null, null, null, null, null, null, 16368, null);
        c00331.L$0 = epubResponse2;
        c00331.label = 1;
        return function2.invoke(epubResponse2, c00331) == coroutine_suspended ? coroutine_suspended : epubResponse2;
    }

    public static /* synthetic */ Object newEpubResponse$default(MainAPI mainAPI, String str, String str2, List list, boolean z, Function2 function2, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            list = CollectionsKt.emptyList();
        }
        List list2 = list;
        if ((i & 8) != 0) {
            z = true;
        }
        boolean z2 = z;
        if ((i & 16) != 0) {
            function2 = new AnonymousClass2(null);
        }
        return newEpubResponse(mainAPI, str, str2, list2, z2, function2, continuation);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX INFO: renamed from: com.lagradost.quicknovel.MainAPIKt$newEpubResponse$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainAPI.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/EpubResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.MainAPIKt$newEpubResponse$2", f = "MainAPI.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements Function2<EpubResponse, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(continuation);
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
            return Unit.INSTANCE;
        }
    }
}
