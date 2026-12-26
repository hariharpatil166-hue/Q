package com.fasterxml.jackson.module.kotlin;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.databind.introspect.AnnotatedConstructor;
import com.fasterxml.jackson.databind.introspect.AnnotatedMember;
import com.fasterxml.jackson.databind.introspect.AnnotatedMethod;
import com.fasterxml.jackson.databind.introspect.AnnotatedWithParams;
import com.fasterxml.jackson.databind.util.LRUMap;
import java.io.Serializable;
import java.lang.reflect.Constructor;
import java.lang.reflect.Executable;
import java.lang.reflect.Method;
import java.util.Collection;
import java.util.Iterator;
import java.util.Optional;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.JvmClassMappingKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.reflect.KClass;
import kotlin.reflect.KClassifier;
import kotlin.reflect.KFunction;
import kotlin.reflect.KProperty1;
import kotlin.reflect.KType;
import kotlin.reflect.full.KClasses;
import kotlin.reflect.jvm.ReflectJvmMapping;

/* JADX INFO: compiled from: ReflectionCache.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000v\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0000\u0018\u0000 ,2\u00020\u0001:\u0002+,B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\"\u0010\u001b\u001a\u00020\b2\u0006\u0010\u001c\u001a\u00020\u00072\u0012\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\b0\u001eJ\u0014\u0010\u001f\u001a\b\u0012\u0002\b\u0003\u0018\u00010\u00162\u0006\u0010 \u001a\u00020\u0019J&\u0010!\u001a\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030\u00172\n\u0010\"\u001a\u0006\u0012\u0002\b\u00030#2\n\u0010$\u001a\u0006\u0012\u0002\b\u00030\u0016J+\u0010\u0010\u001a\u0004\u0018\u00010\b2\u0006\u0010\u001c\u001a\u00020\u00112\u0014\u0010\u001d\u001a\u0010\u0012\u0004\u0012\u00020\u0011\u0012\u0006\u0012\u0004\u0018\u00010\b0\u001e¢\u0006\u0002\u0010%J\u001c\u0010&\u001a\n\u0012\u0004\u0012\u00020\u000b\u0018\u00010\f2\f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u000b0\nJ\u0014\u0010&\u001a\b\u0012\u0002\b\u0003\u0018\u00010\f2\u0006\u0010\u001c\u001a\u00020\u0014J\u0014\u0010'\u001a\b\u0012\u0002\b\u0003\u0018\u00010\u000f2\u0006\u0010(\u001a\u00020)J\u0012\u0010*\u001a\b\u0012\u0002\b\u0003\u0018\u00010\u0016*\u00020\u0019H\u0002R\u001a\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\b0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\t\u001a\u001a\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000b0\n\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000b0\f0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u001e\u0010\r\u001a\u0012\u0012\u0004\u0012\u00020\u000e\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u000f0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0011\u0012\u0006\u0012\u0004\u0018\u00010\u00120\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u001e\u0010\u0013\u001a\u0012\u0012\u0004\u0012\u00020\u0014\u0012\b\u0012\u0006\u0012\u0002\b\u00030\f0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\u0015\u001a\u001a\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u0016\u0012\f\u0012\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030\u00170\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R$\u0010\u0018\u001a\u0018\u0012\u0004\u0012\u00020\u0019\u0012\u000e\u0012\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u00160\u001a0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006-"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;", "Ljava/io/Serializable;", "reflectionCacheSize", "", "(I)V", "javaConstructorIsCreatorAnnotated", "Lcom/fasterxml/jackson/databind/util/LRUMap;", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedConstructor;", "", "javaConstructorToKotlin", "Ljava/lang/reflect/Constructor;", "", "Lkotlin/reflect/KFunction;", "javaExecutableToValueCreator", "Ljava/lang/reflect/Executable;", "Lcom/fasterxml/jackson/module/kotlin/ValueCreator;", "javaMemberIsRequired", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedMember;", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState;", "javaMethodToKotlin", "Ljava/lang/reflect/Method;", "valueClassBoxConverterCache", "Lkotlin/reflect/KClass;", "Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;", "valueClassReturnTypeCache", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedMethod;", "Ljava/util/Optional;", "checkConstructorIsCreatorAnnotated", "key", "calc", "Lkotlin/Function1;", "findValueClassReturnType", "getter", "getValueClassBoxConverter", "unboxedClass", "Ljava/lang/Class;", "valueClass", "(Lcom/fasterxml/jackson/databind/introspect/AnnotatedMember;Lkotlin/jvm/functions/Function1;)Ljava/lang/Boolean;", "kotlinFromJava", "valueCreatorFromJava", "_withArgsCreator", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedWithParams;", "getValueClassReturnType", "BooleanTriState", "Companion", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class ReflectionCache implements Serializable {
    private static final long serialVersionUID = 1;
    private final LRUMap<AnnotatedConstructor, Boolean> javaConstructorIsCreatorAnnotated;
    private final LRUMap<Constructor<Object>, KFunction<Object>> javaConstructorToKotlin;
    private final LRUMap<Executable, ValueCreator<?>> javaExecutableToValueCreator;
    private final LRUMap<AnnotatedMember, BooleanTriState> javaMemberIsRequired;
    private final LRUMap<Method, KFunction<?>> javaMethodToKotlin;
    private final LRUMap<KClass<?>, ValueClassBoxConverter<?, ?>> valueClassBoxConverterCache;
    private final LRUMap<AnnotatedMethod, Optional<KClass<?>>> valueClassReturnTypeCache;

    public ReflectionCache(int i) {
        this.javaConstructorToKotlin = new LRUMap<>(i, i);
        this.javaMethodToKotlin = new LRUMap<>(i, i);
        this.javaExecutableToValueCreator = new LRUMap<>(i, i);
        this.javaConstructorIsCreatorAnnotated = new LRUMap<>(i, i);
        this.javaMemberIsRequired = new LRUMap<>(i, i);
        this.valueClassReturnTypeCache = new LRUMap<>(0, i);
        this.valueClassBoxConverterCache = new LRUMap<>(0, i);
    }

    /* JADX INFO: compiled from: ReflectionCache.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b6\u0018\u0000 \b2\u00020\u0001:\u0004\b\t\n\u000bB\u0011\b\u0004\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\u0007\u001a\u0004\b\u0005\u0010\u0006\u0082\u0001\u0003\f\r\u000e¨\u0006\u000f"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState;", "", "value", "", "(Ljava/lang/Boolean;)V", "getValue", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "Companion", "Empty", "False", "True", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$True;", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$False;", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$Empty;", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static abstract class BooleanTriState {
        private final Boolean value;

        /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
        public static final Companion INSTANCE = new Companion(null);
        private static final True TRUE = new True();
        private static final False FALSE = new False();
        private static final Empty EMPTY = new Empty();

        public /* synthetic */ BooleanTriState(Boolean bool, DefaultConstructorMarker defaultConstructorMarker) {
            this(bool);
        }

        /* JADX INFO: compiled from: ReflectionCache.kt */
        @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0003"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$True;", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState;", "()V", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
        public static final class True extends BooleanTriState {
            public True() {
                super(true, null);
            }
        }

        private BooleanTriState(Boolean bool) {
            this.value = bool;
        }

        public final Boolean getValue() {
            return this.value;
        }

        /* JADX INFO: compiled from: ReflectionCache.kt */
        @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0003"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$False;", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState;", "()V", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
        public static final class False extends BooleanTriState {
            public False() {
                super(false, null);
            }
        }

        /* JADX INFO: compiled from: ReflectionCache.kt */
        @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0003"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$Empty;", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState;", "()V", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
        public static final class Empty extends BooleanTriState {
            /* JADX WARN: Multi-variable type inference failed */
            public Empty() {
                super(null, 0 == true ? 1 : 0);
            }
        }

        /* JADX INFO: compiled from: ReflectionCache.kt */
        @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0015\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\f¢\u0006\u0002\u0010\rR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$Companion;", "", "()V", "EMPTY", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$Empty;", "FALSE", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$False;", "TRUE", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState$True;", "fromBoolean", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState;", "value", "", "(Ljava/lang/Boolean;)Lcom/fasterxml/jackson/module/kotlin/ReflectionCache$BooleanTriState;", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
        public static final class Companion {
            public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
                this();
            }

            private Companion() {
            }

            public final BooleanTriState fromBoolean(Boolean value) {
                if (value == null) {
                    return BooleanTriState.EMPTY;
                }
                if (Intrinsics.areEqual((Object) value, (Object) true)) {
                    return BooleanTriState.TRUE;
                }
                if (Intrinsics.areEqual((Object) value, (Object) false)) {
                    return BooleanTriState.FALSE;
                }
                throw new NoWhenBranchMatchedException();
            }
        }
    }

    public final KFunction<Object> kotlinFromJava(Constructor<Object> key) {
        Intrinsics.checkNotNullParameter(key, "key");
        KFunction<Object> kFunction = this.javaConstructorToKotlin.get(key);
        if (kFunction != null) {
            return kFunction;
        }
        KFunction<Object> kotlinFunction = ReflectJvmMapping.getKotlinFunction(key);
        if (kotlinFunction == null) {
            return null;
        }
        KFunction<Object> kFunctionPutIfAbsent = this.javaConstructorToKotlin.putIfAbsent(key, kotlinFunction);
        if (kFunctionPutIfAbsent == null) {
            return kotlinFunction;
        }
        Intrinsics.checkNotNullExpressionValue(kFunctionPutIfAbsent, "javaConstructorToKotlin.putIfAbsent(key, it) ?: it");
        return kFunctionPutIfAbsent;
    }

    public final KFunction<?> kotlinFromJava(Method key) {
        Intrinsics.checkNotNullParameter(key, "key");
        KFunction<?> kFunction = this.javaMethodToKotlin.get(key);
        if (kFunction != null) {
            return kFunction;
        }
        KFunction<?> kotlinFunction = ReflectJvmMapping.getKotlinFunction(key);
        if (kotlinFunction == null) {
            return null;
        }
        KFunction<?> kFunctionPutIfAbsent = this.javaMethodToKotlin.putIfAbsent(key, kotlinFunction);
        if (kFunctionPutIfAbsent == null) {
            return kotlinFunction;
        }
        Intrinsics.checkNotNullExpressionValue(kFunctionPutIfAbsent, "javaMethodToKotlin.putIfAbsent(key, it) ?: it");
        return kFunctionPutIfAbsent;
    }

    public final ValueCreator<?> valueCreatorFromJava(AnnotatedWithParams _withArgsCreator) throws IllegalAccessException {
        MethodValueCreator methodValueCreator;
        ValueCreator<?> valueCreatorPutIfAbsent;
        Intrinsics.checkNotNullParameter(_withArgsCreator, "_withArgsCreator");
        if (_withArgsCreator instanceof AnnotatedConstructor) {
            Constructor<?> annotated = ((AnnotatedConstructor) _withArgsCreator).getAnnotated();
            if (annotated == null) {
                throw new NullPointerException("null cannot be cast to non-null type java.lang.reflect.Constructor<kotlin.Any>");
            }
            methodValueCreator = this.javaExecutableToValueCreator.get(annotated);
            if (methodValueCreator == null) {
                KFunction<Object> kFunctionKotlinFromJava = kotlinFromJava(annotated);
                if (kFunctionKotlinFromJava == null) {
                    return null;
                }
                ConstructorValueCreator constructorValueCreator = new ConstructorValueCreator(kFunctionKotlinFromJava);
                valueCreatorPutIfAbsent = this.javaExecutableToValueCreator.putIfAbsent(annotated, constructorValueCreator);
                if (valueCreatorPutIfAbsent == null) {
                    return constructorValueCreator;
                }
                Intrinsics.checkNotNullExpressionValue(valueCreatorPutIfAbsent, "javaExecutableToValueCre…structor, value) ?: value");
                return valueCreatorPutIfAbsent;
            }
            return methodValueCreator;
        }
        if (_withArgsCreator instanceof AnnotatedMethod) {
            Method method = ((AnnotatedMethod) _withArgsCreator).getAnnotated();
            methodValueCreator = this.javaExecutableToValueCreator.get(method);
            if (methodValueCreator == null) {
                Intrinsics.checkNotNullExpressionValue(method, "method");
                KFunction<?> kFunctionKotlinFromJava2 = kotlinFromJava(method);
                if (kFunctionKotlinFromJava2 == null) {
                    return null;
                }
                MethodValueCreator methodValueCreatorOf = MethodValueCreator.INSTANCE.of(kFunctionKotlinFromJava2);
                valueCreatorPutIfAbsent = this.javaExecutableToValueCreator.putIfAbsent(method, methodValueCreatorOf);
                if (valueCreatorPutIfAbsent == null) {
                    methodValueCreator = methodValueCreatorOf;
                }
                return valueCreatorPutIfAbsent;
            }
            return methodValueCreator;
        }
        throw new IllegalStateException("Expected a constructor or method to create a Kotlin object, instead found " + _withArgsCreator.getAnnotated().getClass().getName());
    }

    public final boolean checkConstructorIsCreatorAnnotated(AnnotatedConstructor key, Function1<? super AnnotatedConstructor, Boolean> calc) {
        Intrinsics.checkNotNullParameter(key, "key");
        Intrinsics.checkNotNullParameter(calc, "calc");
        Boolean bool = this.javaConstructorIsCreatorAnnotated.get(key);
        if (bool != null) {
            return bool.booleanValue();
        }
        boolean zBooleanValue = calc.invoke(key).booleanValue();
        Boolean boolPutIfAbsent = this.javaConstructorIsCreatorAnnotated.putIfAbsent(key, Boolean.valueOf(zBooleanValue));
        if (boolPutIfAbsent == null) {
            return zBooleanValue;
        }
        Intrinsics.checkNotNullExpressionValue(boolPutIfAbsent, "javaConstructorIsCreator…utIfAbsent(key, it) ?: it");
        return boolPutIfAbsent.booleanValue();
    }

    public final Boolean javaMemberIsRequired(AnnotatedMember key, Function1<? super AnnotatedMember, Boolean> calc) {
        Boolean value;
        Boolean value2;
        Intrinsics.checkNotNullParameter(key, "key");
        Intrinsics.checkNotNullParameter(calc, "calc");
        BooleanTriState booleanTriState = this.javaMemberIsRequired.get(key);
        if (booleanTriState != null && (value2 = booleanTriState.getValue()) != null) {
            return value2;
        }
        Boolean boolInvoke = calc.invoke(key);
        BooleanTriState booleanTriStatePutIfAbsent = this.javaMemberIsRequired.putIfAbsent(key, BooleanTriState.INSTANCE.fromBoolean(boolInvoke));
        return (booleanTriStatePutIfAbsent == null || (value = booleanTriStatePutIfAbsent.getValue()) == null) ? boolInvoke : value;
    }

    private final KClass<?> getValueClassReturnType(AnnotatedMethod annotatedMethod) {
        Object objM161constructorimpl;
        KProperty1 kProperty1;
        Object objM161constructorimpl2;
        KType returnType;
        Object next;
        Method getter = annotatedMethod.getMember();
        Class<?> returnType2 = getter.getReturnType();
        Intrinsics.checkNotNullExpressionValue(returnType2, "this.returnType");
        if (ExtensionsKt.isUnboxableValueClass(returnType2)) {
            return null;
        }
        Class<?> declaringClass = getter.getDeclaringClass();
        Intrinsics.checkNotNullExpressionValue(declaringClass, "getter.declaringClass");
        KClass kotlinClass = JvmClassMappingKt.getKotlinClass(declaringClass);
        try {
            Result.Companion companion = Result.INSTANCE;
            objM161constructorimpl = Result.m161constructorimpl(KClasses.getMemberProperties(kotlinClass));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM161constructorimpl = Result.m161constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m167isFailureimpl(objM161constructorimpl)) {
            objM161constructorimpl = null;
        }
        Collection collection = (Collection) objM161constructorimpl;
        if (collection != null) {
            Iterator it = collection.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(ReflectJvmMapping.getJavaGetter((KProperty1) next), getter));
            kProperty1 = (KProperty1) next;
        } else {
            kProperty1 = null;
        }
        if (kProperty1 == null || (returnType = kProperty1.getReturnType()) == null) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                Intrinsics.checkNotNullExpressionValue(getter, "getter");
                objM161constructorimpl2 = Result.m161constructorimpl(ReflectJvmMapping.getKotlinFunction(getter));
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                objM161constructorimpl2 = Result.m161constructorimpl(ResultKt.createFailure(th2));
            }
            if (Result.m167isFailureimpl(objM161constructorimpl2)) {
                objM161constructorimpl2 = null;
            }
            KFunction kFunction = (KFunction) objM161constructorimpl2;
            returnType = kFunction != null ? kFunction.getReturnType() : null;
        }
        KClassifier classifier = returnType != null ? returnType.getClassifier() : null;
        KClass<?> kClass = classifier instanceof KClass ? (KClass) classifier : null;
        if (kClass != null && kClass.isValue()) {
            return kClass;
        }
        return null;
    }

    public final KClass<?> findValueClassReturnType(AnnotatedMethod getter) {
        Intrinsics.checkNotNullParameter(getter, "getter");
        Optional<KClass<?>> optionalOfNullable = this.valueClassReturnTypeCache.get(getter);
        if (optionalOfNullable == null) {
            optionalOfNullable = Optional.ofNullable(getValueClassReturnType(getter));
            Intrinsics.checkNotNullExpressionValue(optionalOfNullable, "ofNullable(getter.getValueClassReturnType())");
            Optional<KClass<?>> optionalPutIfAbsent = this.valueClassReturnTypeCache.putIfAbsent(getter, optionalOfNullable);
            if (optionalPutIfAbsent != null) {
                optionalOfNullable = optionalPutIfAbsent;
            }
        }
        return optionalOfNullable.orElse(null);
    }

    public final ValueClassBoxConverter<?, ?> getValueClassBoxConverter(Class<?> unboxedClass, KClass<?> valueClass) {
        Intrinsics.checkNotNullParameter(unboxedClass, "unboxedClass");
        Intrinsics.checkNotNullParameter(valueClass, "valueClass");
        ValueClassBoxConverter<?, ?> valueClassBoxConverter = this.valueClassBoxConverterCache.get(valueClass);
        if (valueClassBoxConverter != null) {
            return valueClassBoxConverter;
        }
        ValueClassBoxConverter<?, ?> valueClassBoxConverter2 = new ValueClassBoxConverter<>(unboxedClass, valueClass);
        ValueClassBoxConverter<?, ?> valueClassBoxConverterPutIfAbsent = this.valueClassBoxConverterCache.putIfAbsent(valueClass, valueClassBoxConverter2);
        if (valueClassBoxConverterPutIfAbsent == null) {
            return valueClassBoxConverter2;
        }
        Intrinsics.checkNotNullExpressionValue(valueClassBoxConverterPutIfAbsent, "valueClassBoxConverterCa…lueClass, value) ?: value");
        return valueClassBoxConverterPutIfAbsent;
    }
}
