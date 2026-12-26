package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.nicehttp.NiceResponse;
import com.lagradost.nicehttp.Requests;
import com.lagradost.quicknovel.MainActivity;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MvlEmpyrProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0014\u0012\u0004\u0012\u00020\u0002\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u00030\u0001*\u00020\u0005H\u008a@"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "", "", "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
@DebugMetadata(c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1$1$1$1", f = "MvlEmpyrProvider.kt", i = {}, l = {197}, m = "invokeSuspend", n = {}, s = {})
final class MvlEmpyrProvider$load$additionalPosts$1$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Pair<? extends Integer, ? extends List<? extends MvlEmpyrProvider.WpPost>>>, Object> {
    final /* synthetic */ long $newNovelId;
    final /* synthetic */ int $page;
    int label;
    final /* synthetic */ MvlEmpyrProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MvlEmpyrProvider$load$additionalPosts$1$1$1$1(long j, int i, MvlEmpyrProvider mvlEmpyrProvider, Continuation<? super MvlEmpyrProvider$load$additionalPosts$1$1$1$1> continuation) {
        super(2, continuation);
        this.$newNovelId = j;
        this.$page = i;
        this.this$0 = mvlEmpyrProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MvlEmpyrProvider$load$additionalPosts$1$1$1$1(this.$newNovelId, this.$page, this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Pair<? extends Integer, ? extends List<? extends MvlEmpyrProvider.WpPost>>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super Pair<Integer, ? extends List<MvlEmpyrProvider.WpPost>>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Pair<Integer, ? extends List<MvlEmpyrProvider.WpPost>>> continuation) {
        return ((MvlEmpyrProvider$load$additionalPosts$1$1$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        Object obj2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String str = "https://chap.heliosarchive.online/wp-json/wp/v2/posts?tags=" + this.$newNovelId + "&per_page=500&page=" + this.$page;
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
            String text = ((NiceResponse) obj2).getText();
            Integer numBoxInt = Boxing.boxInt(this.$page);
            Object value = this.this$0.mapper.readValue(text, (Class<Object>) MvlEmpyrProvider.WpPost[].class);
            Intrinsics.checkNotNullExpressionValue(value, "readValue(...)");
            return TuplesKt.to(numBoxInt, ArraysKt.toList((Object[]) value));
        } catch (Exception unused) {
            return TuplesKt.to(Boxing.boxInt(this.$page), CollectionsKt.emptyList());
        }
    }
}
