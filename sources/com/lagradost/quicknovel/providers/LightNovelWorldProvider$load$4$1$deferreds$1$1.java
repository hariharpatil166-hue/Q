package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.ChapterData;
import com.lagradost.quicknovel.MainAPIKt;
import com.lagradost.quicknovel.MainActivity;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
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

/* JADX INFO: compiled from: LightNovelWorldProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/ChapterData;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$4$1$deferreds$1$1", f = "LightNovelWorldProvider.kt", i = {}, l = {196}, m = "invokeSuspend", n = {}, s = {})
final class LightNovelWorldProvider$load$4$1$deferreds$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends ChapterData>>, Object> {
    final /* synthetic */ String $chaptersUrl;
    final /* synthetic */ int $page;
    int label;
    final /* synthetic */ LightNovelWorldProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    LightNovelWorldProvider$load$4$1$deferreds$1$1(String str, int i, LightNovelWorldProvider lightNovelWorldProvider, Continuation<? super LightNovelWorldProvider$load$4$1$deferreds$1$1> continuation) {
        super(2, continuation);
        this.$chaptersUrl = str;
        this.$page = i;
        this.this$0 = lightNovelWorldProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new LightNovelWorldProvider$load$4$1$deferreds$1$1(this.$chaptersUrl, this.$page, this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends ChapterData>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<ChapterData>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<ChapterData>> continuation) {
        return ((LightNovelWorldProvider$load$4$1$deferreds$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        Object obj2;
        String strText;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str = this.$chaptersUrl + "?page=" + this.$page;
            this.label = 1;
            obj2 = Requests.get$default(MainActivity.INSTANCE.getApp(), str, this.this$0.baseHeaders, null, null, null, false, 0, null, 0L, null, false, null, this, 4092, null);
            if (obj2 == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            obj2 = obj;
        }
        Elements elementsSelect = ((NiceResponse) obj2).getDocument().select(".chapters-grid .chapter-card, .chapter-card");
        Intrinsics.checkNotNullExpressionValue(elementsSelect, "select(...)");
        LightNovelWorldProvider lightNovelWorldProvider = this.this$0;
        ArrayList arrayList = new ArrayList();
        for (Element element : elementsSelect) {
            String strAttr = element.attr("onclick");
            ChapterData chapterDataNewChapterData$default = null;
            if (strAttr != null) {
                Intrinsics.checkNotNull(strAttr);
                String strSubstringBefore$default = StringsKt.substringBefore$default(StringsKt.substringAfter$default(strAttr, "location.href='", (String) null, 2, (Object) null), "'", (String) null, 2, (Object) null);
                Element elementSelectFirst = element.selectFirst(".chapter-title, h3");
                if (elementSelectFirst == null || (strText = elementSelectFirst.text()) == null) {
                    strText = element.text();
                }
                String str2 = strSubstringBefore$default;
                if ((!StringsKt.isBlank(str2)) && StringsKt.startsWith$default(strSubstringBefore$default, "/", false, 2, (Object) null)) {
                    LightNovelWorldProvider lightNovelWorldProvider2 = lightNovelWorldProvider;
                    Intrinsics.checkNotNull(strText);
                    chapterDataNewChapterData$default = MainAPIKt.newChapterData$default(lightNovelWorldProvider2, StringsKt.trim((CharSequence) strText).toString(), MainAPIKt.fixUrl(lightNovelWorldProvider2, StringsKt.trim((CharSequence) str2).toString()), false, null, 12, null);
                }
            }
            if (chapterDataNewChapterData$default != null) {
                arrayList.add(chapterDataNewChapterData$default);
            }
        }
        return arrayList;
    }
}
