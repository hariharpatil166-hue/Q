package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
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
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import okhttp3.internal.http.HttpStatusCodesKt;

/* JADX INFO: compiled from: LnMTLProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$volumesResponses$1", f = "LnMTLProvider.kt", i = {}, l = {HttpStatusCodesKt.HTTP_SWITCHING_PROTOCOLS}, m = "invokeSuspend", n = {}, s = {})
final class LnMTLProvider$getChapters$volumesResponses$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends LnMTLProvider.VolChapterResponse>>, Object> {
    final /* synthetic */ LnMTLProvider.VolChapterResponse $firstResponse;
    final /* synthetic */ List<LnMTLProvider.Vol> $volumesArray;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ LnMTLProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    LnMTLProvider$getChapters$volumesResponses$1(List<LnMTLProvider.Vol> list, LnMTLProvider.VolChapterResponse volChapterResponse, LnMTLProvider lnMTLProvider, Continuation<? super LnMTLProvider$getChapters$volumesResponses$1> continuation) {
        super(2, continuation);
        this.$volumesArray = list;
        this.$firstResponse = volChapterResponse;
        this.this$0 = lnMTLProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        LnMTLProvider$getChapters$volumesResponses$1 lnMTLProvider$getChapters$volumesResponses$1 = new LnMTLProvider$getChapters$volumesResponses$1(this.$volumesArray, this.$firstResponse, this.this$0, continuation);
        lnMTLProvider$getChapters$volumesResponses$1.L$0 = obj;
        return lnMTLProvider$getChapters$volumesResponses$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends LnMTLProvider.VolChapterResponse>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<LnMTLProvider.VolChapterResponse>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<LnMTLProvider.VolChapterResponse>> continuation) {
        return ((LnMTLProvider$getChapters$volumesResponses$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            List<LnMTLProvider.Vol> list = this.$volumesArray;
            LnMTLProvider.VolChapterResponse volChapterResponse = this.$firstResponse;
            LnMTLProvider lnMTLProvider = this.this$0;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            int i2 = 0;
            for (Object obj2 : list) {
                int i3 = i2 + 1;
                if (i2 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                arrayList.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new LnMTLProvider$getChapters$volumesResponses$1$1$1(i2, volChapterResponse, lnMTLProvider, (LnMTLProvider.Vol) obj2, null), 3, null));
                i2 = i3;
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
