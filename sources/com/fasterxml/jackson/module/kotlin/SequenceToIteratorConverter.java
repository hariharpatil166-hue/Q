package com.fasterxml.jackson.module.kotlin;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.databind.JavaType;
import com.fasterxml.jackson.databind.type.CollectionLikeType;
import com.fasterxml.jackson.databind.type.TypeFactory;
import com.fasterxml.jackson.databind.util.StdConverter;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.sequences.Sequence;

/* JADX INFO: compiled from: Converters.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010(\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0000\u0018\u00002\u0016\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u0002\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u00030\u0001B\r\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u0018\u0010\u0007\u001a\u0006\u0012\u0002\b\u00030\u00032\n\u0010\b\u001a\u0006\u0012\u0002\b\u00030\u0002H\u0016J\u0010\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0010\u0010\f\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000bH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\r"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/SequenceToIteratorConverter;", "Lcom/fasterxml/jackson/databind/util/StdConverter;", "Lkotlin/sequences/Sequence;", "", "input", "Lcom/fasterxml/jackson/databind/JavaType;", "(Lcom/fasterxml/jackson/databind/JavaType;)V", "convert", "value", "getInputType", "typeFactory", "Lcom/fasterxml/jackson/databind/type/TypeFactory;", "getOutputType", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class SequenceToIteratorConverter extends StdConverter<Sequence<?>, Iterator<?>> {
    private final JavaType input;

    public SequenceToIteratorConverter(JavaType input) {
        Intrinsics.checkNotNullParameter(input, "input");
        this.input = input;
    }

    @Override // com.fasterxml.jackson.databind.util.StdConverter, com.fasterxml.jackson.databind.util.Converter
    public Iterator<?> convert(Sequence<?> value) {
        Intrinsics.checkNotNullParameter(value, "value");
        return value.iterator();
    }

    @Override // com.fasterxml.jackson.databind.util.StdConverter, com.fasterxml.jackson.databind.util.Converter
    public JavaType getInputType(TypeFactory typeFactory) {
        Intrinsics.checkNotNullParameter(typeFactory, "typeFactory");
        return this.input;
    }

    @Override // com.fasterxml.jackson.databind.util.StdConverter, com.fasterxml.jackson.databind.util.Converter
    public JavaType getOutputType(TypeFactory typeFactory) {
        Intrinsics.checkNotNullParameter(typeFactory, "typeFactory");
        JavaType javaTypeContainedType = this.input.containedType(0);
        CollectionLikeType collectionLikeTypeConstructCollectionLikeType = javaTypeContainedType != null ? typeFactory.constructCollectionLikeType(Iterator.class, javaTypeContainedType) : null;
        if (collectionLikeTypeConstructCollectionLikeType != null) {
            return collectionLikeTypeConstructCollectionLikeType;
        }
        JavaType javaTypeConstructType = typeFactory.constructType(Iterator.class);
        Intrinsics.checkNotNullExpressionValue(javaTypeConstructType, "typeFactory.constructType(Iterator::class.java)");
        return javaTypeConstructType;
    }
}
