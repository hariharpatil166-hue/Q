package com.fasterxml.jackson.module.kotlin;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.databind.ser.std.StdDelegatingSerializer;
import com.fasterxml.jackson.databind.util.StdConverter;
import java.lang.reflect.Method;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.JvmClassMappingKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.reflect.KClass;

/* JADX INFO: compiled from: Converters.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\b\u0000\u0018\u0000*\u0004\b\u0000\u0010\u0001*\b\b\u0001\u0010\u0002*\u00020\u00032\u000e\u0012\u0004\u0012\u0002H\u0001\u0012\u0004\u0012\u0002H\u00020\u0004B!\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00028\u00000\u0006\u0012\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00028\u00010\b¢\u0006\u0002\u0010\tJ\u0015\u0010\u0013\u001a\u00028\u00012\u0006\u0010\u0014\u001a\u00028\u0000H\u0016¢\u0006\u0002\u0010\u0015R\u0016\u0010\n\u001a\n \f*\u0004\u0018\u00010\u000b0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\r\u001a\u00020\u000e8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u0011\u0010\u0012\u001a\u0004\b\u000f\u0010\u0010¨\u0006\u0016"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;", "S", "D", "", "Lcom/fasterxml/jackson/databind/util/StdConverter;", "unboxedClass", "Ljava/lang/Class;", "valueClass", "Lkotlin/reflect/KClass;", "(Ljava/lang/Class;Lkotlin/reflect/KClass;)V", "boxMethod", "Ljava/lang/reflect/Method;", "kotlin.jvm.PlatformType", "delegatingSerializer", "Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;", "getDelegatingSerializer", "()Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;", "delegatingSerializer$delegate", "Lkotlin/Lazy;", "convert", "value", "(Ljava/lang/Object;)Ljava/lang/Object;", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class ValueClassBoxConverter<S, D> extends StdConverter<S, D> {
    private final Method boxMethod;

    /* JADX INFO: renamed from: delegatingSerializer$delegate, reason: from kotlin metadata */
    private final Lazy delegatingSerializer;

    /* JADX WARN: Multi-variable type inference failed */
    public ValueClassBoxConverter(Class<S> unboxedClass, KClass<D> valueClass) throws NoSuchMethodException {
        Intrinsics.checkNotNullParameter(unboxedClass, "unboxedClass");
        Intrinsics.checkNotNullParameter(valueClass, "valueClass");
        Method declaredMethod = JvmClassMappingKt.getJavaClass((KClass) valueClass).getDeclaredMethod("box-impl", unboxedClass);
        if (!declaredMethod.isAccessible()) {
            declaredMethod.setAccessible(true);
        }
        this.boxMethod = declaredMethod;
        this.delegatingSerializer = LazyKt.lazy(new Function0<StdDelegatingSerializer>(this) { // from class: com.fasterxml.jackson.module.kotlin.ValueClassBoxConverter$delegatingSerializer$2
            final /* synthetic */ ValueClassBoxConverter<S, D> this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
                this.this$0 = this;
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final StdDelegatingSerializer invoke() {
                return new StdDelegatingSerializer(this.this$0);
            }
        });
    }

    @Override // com.fasterxml.jackson.databind.util.StdConverter, com.fasterxml.jackson.databind.util.Converter
    public D convert(S value) {
        D d = (D) this.boxMethod.invoke(null, value);
        if (d != null) {
            return d;
        }
        throw new NullPointerException("null cannot be cast to non-null type D of com.fasterxml.jackson.module.kotlin.ValueClassBoxConverter");
    }

    public final StdDelegatingSerializer getDelegatingSerializer() {
        return (StdDelegatingSerializer) this.delegatingSerializer.getValue();
    }
}
