package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.quicknovel.SearchResponse;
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
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: StandardEbooksProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/lagradost/quicknovel/SearchResponse;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$search$2$deferreds$1$1", f = "StandardEbooksProvider.kt", i = {}, l = {85}, m = "invokeSuspend", n = {}, s = {})
final class StandardEbooksProvider$search$2$deferreds$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends SearchResponse>>, Object> {
    final /* synthetic */ String $encodedQuery;
    final /* synthetic */ int $page;
    int label;
    final /* synthetic */ StandardEbooksProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    StandardEbooksProvider$search$2$deferreds$1$1(StandardEbooksProvider standardEbooksProvider, String str, int i, Continuation<? super StandardEbooksProvider$search$2$deferreds$1$1> continuation) {
        super(2, continuation);
        this.this$0 = standardEbooksProvider;
        this.$encodedQuery = str;
        this.$page = i;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new StandardEbooksProvider$search$2$deferreds$1$1(this.this$0, this.$encodedQuery, this.$page, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends SearchResponse>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<SearchResponse>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<SearchResponse>> continuation) {
        return ((StandardEbooksProvider$search$2$deferreds$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String str = this.this$0.getMainUrl() + "/feeds/opds/all?query=" + this.$encodedQuery + "&page=" + this.$page;
                this.label = 1;
                obj = this.this$0.parseStandardEbooksOpds(str, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return (List) obj;
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }
}
