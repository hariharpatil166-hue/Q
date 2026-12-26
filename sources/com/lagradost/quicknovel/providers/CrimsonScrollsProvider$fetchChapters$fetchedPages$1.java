package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: CrimsonScrollsProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0016\u0012\u0012\u0012\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u00020\u0001*\u00020\u0005H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlin/Pair;", "", "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1", f = "CrimsonScrollsProvider.kt", i = {0, 0}, l = {125}, m = "invokeSuspend", n = {"$this$coroutineScope", "destination$iv$iv"}, s = {"L$0", "L$2"})
final class CrimsonScrollsProvider$fetchChapters$fetchedPages$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Pair<? extends Integer, ? extends CrimsonScrollsProvider.CrimsonChapterPage>>>, Object> {
    final /* synthetic */ int $novelId;
    final /* synthetic */ List<Integer> $remainingPages;
    int I$0;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    int label;
    final /* synthetic */ CrimsonScrollsProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    CrimsonScrollsProvider$fetchChapters$fetchedPages$1(List<Integer> list, CrimsonScrollsProvider crimsonScrollsProvider, int i, Continuation<? super CrimsonScrollsProvider$fetchChapters$fetchedPages$1> continuation) {
        super(2, continuation);
        this.$remainingPages = list;
        this.this$0 = crimsonScrollsProvider;
        this.$novelId = i;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        CrimsonScrollsProvider$fetchChapters$fetchedPages$1 crimsonScrollsProvider$fetchChapters$fetchedPages$1 = new CrimsonScrollsProvider$fetchChapters$fetchedPages$1(this.$remainingPages, this.this$0, this.$novelId, continuation);
        crimsonScrollsProvider$fetchChapters$fetchedPages$1.L$0 = obj;
        return crimsonScrollsProvider$fetchChapters$fetchedPages$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends Pair<? extends Integer, ? extends CrimsonScrollsProvider.CrimsonChapterPage>>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<Pair<Integer, CrimsonScrollsProvider.CrimsonChapterPage>>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<Pair<Integer, CrimsonScrollsProvider.CrimsonChapterPage>>> continuation) {
        return ((CrimsonScrollsProvider$fetchChapters$fetchedPages$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x005a  */
    /* JADX WARN: Code duplicated, block: B:14:0x007a A[LOOP:0: B:12:0x0074->B:14:0x007a, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:17:0x00af A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:16:0x00ad -> B:18:0x00b0). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:17:0x00af
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r17) {
        /*
            r16 = this;
            r0 = r16
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.label
            r3 = 1
            if (r2 == 0) goto L2f
            if (r2 != r3) goto L27
            int r2 = r0.I$0
            java.lang.Object r4 = r0.L$3
            java.util.Iterator r4 = (java.util.Iterator) r4
            java.lang.Object r5 = r0.L$2
            java.util.Collection r5 = (java.util.Collection) r5
            java.lang.Object r6 = r0.L$1
            com.lagradost.quicknovel.providers.CrimsonScrollsProvider r6 = (com.lagradost.quicknovel.providers.CrimsonScrollsProvider) r6
            java.lang.Object r7 = r0.L$0
            kotlinx.coroutines.CoroutineScope r7 = (kotlinx.coroutines.CoroutineScope) r7
            kotlin.ResultKt.throwOnFailure(r17)
            r13 = r7
            r7 = r17
            goto Lb0
        L27:
            java.lang.IllegalStateException r1 = new java.lang.IllegalStateException
            java.lang.String r2 = "call to 'resume' before 'invoke' with coroutine"
            r1.<init>(r2)
            throw r1
        L2f:
            kotlin.ResultKt.throwOnFailure(r17)
            java.lang.Object r2 = r0.L$0
            kotlinx.coroutines.CoroutineScope r2 = (kotlinx.coroutines.CoroutineScope) r2
            java.util.List<java.lang.Integer> r4 = r0.$remainingPages
            java.lang.Iterable r4 = (java.lang.Iterable) r4
            r5 = 6
            java.util.List r4 = kotlin.collections.CollectionsKt.chunked(r4, r5)
            java.lang.Iterable r4 = (java.lang.Iterable) r4
            com.lagradost.quicknovel.providers.CrimsonScrollsProvider r5 = r0.this$0
            int r6 = r0.$novelId
            java.util.ArrayList r7 = new java.util.ArrayList
            r7.<init>()
            java.util.Collection r7 = (java.util.Collection) r7
            java.util.Iterator r4 = r4.iterator()
            r13 = r2
            r2 = r6
            r6 = r5
            r5 = r7
        L54:
            boolean r7 = r4.hasNext()
            if (r7 == 0) goto Lc3
            java.lang.Object r7 = r4.next()
            java.util.List r7 = (java.util.List) r7
            java.lang.Iterable r7 = (java.lang.Iterable) r7
            java.util.ArrayList r8 = new java.util.ArrayList
            r9 = 10
            int r9 = kotlin.collections.CollectionsKt.collectionSizeOrDefault(r7, r9)
            r8.<init>(r9)
            r14 = r8
            java.util.Collection r14 = (java.util.Collection) r14
            java.util.Iterator r15 = r7.iterator()
        L74:
            boolean r7 = r15.hasNext()
            if (r7 == 0) goto L99
            java.lang.Object r7 = r15.next()
            java.lang.Number r7 = (java.lang.Number) r7
            int r7 = r7.intValue()
            com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1 r8 = new com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1
            r9 = 0
            r8.<init>(r7, r6, r2, r9)
            r10 = r8
            kotlin.jvm.functions.Function2 r10 = (kotlin.jvm.functions.Function2) r10
            r11 = 3
            r12 = 0
            r8 = 0
            r7 = r13
            kotlinx.coroutines.Deferred r7 = kotlinx.coroutines.BuildersKt.async$default(r7, r8, r9, r10, r11, r12)
            r14.add(r7)
            goto L74
        L99:
            java.util.List r14 = (java.util.List) r14
            java.util.Collection r14 = (java.util.Collection) r14
            r0.L$0 = r13
            r0.L$1 = r6
            r0.L$2 = r5
            r0.L$3 = r4
            r0.I$0 = r2
            r0.label = r3
            java.lang.Object r7 = kotlinx.coroutines.AwaitKt.awaitAll(r14, r0)
            if (r7 != r1) goto Lb0
            return r1
        Lb0:
            java.lang.Iterable r7 = (java.lang.Iterable) r7
            com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$invokeSuspend$lambda$2$$inlined$sortedBy$1 r8 = new com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$invokeSuspend$lambda$2$$inlined$sortedBy$1
            r8.<init>()
            java.util.Comparator r8 = (java.util.Comparator) r8
            java.util.List r7 = kotlin.collections.CollectionsKt.sortedWith(r7, r8)
            java.lang.Iterable r7 = (java.lang.Iterable) r7
            kotlin.collections.CollectionsKt.addAll(r5, r7)
            goto L54
        Lc3:
            java.util.List r5 = (java.util.List) r5
            return r5
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
