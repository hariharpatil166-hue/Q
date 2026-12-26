package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;
import okhttp3.internal.http.HttpStatusCodesKt;

/* JADX INFO: compiled from: MvlEmpyrProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1", f = "MvlEmpyrProvider.kt", i = {0, 0}, l = {HttpStatusCodesKt.HTTP_NOT_AUTHORITATIVE}, m = "invokeSuspend", n = {"$this$coroutineScope", "destination$iv$iv"}, s = {"L$0", "L$2"})
final class MvlEmpyrProvider$load$additionalPosts$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends MvlEmpyrProvider.WpPost>>, Object> {
    final /* synthetic */ long $newNovelId;
    final /* synthetic */ int $pages;
    long J$0;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    int label;
    final /* synthetic */ MvlEmpyrProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MvlEmpyrProvider$load$additionalPosts$1(int i, long j, MvlEmpyrProvider mvlEmpyrProvider, Continuation<? super MvlEmpyrProvider$load$additionalPosts$1> continuation) {
        super(2, continuation);
        this.$pages = i;
        this.$newNovelId = j;
        this.this$0 = mvlEmpyrProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        MvlEmpyrProvider$load$additionalPosts$1 mvlEmpyrProvider$load$additionalPosts$1 = new MvlEmpyrProvider$load$additionalPosts$1(this.$pages, this.$newNovelId, this.this$0, continuation);
        mvlEmpyrProvider$load$additionalPosts$1.L$0 = obj;
        return mvlEmpyrProvider$load$additionalPosts$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends MvlEmpyrProvider.WpPost>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<MvlEmpyrProvider.WpPost>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<MvlEmpyrProvider.WpPost>> continuation) {
        return ((MvlEmpyrProvider$load$additionalPosts$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x006b  */
    /* JADX WARN: Code duplicated, block: B:14:0x008b A[LOOP:1: B:12:0x0085->B:14:0x008b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:17:0x00c5 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:21:0x00e6 A[LOOP:0: B:19:0x00e0->B:21:0x00e6, LOOP_END] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:16:0x00c3 -> B:18:0x00c6). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:17:0x00c5
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r19) {
        /*
            Method dump skipped, instruction units count: 260
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
