package com.fasterxml.jackson.module.kotlin;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.databind.util.StdConverter;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.time.Duration;

/* JADX INFO: compiled from: Converters.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\bÀ\u0002\u0018\u00002\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0004J\u001d\u0010\u0005\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0002H\u0016ø\u0001\u0000ø\u0001\u0001¢\u0006\u0004\b\u0007\u0010\bø\u0001\u0000\u0082\u0002\u000b\n\u0002\b\u0019\n\u0005\b¡\u001e0\u0001¨\u0006\t"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/KotlinToJavaDurationConverter;", "Lcom/fasterxml/jackson/databind/util/StdConverter;", "Lkotlin/time/Duration;", "Ljava/time/Duration;", "()V", "convert", "value", "convert-LRDsOJo", "(J)Ljava/time/Duration;", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class KotlinToJavaDurationConverter extends StdConverter<Duration, java.time.Duration> {
    public static final KotlinToJavaDurationConverter INSTANCE = new KotlinToJavaDurationConverter();

    private KotlinToJavaDurationConverter() {
    }

    @Override // com.fasterxml.jackson.databind.util.StdConverter, com.fasterxml.jackson.databind.util.Converter
    public /* bridge */ /* synthetic */ Object convert(Object obj) {
        return m51convertLRDsOJo(((Duration) obj).getRawValue());
    }

    /* JADX INFO: renamed from: convert-LRDsOJo, reason: not valid java name */
    public java.time.Duration m51convertLRDsOJo(long value) {
        java.time.Duration durationOfSeconds = java.time.Duration.ofSeconds(Duration.m1524getInWholeSecondsimpl(value), Duration.m1526getNanosecondsComponentimpl(value));
        Intrinsics.checkNotNullExpressionValue(durationOfSeconds, "toJavaDuration-LRDsOJo");
        return durationOfSeconds;
    }
}
