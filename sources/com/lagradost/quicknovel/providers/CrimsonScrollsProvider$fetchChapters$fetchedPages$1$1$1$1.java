package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0001*\u00020\u0004H\u008a@"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "", "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1", f = "CrimsonScrollsProvider.kt", i = {}, l = {123}, m = "invokeSuspend", n = {}, s = {})
final class CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Pair<? extends Integer, ? extends CrimsonScrollsProvider.CrimsonChapterPage>>, Object> {
    final /* synthetic */ int $novelId;
    final /* synthetic */ int $page;
    Object L$0;
    int label;
    final /* synthetic */ CrimsonScrollsProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1(int i, CrimsonScrollsProvider crimsonScrollsProvider, int i2, Continuation<? super CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1> continuation) {
        super(2, continuation);
        this.$page = i;
        this.this$0 = crimsonScrollsProvider;
        this.$novelId = i2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1(this.$page, this.this$0, this.$novelId, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Pair<? extends Integer, ? extends CrimsonScrollsProvider.CrimsonChapterPage>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super Pair<Integer, CrimsonScrollsProvider.CrimsonChapterPage>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Pair<Integer, CrimsonScrollsProvider.CrimsonChapterPage>> continuation) {
        return ((CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        Integer num;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            Integer numBoxInt = Boxing.boxInt(this.$page);
            this.L$0 = numBoxInt;
            this.label = 1;
            Object objFetchChapterPage = this.this$0.fetchChapterPage(this.$novelId, this.$page, this);
            if (objFetchChapterPage == coroutine_suspended) {
                return coroutine_suspended;
            }
            num = numBoxInt;
            obj = objFetchChapterPage;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            num = (Integer) this.L$0;
            ResultKt.throwOnFailure(obj);
        }
        return TuplesKt.to(num, obj);
    }
}
