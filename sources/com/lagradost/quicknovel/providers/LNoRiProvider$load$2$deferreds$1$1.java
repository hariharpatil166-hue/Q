package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.ChapterData;
import com.lagradost.quicknovel.MainAPIKt;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

/* JADX INFO: compiled from: LNoRiProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/ChapterData;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.LNoRiProvider$load$2$deferreds$1$1", f = "LNoRiProvider.kt", i = {0}, l = {131}, m = "invokeSuspend", n = {"volUrl"}, s = {"L$0"})
final class LNoRiProvider$load$2$deferreds$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends ChapterData>>, Object> {
    final /* synthetic */ LNoRiVolume $vol;
    Object L$0;
    int label;
    final /* synthetic */ LNoRiProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    LNoRiProvider$load$2$deferreds$1$1(LNoRiVolume lNoRiVolume, LNoRiProvider lNoRiProvider, Continuation<? super LNoRiProvider$load$2$deferreds$1$1> continuation) {
        super(2, continuation);
        this.$vol = lNoRiVolume;
        this.this$0 = lNoRiProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new LNoRiProvider$load$2$deferreds$1$1(this.$vol, this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends ChapterData>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<ChapterData>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<ChapterData>> continuation) {
        return ((LNoRiProvider$load$2$deferreds$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        Object obj2;
        String str;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String url = this.$vol.getUrl();
                if (url == null) {
                    return CollectionsKt.emptyList();
                }
                this.L$0 = url;
                this.label = 1;
                obj2 = Requests.get$default(MainAPIKt.getApp(), url, this.this$0.baseHeaders, null, null, null, false, 0, null, 0L, null, false, null, this, 4092, null);
                if (obj2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                str = url;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str = (String) this.L$0;
                ResultKt.throwOnFailure(obj);
                obj2 = obj;
            }
            Elements elementsSelect = ((NiceResponse) obj2).getDocument().select("section.chapter");
            Intrinsics.checkNotNull(elementsSelect);
            LNoRiProvider lNoRiProvider = this.this$0;
            ArrayList arrayList = new ArrayList();
            for (Element element : elementsSelect) {
                String strAttr = element.attr("id");
                Object objText = null;
                if (strAttr != null) {
                    Intrinsics.checkNotNull(strAttr);
                    Element elementSelectFirst = element.selectFirst(".chapter-title");
                    objText = elementSelectFirst != null ? elementSelectFirst.text() : null;
                    if (objText == null) {
                        objText = "Page " + strAttr;
                    } else {
                        Intrinsics.checkNotNull(objText);
                    }
                    objText = MainAPIKt.newChapterData$default(lNoRiProvider, StringsKt.trim((CharSequence) objText).toString(), str + "#" + strAttr, false, null, 12, null);
                }
                if (objText != null) {
                    arrayList.add(objText);
                }
            }
            return arrayList;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }
}
