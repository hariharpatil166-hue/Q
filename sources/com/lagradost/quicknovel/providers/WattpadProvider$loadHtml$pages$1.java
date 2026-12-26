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

/* JADX INFO: compiled from: WattpadProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00040\u00020\u0001*\u00020\u0005H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlin/Pair;", "", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$pages$1", f = "WattpadProvider.kt", i = {0, 0}, l = {241}, m = "invokeSuspend", n = {"$this$coroutineScope", "destination$iv$iv"}, s = {"L$0", "L$2"})
final class WattpadProvider$loadHtml$pages$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Pair<? extends Integer, ? extends String>>>, Object> {
    final /* synthetic */ String $textUrlBase;
    final /* synthetic */ int $totalPages;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WattpadProvider$loadHtml$pages$1(int i, String str, Continuation<? super WattpadProvider$loadHtml$pages$1> continuation) {
        super(2, continuation);
        this.$totalPages = i;
        this.$textUrlBase = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        WattpadProvider$loadHtml$pages$1 wattpadProvider$loadHtml$pages$1 = new WattpadProvider$loadHtml$pages$1(this.$totalPages, this.$textUrlBase, continuation);
        wattpadProvider$loadHtml$pages$1.L$0 = obj;
        return wattpadProvider$loadHtml$pages$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends Pair<? extends Integer, ? extends String>>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<Pair<Integer, String>>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<Pair<Integer, String>>> continuation) {
        return ((WattpadProvider$loadHtml$pages$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0055  */
    /* JADX WARN: Code duplicated, block: B:14:0x0075 A[LOOP:0: B:12:0x006f->B:14:0x0075, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:17:0x00a8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:18:0x00a9  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:18:0x00a9 -> B:19:0x00ac). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r15) {
        /*
            r14 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r14.label
            r2 = 1
            if (r1 == 0) goto L28
            if (r1 != r2) goto L20
            java.lang.Object r1 = r14.L$3
            java.util.Iterator r1 = (java.util.Iterator) r1
            java.lang.Object r3 = r14.L$2
            java.util.Collection r3 = (java.util.Collection) r3
            java.lang.Object r4 = r14.L$1
            java.lang.String r4 = (java.lang.String) r4
            java.lang.Object r5 = r14.L$0
            kotlinx.coroutines.CoroutineScope r5 = (kotlinx.coroutines.CoroutineScope) r5
            kotlin.ResultKt.throwOnFailure(r15)
            goto Lac
        L20:
            java.lang.IllegalStateException r15 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r15.<init>(r0)
            throw r15
        L28:
            kotlin.ResultKt.throwOnFailure(r15)
            java.lang.Object r15 = r14.L$0
            kotlinx.coroutines.CoroutineScope r15 = (kotlinx.coroutines.CoroutineScope) r15
            kotlin.ranges.IntRange r1 = new kotlin.ranges.IntRange
            int r3 = r14.$totalPages
            r1.<init>(r2, r3)
            java.lang.Iterable r1 = (java.lang.Iterable) r1
            r3 = 5
            java.util.List r1 = kotlin.collections.CollectionsKt.chunked(r1, r3)
            java.lang.Iterable r1 = (java.lang.Iterable) r1
            java.lang.String r3 = r14.$textUrlBase
            java.util.ArrayList r4 = new java.util.ArrayList
            r4.<init>()
            java.util.Collection r4 = (java.util.Collection) r4
            java.util.Iterator r1 = r1.iterator()
            r13 = r4
            r4 = r3
            r3 = r13
        L4f:
            boolean r5 = r1.hasNext()
            if (r5 == 0) goto Lb5
            java.lang.Object r5 = r1.next()
            java.util.List r5 = (java.util.List) r5
            java.lang.Iterable r5 = (java.lang.Iterable) r5
            java.util.ArrayList r6 = new java.util.ArrayList
            r7 = 10
            int r7 = kotlin.collections.CollectionsKt.collectionSizeOrDefault(r5, r7)
            r6.<init>(r7)
            r11 = r6
            java.util.Collection r11 = (java.util.Collection) r11
            java.util.Iterator r12 = r5.iterator()
        L6f:
            boolean r5 = r12.hasNext()
            if (r5 == 0) goto L94
            java.lang.Object r5 = r12.next()
            java.lang.Number r5 = (java.lang.Number) r5
            int r5 = r5.intValue()
            com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$pages$1$1$1$1 r6 = new com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$pages$1$1$1$1
            r7 = 0
            r6.<init>(r5, r4, r7)
            r8 = r6
            kotlin.jvm.functions.Function2 r8 = (kotlin.jvm.functions.Function2) r8
            r9 = 3
            r10 = 0
            r6 = 0
            r5 = r15
            kotlinx.coroutines.Deferred r5 = kotlinx.coroutines.BuildersKt.async$default(r5, r6, r7, r8, r9, r10)
            r11.add(r5)
            goto L6f
        L94:
            java.util.List r11 = (java.util.List) r11
            java.util.Collection r11 = (java.util.Collection) r11
            r14.L$0 = r15
            r14.L$1 = r4
            r14.L$2 = r3
            r14.L$3 = r1
            r14.label = r2
            java.lang.Object r5 = kotlinx.coroutines.AwaitKt.awaitAll(r11, r14)
            if (r5 != r0) goto La9
            return r0
        La9:
            r13 = r5
            r5 = r15
            r15 = r13
        Lac:
            java.util.List r15 = (java.util.List) r15
            java.lang.Iterable r15 = (java.lang.Iterable) r15
            kotlin.collections.CollectionsKt.addAll(r3, r15)
            r15 = r5
            goto L4f
        Lb5:
            java.util.List r3 = (java.util.List) r3
            return r3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$pages$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
