package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.nicehttp.ResponseParser;
import com.lagradost.quicknovel.MainActivity;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: LnMTLProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$volumesResponses$1$1$1", f = "LnMTLProvider.kt", i = {}, l = {98}, m = "invokeSuspend", n = {}, s = {})
final class LnMTLProvider$getChapters$volumesResponses$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super LnMTLProvider.VolChapterResponse>, Object> {
    final /* synthetic */ LnMTLProvider.VolChapterResponse $firstResponse;
    final /* synthetic */ int $index;
    final /* synthetic */ LnMTLProvider.Vol $vol;
    int label;
    final /* synthetic */ LnMTLProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    LnMTLProvider$getChapters$volumesResponses$1$1$1(int i, LnMTLProvider.VolChapterResponse volChapterResponse, LnMTLProvider lnMTLProvider, LnMTLProvider.Vol vol, Continuation<? super LnMTLProvider$getChapters$volumesResponses$1$1$1> continuation) {
        super(2, continuation);
        this.$index = i;
        this.$firstResponse = volChapterResponse;
        this.this$0 = lnMTLProvider;
        this.$vol = vol;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new LnMTLProvider$getChapters$volumesResponses$1$1$1(this.$index, this.$firstResponse, this.this$0, this.$vol, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super LnMTLProvider.VolChapterResponse> continuation) {
        return ((LnMTLProvider$getChapters$volumesResponses$1$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        Object obj2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (this.$index == 0) {
                return this.$firstResponse;
            }
            String str = this.this$0.getMainUrl() + "/chapter?page=1&volumeId=" + this.$vol.getId();
            this.label = 1;
            obj2 = Requests.get$default(MainActivity.INSTANCE.getApp(), str, null, null, null, null, false, 0, null, 0L, null, false, null, this, 4094, null);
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
        NiceResponse niceResponse = (NiceResponse) obj2;
        ResponseParser parser = niceResponse.getParser();
        Intrinsics.checkNotNull(parser);
        return (LnMTLProvider.VolChapterResponse) parser.parse(niceResponse.getText(), Reflection.getOrCreateKotlinClass(LnMTLProvider.VolChapterResponse.class));
    }
}
