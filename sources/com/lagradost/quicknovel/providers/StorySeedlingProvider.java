package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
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
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONObject;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: StorySeedlingProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J\u0018\u0010\u0015\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0013\u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014J4\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\b2\b\u0010\u0019\u001a\u0004\u0018\u00010\f2\b\u0010\u001a\u001a\u0004\u0018\u00010\f2\b\u0010\u001b\u001a\u0004\u0018\u00010\fH\u0096@¢\u0006\u0002\u0010\u001cJ\u001c\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u001f0\u001e2\u0006\u0010 \u001a\u00020\fH\u0096@¢\u0006\u0002\u0010\u0014R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\fX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000e¨\u0006!"}, d2 = {"Lcom/lagradost/quicknovel/providers/StorySeedlingProvider;", "Lcom/lagradost/quicknovel/MainAPI;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconId", "", "getIconId", "()Ljava/lang/Integer;", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "load", "Lcom/lagradost/quicknovel/LoadResponse;", "url", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadHtml", "loadMainPage", "Lcom/lagradost/quicknovel/HeadMainPageResponse;", "page", "mainCategory", "orderBy", "tag", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "search", "", "Lcom/lagradost/quicknovel/SearchResponse;", "query", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class StorySeedlingProvider extends MainAPI {
    private final String name = "StorySeedling";
    private final String mainUrl = "https://storyseedling.com";
    private final int iconId = R.drawable.icon_storyseedling;
    private final boolean hasMainPage = true;

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StorySeedlingProvider$load$1, reason: invalid class name */
    /* JADX INFO: compiled from: StorySeedlingProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StorySeedlingProvider", f = "StorySeedlingProvider.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {73, 94, 119}, m = "load", n = {"this", "fullUrl", "this", "fullUrl", "title", "cover", "author", NotificationCompat.CATEGORY_STATUS, "synopsis", "genres", "chapters"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return StorySeedlingProvider.this.load(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StorySeedlingProvider$loadHtml$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: StorySeedlingProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StorySeedlingProvider", f = "StorySeedlingProvider.kt", i = {0}, l = {130, 137}, m = "loadHtml", n = {"fullUrl"}, s = {"L$0"})
    static final class C01921 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01921(Continuation<? super C01921> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return StorySeedlingProvider.this.loadHtml(null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StorySeedlingProvider$loadMainPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: StorySeedlingProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StorySeedlingProvider", f = "StorySeedlingProvider.kt", i = {0, 0, 1}, l = {32, 38}, m = "loadMainPage", n = {"this", "page", "this"}, s = {"L$0", "I$0", "L$0"})
    static final class C01931 extends ContinuationImpl {
        int I$0;
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C01931(Continuation<? super C01931> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return StorySeedlingProvider.this.loadMainPage(0, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StorySeedlingProvider$search$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: StorySeedlingProvider.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StorySeedlingProvider", f = "StorySeedlingProvider.kt", i = {0, 0, 1}, l = {173, 179}, m = "search", n = {"this", "query", "this"}, s = {"L$0", "L$1", "L$0"})
    static final class C01951 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C01951(Continuation<? super C01951> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return StorySeedlingProvider.this.search(null, this);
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
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0161 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:34:0x0162  */
    /* JADX WARN: Code duplicated, block: B:37:0x0177  */
    /* JADX WARN: Code duplicated, block: B:38:0x017e  */
    /* JADX WARN: Code duplicated, block: B:41:0x0189  */
    /* JADX WARN: Code duplicated, block: B:43:0x0191 A[LOOP:0: B:42:0x018f->B:43:0x0191, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadMainPage(int i, String str, String str2, String str3, Continuation<? super HeadMainPageResponse> continuation) throws Throwable {
        C01931 c01931;
        int i2;
        Object obj;
        StorySeedlingProvider storySeedlingProvider;
        int i3;
        JSONArray jSONArray;
        String str4;
        JSONArray jSONArray2;
        StorySeedlingProvider storySeedlingProvider2;
        Object obj2;
        StorySeedlingProvider storySeedlingProvider3;
        String strAttr;
        String strSubstringBefore$default;
        JSONObject jSONObjectOptJSONObject;
        JSONArray jSONArrayOptJSONArray;
        ArrayList arrayList;
        int length;
        int i4;
        if (continuation instanceof C01931) {
            c01931 = (C01931) continuation;
            if ((c01931.label & Integer.MIN_VALUE) != 0) {
                c01931.label -= Integer.MIN_VALUE;
            } else {
                c01931 = new C01931(continuation);
            }
        } else {
            c01931 = new C01931(continuation);
        }
        Object objPost$default = c01931.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i5 = c01931.label;
        String str5 = "/browse";
        if (i5 == 0) {
            ResultKt.throwOnFailure(objPost$default);
            Requests app = MainActivity.INSTANCE.getApp();
            String str6 = getMainUrl() + "/browse";
            c01931.L$0 = this;
            i2 = i;
            c01931.I$0 = i2;
            c01931.label = 1;
            obj = Requests.get$default(app, str6, null, null, null, null, false, 0, null, 0L, null, false, null, c01931, 4094, null);
            if (obj == coroutine_suspended) {
                coroutine_suspended = coroutine_suspended;
                return coroutine_suspended;
            }
            coroutine_suspended = coroutine_suspended;
            storySeedlingProvider = this;
        } else {
            if (i5 == 1) {
                int i6 = c01931.I$0;
                StorySeedlingProvider storySeedlingProvider4 = (StorySeedlingProvider) c01931.L$0;
                ResultKt.throwOnFailure(objPost$default);
                storySeedlingProvider = storySeedlingProvider4;
                obj = objPost$default;
                i2 = i6;
            } else {
                if (i5 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                storySeedlingProvider3 = (StorySeedlingProvider) c01931.L$0;
                ResultKt.throwOnFailure(objPost$default);
                jSONArray2 = null;
                str5 = "/browse";
            }
            jSONObjectOptJSONObject = new JSONObject(((NiceResponse) objPost$default).getText()).optJSONObject("data");
            if (jSONObjectOptJSONObject != null) {
                jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("posts");
            } else {
                jSONArrayOptJSONArray = jSONArray2;
            }
            arrayList = new ArrayList();
            if (jSONArrayOptJSONArray != null) {
                length = jSONArrayOptJSONArray.length();
                for (i4 = 0; i4 < length; i4++) {
                    JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i4);
                    String strOptString = jSONObject.optString("title");
                    final String strOptString2 = jSONObject.optString("thumbnail");
                    String strOptString3 = jSONObject.optString("permalink");
                    Intrinsics.checkNotNull(strOptString3);
                    String strReplace$default = StringsKt.replace$default(strOptString3, storySeedlingProvider3.getMainUrl(), "", false, 4, (Object) null);
                    Intrinsics.checkNotNull(strOptString);
                    arrayList.add(MainAPIKt.newSearchResponse$default(storySeedlingProvider3, strOptString, strReplace$default, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StorySeedlingProvider.loadMainPage.2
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(StorySeedlingProvider.this, strOptString2));
                        }
                    }, 4, null));
                }
            }
            return new HeadMainPageResponse(storySeedlingProvider3.getMainUrl() + str5, arrayList);
        }
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div[ax-load][x-data]");
        if (elementSelectFirst != null && (strAttr = elementSelectFirst.attr("x-data")) != null) {
            i3 = 2;
            jSONArray = null;
            String strSubstringAfter$default = StringsKt.substringAfter$default(strAttr, "browse('", (String) null, 2, (Object) null);
            if (strSubstringAfter$default != null && (strSubstringBefore$default = StringsKt.substringBefore$default(strSubstringAfter$default, "')", (String) null, 2, (Object) null)) != null) {
                str4 = strSubstringBefore$default;
            }
            Requests app2 = MainActivity.INSTANCE.getApp();
            String str7 = storySeedlingProvider.getMainUrl() + "/ajax";
            Pair[] pairArr = new Pair[5];
            pairArr[0] = TuplesKt.to("search", "");
            pairArr[1] = TuplesKt.to("orderBy", "recent");
            pairArr[i3] = TuplesKt.to("curpage", String.valueOf(i2));
            pairArr[3] = TuplesKt.to("post", str4);
            pairArr[4] = TuplesKt.to("action", "fetch_browse");
            Map mapMapOf = MapsKt.mapOf(pairArr);
            c01931.L$0 = storySeedlingProvider;
            c01931.label = i3;
            jSONArray2 = jSONArray;
            storySeedlingProvider2 = storySeedlingProvider;
            obj2 = coroutine_suspended;
            objPost$default = Requests.post$default(app2, str7, null, null, null, null, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c01931, 65502, null);
            if (objPost$default == obj2) {
                return obj2;
            }
            storySeedlingProvider3 = storySeedlingProvider2;
            jSONObjectOptJSONObject = new JSONObject(((NiceResponse) objPost$default).getText()).optJSONObject("data");
            if (jSONObjectOptJSONObject != null) {
                jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("posts");
            } else {
                jSONArrayOptJSONArray = jSONArray2;
            }
            arrayList = new ArrayList();
            if (jSONArrayOptJSONArray != null) {
                length = jSONArrayOptJSONArray.length();
                while (i4 < length) {
                    JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i4);
                    String strOptString4 = jSONObject2.optString("title");
                    final String strOptString5 = jSONObject2.optString("thumbnail");
                    String strOptString6 = jSONObject2.optString("permalink");
                    Intrinsics.checkNotNull(strOptString6);
                    String strReplace$default2 = StringsKt.replace$default(strOptString6, storySeedlingProvider3.getMainUrl(), "", false, 4, (Object) null);
                    Intrinsics.checkNotNull(strOptString4);
                    arrayList.add(MainAPIKt.newSearchResponse$default(storySeedlingProvider3, strOptString4, strReplace$default2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StorySeedlingProvider.loadMainPage.2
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(StorySeedlingProvider.this, strOptString5));
                        }
                    }, 4, null));
                }
            }
            return new HeadMainPageResponse(storySeedlingProvider3.getMainUrl() + str5, arrayList);
        }
        i3 = 2;
        jSONArray = null;
        str4 = "";
        Requests app3 = MainActivity.INSTANCE.getApp();
        String str8 = storySeedlingProvider.getMainUrl() + "/ajax";
        Pair[] pairArr2 = new Pair[5];
        pairArr2[0] = TuplesKt.to("search", "");
        pairArr2[1] = TuplesKt.to("orderBy", "recent");
        pairArr2[i3] = TuplesKt.to("curpage", String.valueOf(i2));
        pairArr2[3] = TuplesKt.to("post", str4);
        pairArr2[4] = TuplesKt.to("action", "fetch_browse");
        Map mapMapOf2 = MapsKt.mapOf(pairArr2);
        c01931.L$0 = storySeedlingProvider;
        c01931.label = i3;
        jSONArray2 = jSONArray;
        storySeedlingProvider2 = storySeedlingProvider;
        obj2 = coroutine_suspended;
        objPost$default = Requests.post$default(app3, str8, null, null, null, null, mapMapOf2, null, null, null, false, 0, null, 0L, null, false, null, c01931, 65502, null);
        if (objPost$default == obj2) {
            return obj2;
        }
        storySeedlingProvider3 = storySeedlingProvider2;
        jSONObjectOptJSONObject = new JSONObject(((NiceResponse) objPost$default).getText()).optJSONObject("data");
        if (jSONObjectOptJSONObject != null) {
            jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("posts");
        } else {
            jSONArrayOptJSONArray = jSONArray2;
        }
        arrayList = new ArrayList();
        if (jSONArrayOptJSONArray != null) {
            length = jSONArrayOptJSONArray.length();
            while (i4 < length) {
                JSONObject jSONObject3 = jSONArrayOptJSONArray.getJSONObject(i4);
                String strOptString7 = jSONObject3.optString("title");
                final String strOptString8 = jSONObject3.optString("thumbnail");
                String strOptString9 = jSONObject3.optString("permalink");
                Intrinsics.checkNotNull(strOptString9);
                String strReplace$default3 = StringsKt.replace$default(strOptString9, storySeedlingProvider3.getMainUrl(), "", false, 4, (Object) null);
                Intrinsics.checkNotNull(strOptString7);
                arrayList.add(MainAPIKt.newSearchResponse$default(storySeedlingProvider3, strOptString7, strReplace$default3, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StorySeedlingProvider.loadMainPage.2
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
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(StorySeedlingProvider.this, strOptString8));
                    }
                }, 4, null));
            }
        }
        return new HeadMainPageResponse(storySeedlingProvider3.getMainUrl() + str5, arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:53:0x017b  */
    /* JADX WARN: Code duplicated, block: B:72:0x02bf  */
    /* JADX WARN: Code duplicated, block: B:74:0x02c7  */
    /* JADX WARN: Code duplicated, block: B:76:0x02e3  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:84:0x0377 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:85:0x0378  */
    /* JADX WARN: Code duplicated, block: B:91:0x02fe A[SYNTHETIC] */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object load(String str, Continuation<? super LoadResponse> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object obj;
        StorySeedlingProvider storySeedlingProvider;
        String str2;
        String strText;
        String string;
        int i;
        List list;
        List list2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        StorySeedlingProvider storySeedlingProvider2;
        String str8;
        List list3;
        Object objPost$default;
        List list4;
        String str9;
        String str10;
        String str11;
        String str12;
        String str13;
        StorySeedlingProvider storySeedlingProvider3;
        String str14;
        String strText2;
        String strText3;
        String strText4;
        Object objNewStreamResponse$default;
        JSONArray jSONArrayOptJSONArray;
        int length;
        int i2;
        String strOptString;
        String strOptString2;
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
        int i3 = anonymousClass1.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj2);
            String strFixUrl = MainAPIKt.fixUrl(this, str);
            Requests app = MainActivity.INSTANCE.getApp();
            anonymousClass1.L$0 = this;
            anonymousClass1.L$1 = strFixUrl;
            anonymousClass1.label = 1;
            Object obj3 = Requests.get$default(app, strFixUrl, null, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 4094, null);
            obj = coroutine_suspended;
            if (obj3 == obj) {
                return obj;
            }
            storySeedlingProvider = this;
            str2 = strFixUrl;
            obj2 = obj3;
        } else {
            if (i3 == 1) {
                String str15 = (String) anonymousClass1.L$1;
                StorySeedlingProvider storySeedlingProvider4 = (StorySeedlingProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(obj2);
                storySeedlingProvider = storySeedlingProvider4;
                obj = coroutine_suspended;
                str2 = str15;
            } else {
                if (i3 != 2) {
                    if (i3 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj2);
                    return obj2;
                }
                List list5 = (List) anonymousClass1.L$8;
                List list6 = (List) anonymousClass1.L$7;
                str9 = (String) anonymousClass1.L$6;
                str10 = (String) anonymousClass1.L$5;
                str11 = (String) anonymousClass1.L$4;
                str12 = (String) anonymousClass1.L$3;
                str13 = (String) anonymousClass1.L$2;
                str14 = (String) anonymousClass1.L$1;
                storySeedlingProvider3 = (StorySeedlingProvider) anonymousClass1.L$0;
                ResultKt.throwOnFailure(obj2);
                list3 = list6;
                i = 3;
                list4 = list5;
                objPost$default = obj2;
                obj = coroutine_suspended;
            }
            jSONArrayOptJSONArray = new JSONObject(((NiceResponse) objPost$default).getText()).optJSONArray("data");
            if (jSONArrayOptJSONArray != null) {
                length = jSONArrayOptJSONArray.length();
                for (i2 = 0; i2 < length; i2++) {
                    JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i2);
                    strOptString = jSONObject.optString("title");
                    strOptString2 = jSONObject.optString("url");
                    Intrinsics.checkNotNull(strOptString2);
                    if (strOptString2.length() > 0) {
                        StorySeedlingProvider storySeedlingProvider5 = storySeedlingProvider3;
                        Intrinsics.checkNotNull(strOptString);
                        list4.add(MainAPIKt.newChapterData$default(storySeedlingProvider5, strOptString, MainAPIKt.fixUrl(storySeedlingProvider5, strOptString2), false, null, 12, null));
                    }
                }
            }
            str3 = str9;
            str8 = str14;
            list2 = list3;
            str6 = str12;
            str5 = str11;
            String str16 = str10;
            list = list4;
            str7 = str13;
            storySeedlingProvider2 = storySeedlingProvider3;
            str4 = str16;
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(str5, storySeedlingProvider2, str6, str3, list2, str4, null);
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.L$2 = null;
            anonymousClass1.L$3 = null;
            anonymousClass1.L$4 = null;
            anonymousClass1.L$5 = null;
            anonymousClass1.L$6 = null;
            anonymousClass1.L$7 = null;
            anonymousClass1.L$8 = null;
            anonymousClass1.label = i;
            objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(storySeedlingProvider2, str7, str8, list, false, anonymousClass2, anonymousClass1, 8, null);
            if (objNewStreamResponse$default == obj) {
                return obj;
            }
            return objNewStreamResponse$default;
        }
        Document document = ((NiceResponse) obj2).getDocument();
        Element elementSelectFirst = document.selectFirst("h1");
        if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null || (string = StringsKt.trim((CharSequence) strText).toString()) == null) {
            return null;
        }
        Element elementSelectFirst2 = document.selectFirst("img[x-ref=art].w-full.rounded.shadow-md");
        String strAttr = elementSelectFirst2 != null ? elementSelectFirst2.attr("src") : null;
        Element elementSelectFirst3 = document.selectFirst("div.mb-1 a");
        String string2 = (elementSelectFirst3 == null || (strText4 = elementSelectFirst3.text()) == null) ? null : StringsKt.trim((CharSequence) strText4).toString();
        Element elementSelectFirst4 = document.selectFirst("div.gap-2 span.text-sm");
        String string3 = (elementSelectFirst4 == null || (strText3 = elementSelectFirst4.text()) == null) ? null : StringsKt.trim((CharSequence) strText3).toString();
        Elements elementsSelect = document.select("div.mb-4.order-2 p");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        String strJoinToString$default = CollectionsKt.joinToString$default(elementsSelect, "\n\n", null, null, 0, null, new Function1<Element, CharSequence>() { // from class: com.lagradost.quicknovel.providers.StorySeedlingProvider$load$synopsis$1
            @Override // kotlin.jvm.functions.Function1
            public final CharSequence invoke(Element element) {
                String strText5 = element.text();
                Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
                return StringsKt.trim((CharSequence) strText5).toString();
            }
        }, 30, null);
        if (strJoinToString$default.length() == 0) {
            Element elementSelectFirst5 = document.selectFirst("div.mb-4.order-2");
            if (elementSelectFirst5 == null || (strText2 = elementSelectFirst5.text()) == null) {
                strJoinToString$default = "";
            } else {
                Intrinsics.checkNotNull(strText2);
                strJoinToString$default = StringsKt.trim((CharSequence) strText2).toString();
                if (strJoinToString$default == null) {
                    strJoinToString$default = "";
                }
            }
        }
        String str17 = strJoinToString$default;
        Elements elementsSelect2 = document.select("section.relative > div > div > div.flex.flex-wrap > a");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        Elements elements = elementsSelect2;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(elements, 10));
        Iterator<Element> it = elements.iterator();
        while (it.hasNext()) {
            String strText5 = it.next().text();
            Intrinsics.checkNotNullExpressionValue(strText5, "text(...)");
            arrayList.add(StringsKt.trim((CharSequence) strText5).toString());
        }
        ArrayList arrayList2 = arrayList;
        Element elementSelectFirst6 = document.selectFirst(".bg-accent div[ax-load][x-data]");
        String strAttr2 = elementSelectFirst6 != null ? elementSelectFirst6.attr("x-data") : null;
        ArrayList arrayList3 = new ArrayList();
        if (strAttr2 != null) {
            List listSplit$default = StringsKt.split$default((CharSequence) strAttr2, new String[]{"'"}, false, 0, 6, (Object) null);
            if (listSplit$default.size() > 3) {
                String str18 = (String) listSplit$default.get(1);
                String str19 = (String) listSplit$default.get(3);
                Requests app2 = MainActivity.INSTANCE.getApp();
                String str20 = storySeedlingProvider.getMainUrl() + "/ajax";
                Map mapMapOf = MapsKt.mapOf(TuplesKt.to("post", str19), TuplesKt.to("id", str18), TuplesKt.to("action", "series_toc"));
                i = 3;
                anonymousClass1.L$0 = storySeedlingProvider;
                anonymousClass1.L$1 = str2;
                anonymousClass1.L$2 = string;
                anonymousClass1.L$3 = strAttr;
                anonymousClass1.L$4 = string2;
                anonymousClass1.L$5 = string3;
                anonymousClass1.L$6 = str17;
                anonymousClass1.L$7 = arrayList2;
                anonymousClass1.L$8 = arrayList3;
                anonymousClass1.label = 2;
                list3 = arrayList2;
                String str21 = string3;
                String str22 = string2;
                String str23 = strAttr;
                StorySeedlingProvider storySeedlingProvider6 = storySeedlingProvider;
                String str24 = str2;
                obj = obj;
                objPost$default = Requests.post$default(app2, str20, null, str24, null, null, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, anonymousClass1, 65498, null);
                if (objPost$default == obj) {
                    return obj;
                }
                list4 = arrayList3;
                str9 = str17;
                str10 = str21;
                str11 = str22;
                str12 = str23;
                str13 = string;
                storySeedlingProvider3 = storySeedlingProvider6;
                str14 = str24;
                jSONArrayOptJSONArray = new JSONObject(((NiceResponse) objPost$default).getText()).optJSONArray("data");
                if (jSONArrayOptJSONArray != null) {
                    length = jSONArrayOptJSONArray.length();
                    while (i2 < length) {
                        JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i2);
                        strOptString = jSONObject2.optString("title");
                        strOptString2 = jSONObject2.optString("url");
                        Intrinsics.checkNotNull(strOptString2);
                        if (strOptString2.length() > 0) {
                            StorySeedlingProvider storySeedlingProvider7 = storySeedlingProvider3;
                            Intrinsics.checkNotNull(strOptString);
                            list4.add(MainAPIKt.newChapterData$default(storySeedlingProvider7, strOptString, MainAPIKt.fixUrl(storySeedlingProvider7, strOptString2), false, null, 12, null));
                        }
                    }
                }
                str3 = str9;
                str8 = str14;
                list2 = list3;
                str6 = str12;
                str5 = str11;
                String str110 = str10;
                list = list4;
                str7 = str13;
                storySeedlingProvider2 = storySeedlingProvider3;
                str4 = str110;
                AnonymousClass2 anonymousClass3 = new AnonymousClass2(str5, storySeedlingProvider2, str6, str3, list2, str4, null);
                anonymousClass1.L$0 = null;
                anonymousClass1.L$1 = null;
                anonymousClass1.L$2 = null;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.L$6 = null;
                anonymousClass1.L$7 = null;
                anonymousClass1.L$8 = null;
                anonymousClass1.label = i;
                objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(storySeedlingProvider2, str7, str8, list, false, anonymousClass3, anonymousClass1, 8, null);
                if (objNewStreamResponse$default == obj) {
                    return obj;
                }
                return objNewStreamResponse$default;
            }
            i = 3;
        } else {
            i = 3;
        }
        list = arrayList3;
        list2 = arrayList2;
        str3 = str17;
        str4 = string3;
        str5 = string2;
        str6 = strAttr;
        str7 = string;
        storySeedlingProvider2 = storySeedlingProvider;
        str8 = str2;
        AnonymousClass2 anonymousClass4 = new AnonymousClass2(str5, storySeedlingProvider2, str6, str3, list2, str4, null);
        anonymousClass1.L$0 = null;
        anonymousClass1.L$1 = null;
        anonymousClass1.L$2 = null;
        anonymousClass1.L$3 = null;
        anonymousClass1.L$4 = null;
        anonymousClass1.L$5 = null;
        anonymousClass1.L$6 = null;
        anonymousClass1.L$7 = null;
        anonymousClass1.L$8 = null;
        anonymousClass1.label = i;
        objNewStreamResponse$default = MainAPIKt.newStreamResponse$default(storySeedlingProvider2, str7, str8, list, false, anonymousClass4, anonymousClass1, 8, null);
        if (objNewStreamResponse$default == obj) {
            return obj;
        }
        return objNewStreamResponse$default;
    }

    /* JADX INFO: renamed from: com.lagradost.quicknovel.providers.StorySeedlingProvider$load$2, reason: invalid class name */
    /* JADX INFO: compiled from: StorySeedlingProvider.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/StreamResponse;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    @DebugMetadata(c = "com.lagradost.quicknovel.providers.StorySeedlingProvider$load$2", f = "StorySeedlingProvider.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<StreamResponse, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $author;
        final /* synthetic */ String $cover;
        final /* synthetic */ List<String> $genres;
        final /* synthetic */ String $status;
        final /* synthetic */ String $synopsis;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ StorySeedlingProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, StorySeedlingProvider storySeedlingProvider, String str2, String str3, List<String> list, String str4, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$author = str;
            this.this$0 = storySeedlingProvider;
            this.$cover = str2;
            this.$synopsis = str3;
            this.$genres = list;
            this.$status = str4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$author, this.this$0, this.$cover, this.$synopsis, this.$genres, this.$status, continuation);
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
            streamResponse.setAuthor(this.$author);
            streamResponse.setPosterUrl(MainAPIKt.fixUrlNull(this.this$0, this.$cover));
            streamResponse.setSynopsis(this.$synopsis);
            streamResponse.setTags(this.$genres);
            MainAPIKt.setStatus(streamResponse, this.$status);
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:42:0x018a  */
    /* JADX WARN: Code duplicated, block: B:44:0x0193  */
    /* JADX WARN: Code duplicated, block: B:45:0x0196  */
    /* JADX WARN: Code duplicated, block: B:55:0x01e0  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object loadHtml(String str, Continuation<? super String> continuation) throws Throwable {
        C01921 c01921;
        String str2;
        String strAttr;
        char c;
        String str3;
        String str4;
        List<String> groupValues;
        String text;
        String strReplace;
        ArrayList arrayList;
        int i;
        String str5;
        char cCharAt;
        char c2;
        int i2;
        if (continuation instanceof C01921) {
            c01921 = (C01921) continuation;
            if ((c01921.label & Integer.MIN_VALUE) != 0) {
                c01921.label -= Integer.MIN_VALUE;
            } else {
                c01921 = new C01921(continuation);
            }
        } else {
            c01921 = new C01921(continuation);
        }
        Object objPost$default = c01921.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c01921.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(objPost$default);
            String strFixUrl = MainAPIKt.fixUrl(this, str);
            Requests app = MainActivity.INSTANCE.getApp();
            c01921.L$0 = strFixUrl;
            c01921.label = 1;
            Object obj = Requests.get$default(app, strFixUrl, null, null, null, null, false, 0, null, 0L, null, false, null, c01921, 4094, null);
            if (obj == coroutine_suspended) {
                coroutine_suspended = coroutine_suspended;
                return coroutine_suspended;
            }
            coroutine_suspended = coroutine_suspended;
            str2 = strFixUrl;
            objPost$default = obj;
        } else {
            if (i3 == 1) {
                String str6 = (String) c01921.L$0;
                ResultKt.throwOnFailure(objPost$default);
                str2 = str6;
            } else {
                if (i3 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objPost$default);
                str4 = "";
            }
            text = ((NiceResponse) objPost$default).getText();
            if (!StringsKt.startsWith$default(text, "{", false, 2, (Object) null) && !new JSONObject(text).optBoolean("success", true)) {
                return null;
            }
            String str7 = str4;
            strReplace = new Regex("cls[a-f0-9]+").replace(text, str7);
            arrayList = new ArrayList(strReplace.length());
            for (i = 0; i < strReplace.length(); i++) {
                cCharAt = strReplace.charAt(i);
                if (cCharAt > 12123) {
                    c2 = 12027;
                } else {
                    c2 = 12033;
                }
                i2 = cCharAt - c2;
                if (32 > i2 && i2 < 127) {
                    cCharAt = (char) i2;
                }
                arrayList.add(Boxing.boxChar(cCharAt));
            }
            Element elementBody = Jsoup.parse(CollectionsKt.joinToString$default(arrayList, str7, null, null, 0, null, null, 62, null)).body();
            Elements elementsSelect = elementBody.select("span");
            Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
            for (Element element : elementsSelect) {
                String strText = element.text();
                Intrinsics.checkNotNullExpressionValue(strText, "text(...)");
                String lowerCase = strText.toLowerCase();
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                str5 = lowerCase;
                if (!StringsKt.contains$default((CharSequence) str5, (CharSequence) "storyseedling", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "story seedling", false, 2, (Object) null)) {
                    element.remove();
                }
            }
            return elementBody.html();
        }
        Element elementSelectFirst = ((NiceResponse) objPost$default).getDocument().selectFirst("div.mb-4:has(h1.text-xl) > div");
        if (elementSelectFirst == null || (strAttr = elementSelectFirst.attr("x-data")) == null) {
            return null;
        }
        MatchResult matchResultFind$default = Regex.find$default(new Regex("loadChapter\\('.+?', '(.+?)'\\)"), strAttr, 0, 2, null);
        if (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null) {
            c = 1;
            str3 = null;
        } else {
            c = 1;
            str3 = groupValues.get(1);
        }
        if (str3 == null) {
            return null;
        }
        Requests app2 = MainActivity.INSTANCE.getApp();
        String str8 = str2 + "/content";
        Pair[] pairArr = new Pair[2];
        pairArr[0] = TuplesKt.to("referrer", str2 + "/");
        pairArr[c] = TuplesKt.to("x-nonce", str3);
        Map mapMapOf = MapsKt.mapOf(pairArr);
        Map mapMapOf2 = MapsKt.mapOf(TuplesKt.to("captcha_response", ""));
        c01921.L$0 = null;
        c01921.label = 2;
        str4 = "";
        Object obj2 = coroutine_suspended;
        objPost$default = Requests.post$default(app2, str8, mapMapOf, null, null, null, mapMapOf2, null, null, null, false, 0, null, 0L, null, false, null, c01921, 65500, null);
        if (objPost$default == obj2) {
            return obj2;
        }
        text = ((NiceResponse) objPost$default).getText();
        if (!StringsKt.startsWith$default(text, "{", false, 2, (Object) null)) {
        }
        String str9 = str4;
        strReplace = new Regex("cls[a-f0-9]+").replace(text, str9);
        arrayList = new ArrayList(strReplace.length());
        while (i < strReplace.length()) {
            cCharAt = strReplace.charAt(i);
            if (cCharAt > 12123) {
                c2 = 12027;
            } else {
                c2 = 12033;
            }
            i2 = cCharAt - c2;
            if (32 > i2) {
            }
            arrayList.add(Boxing.boxChar(cCharAt));
        }
        Element elementBody2 = Jsoup.parse(CollectionsKt.joinToString$default(arrayList, str9, null, null, 0, null, null, 62, null)).body();
        Elements elementsSelect2 = elementBody2.select("span");
        Intrinsics.checkNotNullExpressionValue(elementsSelect2, "select(...)");
        while (r2.hasNext()) {
            String strText2 = element.text();
            Intrinsics.checkNotNullExpressionValue(strText2, "text(...)");
            String lowerCase2 = strText2.toLowerCase();
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            str5 = lowerCase2;
            if (!StringsKt.contains$default((CharSequence) str5, (CharSequence) "storyseedling", false, 2, (Object) null)) {
            }
            element.remove();
        }
        return elementBody2.html();
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0159 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:34:0x015a  */
    /* JADX WARN: Code duplicated, block: B:37:0x016f  */
    /* JADX WARN: Code duplicated, block: B:38:0x0176  */
    /* JADX WARN: Code duplicated, block: B:41:0x0181  */
    /* JADX WARN: Code duplicated, block: B:43:0x0189 A[LOOP:0: B:42:0x0187->B:43:0x0189, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // com.lagradost.quicknovel.MainAPI
    public Object search(String str, Continuation<? super List<SearchResponse>> continuation) throws Throwable {
        C01951 c01951;
        String str2;
        Object obj;
        StorySeedlingProvider storySeedlingProvider;
        int i;
        JSONArray jSONArray;
        JSONArray jSONArray2;
        StorySeedlingProvider storySeedlingProvider2;
        Object obj2;
        StorySeedlingProvider storySeedlingProvider3;
        String strAttr;
        JSONObject jSONObjectOptJSONObject;
        JSONArray jSONArrayOptJSONArray;
        ArrayList arrayList;
        int length;
        int i2;
        if (continuation instanceof C01951) {
            c01951 = (C01951) continuation;
            if ((c01951.label & Integer.MIN_VALUE) != 0) {
                c01951.label -= Integer.MIN_VALUE;
            } else {
                c01951 = new C01951(continuation);
            }
        } else {
            c01951 = new C01951(continuation);
        }
        Object objPost$default = c01951.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c01951.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(objPost$default);
            Requests app = MainActivity.INSTANCE.getApp();
            String str3 = getMainUrl() + "/browse";
            c01951.L$0 = this;
            str2 = str;
            c01951.L$1 = str2;
            c01951.label = 1;
            obj = Requests.get$default(app, str3, null, null, null, null, false, 0, null, 0L, null, false, null, c01951, 4094, null);
            if (obj == coroutine_suspended) {
                coroutine_suspended = coroutine_suspended;
                return coroutine_suspended;
            }
            coroutine_suspended = coroutine_suspended;
            storySeedlingProvider = this;
        } else {
            if (i3 == 1) {
                String str4 = (String) c01951.L$1;
                StorySeedlingProvider storySeedlingProvider4 = (StorySeedlingProvider) c01951.L$0;
                ResultKt.throwOnFailure(objPost$default);
                storySeedlingProvider = storySeedlingProvider4;
                obj = objPost$default;
                str2 = str4;
            } else {
                if (i3 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                storySeedlingProvider3 = (StorySeedlingProvider) c01951.L$0;
                ResultKt.throwOnFailure(objPost$default);
                jSONArray2 = null;
            }
            jSONObjectOptJSONObject = new JSONObject(((NiceResponse) objPost$default).getText()).optJSONObject("data");
            if (jSONObjectOptJSONObject != null) {
                jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("posts");
            } else {
                jSONArrayOptJSONArray = jSONArray2;
            }
            arrayList = new ArrayList();
            if (jSONArrayOptJSONArray != null) {
                length = jSONArrayOptJSONArray.length();
                for (i2 = 0; i2 < length; i2++) {
                    JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i2);
                    String strOptString = jSONObject.optString("title");
                    final String strOptString2 = jSONObject.optString("thumbnail");
                    String strOptString3 = jSONObject.optString("permalink");
                    Intrinsics.checkNotNull(strOptString3);
                    String strReplace$default = StringsKt.replace$default(strOptString3, storySeedlingProvider3.getMainUrl(), "", false, 4, (Object) null);
                    Intrinsics.checkNotNull(strOptString);
                    arrayList.add(MainAPIKt.newSearchResponse$default(storySeedlingProvider3, strOptString, strReplace$default, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StorySeedlingProvider.search.2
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(StorySeedlingProvider.this, strOptString2));
                        }
                    }, 4, null));
                }
            }
            return arrayList;
        }
        Element elementSelectFirst = ((NiceResponse) obj).getDocument().selectFirst("div[ax-load][x-data]");
        if (elementSelectFirst != null && (strAttr = elementSelectFirst.attr("x-data")) != null) {
            i = 2;
            jSONArray = null;
            String strSubstringAfter$default = StringsKt.substringAfter$default(strAttr, "browse('", (String) null, 2, (Object) null);
            if (strSubstringAfter$default == null || (strSubstringBefore$default = StringsKt.substringBefore$default(strSubstringAfter$default, "')", (String) null, 2, (Object) null)) == null) {
            }
            String str5 = strSubstringBefore$default;
            Requests app2 = MainActivity.INSTANCE.getApp();
            String str6 = storySeedlingProvider.getMainUrl() + "/ajax";
            Pair[] pairArr = new Pair[5];
            pairArr[0] = TuplesKt.to("search", str2);
            pairArr[1] = TuplesKt.to("orderBy", "recent");
            pairArr[i] = TuplesKt.to("curpage", "1");
            pairArr[3] = TuplesKt.to("post", str5);
            pairArr[4] = TuplesKt.to("action", "fetch_browse");
            Map mapMapOf = MapsKt.mapOf(pairArr);
            c01951.L$0 = storySeedlingProvider;
            c01951.L$1 = jSONArray;
            c01951.label = i;
            jSONArray2 = jSONArray;
            storySeedlingProvider2 = storySeedlingProvider;
            obj2 = coroutine_suspended;
            objPost$default = Requests.post$default(app2, str6, null, null, null, null, mapMapOf, null, null, null, false, 0, null, 0L, null, false, null, c01951, 65502, null);
            if (objPost$default == obj2) {
                return obj2;
            }
            storySeedlingProvider3 = storySeedlingProvider2;
            jSONObjectOptJSONObject = new JSONObject(((NiceResponse) objPost$default).getText()).optJSONObject("data");
            if (jSONObjectOptJSONObject != null) {
                jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("posts");
            } else {
                jSONArrayOptJSONArray = jSONArray2;
            }
            arrayList = new ArrayList();
            if (jSONArrayOptJSONArray != null) {
                length = jSONArrayOptJSONArray.length();
                while (i2 < length) {
                    JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i2);
                    String strOptString4 = jSONObject2.optString("title");
                    final String strOptString5 = jSONObject2.optString("thumbnail");
                    String strOptString6 = jSONObject2.optString("permalink");
                    Intrinsics.checkNotNull(strOptString6);
                    String strReplace$default2 = StringsKt.replace$default(strOptString6, storySeedlingProvider3.getMainUrl(), "", false, 4, (Object) null);
                    Intrinsics.checkNotNull(strOptString4);
                    arrayList.add(MainAPIKt.newSearchResponse$default(storySeedlingProvider3, strOptString4, strReplace$default2, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StorySeedlingProvider.search.2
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
                            newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(StorySeedlingProvider.this, strOptString5));
                        }
                    }, 4, null));
                }
            }
            return arrayList;
        }
        i = 2;
        jSONArray = null;
        String strSubstringBefore$default = "";
        String str7 = strSubstringBefore$default;
        Requests app3 = MainActivity.INSTANCE.getApp();
        String str8 = storySeedlingProvider.getMainUrl() + "/ajax";
        Pair[] pairArr2 = new Pair[5];
        pairArr2[0] = TuplesKt.to("search", str2);
        pairArr2[1] = TuplesKt.to("orderBy", "recent");
        pairArr2[i] = TuplesKt.to("curpage", "1");
        pairArr2[3] = TuplesKt.to("post", str7);
        pairArr2[4] = TuplesKt.to("action", "fetch_browse");
        Map mapMapOf2 = MapsKt.mapOf(pairArr2);
        c01951.L$0 = storySeedlingProvider;
        c01951.L$1 = jSONArray;
        c01951.label = i;
        jSONArray2 = jSONArray;
        storySeedlingProvider2 = storySeedlingProvider;
        obj2 = coroutine_suspended;
        objPost$default = Requests.post$default(app3, str8, null, null, null, null, mapMapOf2, null, null, null, false, 0, null, 0L, null, false, null, c01951, 65502, null);
        if (objPost$default == obj2) {
            return obj2;
        }
        storySeedlingProvider3 = storySeedlingProvider2;
        jSONObjectOptJSONObject = new JSONObject(((NiceResponse) objPost$default).getText()).optJSONObject("data");
        if (jSONObjectOptJSONObject != null) {
            jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("posts");
        } else {
            jSONArrayOptJSONArray = jSONArray2;
        }
        arrayList = new ArrayList();
        if (jSONArrayOptJSONArray != null) {
            length = jSONArrayOptJSONArray.length();
            while (i2 < length) {
                JSONObject jSONObject3 = jSONArrayOptJSONArray.getJSONObject(i2);
                String strOptString7 = jSONObject3.optString("title");
                final String strOptString8 = jSONObject3.optString("thumbnail");
                String strOptString9 = jSONObject3.optString("permalink");
                Intrinsics.checkNotNull(strOptString9);
                String strReplace$default3 = StringsKt.replace$default(strOptString9, storySeedlingProvider3.getMainUrl(), "", false, 4, (Object) null);
                Intrinsics.checkNotNull(strOptString7);
                arrayList.add(MainAPIKt.newSearchResponse$default(storySeedlingProvider3, strOptString7, strReplace$default3, false, new Function1<SearchResponse, Unit>() { // from class: com.lagradost.quicknovel.providers.StorySeedlingProvider.search.2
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
                        newSearchResponse.setPosterUrl(MainAPIKt.fixUrlNull(StorySeedlingProvider.this, strOptString8));
                    }
                }, 4, null));
            }
        }
        return arrayList;
    }
}
