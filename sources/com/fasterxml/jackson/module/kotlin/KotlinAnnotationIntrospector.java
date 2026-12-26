package com.fasterxml.jackson.module.kotlin;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JavaType;
import com.fasterxml.jackson.databind.JsonSerializer;
import com.fasterxml.jackson.databind.Module;
import com.fasterxml.jackson.databind.cfg.MapperConfig;
import com.fasterxml.jackson.databind.introspect.Annotated;
import com.fasterxml.jackson.databind.introspect.AnnotatedClass;
import com.fasterxml.jackson.databind.introspect.AnnotatedField;
import com.fasterxml.jackson.databind.introspect.AnnotatedMember;
import com.fasterxml.jackson.databind.introspect.AnnotatedMethod;
import com.fasterxml.jackson.databind.introspect.AnnotatedParameter;
import com.fasterxml.jackson.databind.introspect.NopAnnotationIntrospector;
import com.fasterxml.jackson.databind.jsontype.NamedType;
import com.fasterxml.jackson.databind.ser.std.StdDelegatingSerializer;
import com.fasterxml.jackson.databind.util.Converter;
import com.fasterxml.jackson.databind.util.StdConverter;
import java.lang.annotation.Annotation;
import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.JvmClassMappingKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.reflect.KClass;
import kotlin.reflect.KFunction;
import kotlin.reflect.KMutableProperty1;
import kotlin.reflect.KParameter;
import kotlin.reflect.KProperty;
import kotlin.reflect.KProperty1;
import kotlin.reflect.KType;
import kotlin.reflect.full.KCallables;
import kotlin.reflect.full.KClasses;
import kotlin.reflect.full.KClassifiers;
import kotlin.reflect.jvm.ReflectJvmMapping;
import kotlin.sequences.Sequence;
import kotlin.time.Duration;

/* JADX INFO: compiled from: KotlinAnnotationIntrospector.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000¨\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0000\u0018\u0000 C2\u00020\u0001:\u0001CB5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\u0007\u0012\u0006\u0010\n\u001a\u00020\u0007¢\u0006\u0002\u0010\u000bJ\u001e\u0010\f\u001a\u0004\u0018\u00010\r2\n\u0010\u000e\u001a\u0006\u0012\u0002\b\u00030\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0012\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0016\u0010\u0014\u001a\b\u0012\u0002\b\u0003\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u0011H\u0016J\u001a\u0010\u0017\u001a\f\u0012\u0002\b\u0003\u0012\u0002\b\u0003\u0018\u00010\u00182\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0018\u0010\u0019\u001a\n\u0012\u0004\u0012\u00020\u001b\u0018\u00010\u001a2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0017\u0010\u001c\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u001d\u001a\u00020\u001eH\u0016¢\u0006\u0002\u0010\u001fJ\"\u0010 \u001a\u0014\u0012\u0006\b\u0001\u0012\u00020\u0013\u0012\u0006\b\u0001\u0012\u00020\u0013\u0018\u00010!2\u0006\u0010\u0010\u001a\u00020\"H\u0002J#\u0010#\u001a\u0004\u0018\u00010\u00072\b\u0010$\u001a\u0004\u0018\u00010\u00072\b\u0010%\u001a\u0004\u0018\u00010\u0007H\u0002¢\u0006\u0002\u0010&J\u0012\u0010'\u001a\b\u0012\u0002\b\u0003\u0018\u00010(*\u00020)H\u0002J\u0013\u0010*\u001a\u0004\u0018\u00010\u0007*\u00020+H\u0002¢\u0006\u0002\u0010,J\u0013\u0010-\u001a\u0004\u0018\u00010\u0007*\u00020)H\u0002¢\u0006\u0002\u0010.J\u0013\u0010\u001c\u001a\u0004\u0018\u00010\u0007*\u00020/H\u0002¢\u0006\u0002\u00100J\u0013\u0010\u001c\u001a\u0004\u0018\u00010\u0007*\u00020)H\u0002¢\u0006\u0002\u0010.J\u0013\u0010\u001c\u001a\u0004\u0018\u00010\u0007*\u000201H\u0002¢\u0006\u0002\u00102J\u0018\u00103\u001a\u00020\u0007*\u0006\u0012\u0002\b\u0003042\u0006\u00105\u001a\u000206H\u0002J\u0010\u00107\u001a\u00020\u0007*\u0006\u0012\u0002\b\u000304H\u0002J\u0018\u00108\u001a\u00020\u0007*\u0006\u0012\u0002\b\u0003042\u0006\u00105\u001a\u000206H\u0002J\u0018\u00109\u001a\u00020\u0007*\u0006\u0012\u0002\b\u0003042\u0006\u00105\u001a\u000206H\u0002J\f\u0010:\u001a\u00020\u0007*\u00020;H\u0002J\u0013\u0010<\u001a\u0004\u0018\u00010\u0007*\u00020=H\u0002¢\u0006\u0002\u0010>J\u0013\u0010<\u001a\u0004\u0018\u00010\u0007*\u00020+H\u0002¢\u0006\u0002\u0010,J\u0014\u0010?\u001a\u00020\u0007*\n\u0012\u0002\b\u0003\u0012\u0002\b\u00030@H\u0002J\u0010\u0010A\u001a\u00020\u0007*\u0006\u0012\u0002\b\u000304H\u0002J\u0010\u0010B\u001a\u00020\u0007*\u0006\u0012\u0002\b\u00030(H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006D"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/KotlinAnnotationIntrospector;", "Lcom/fasterxml/jackson/databind/introspect/NopAnnotationIntrospector;", "context", "Lcom/fasterxml/jackson/databind/Module$SetupContext;", "cache", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;", "nullToEmptyCollection", "", "nullToEmptyMap", "nullIsSameAsDefault", "useJavaDurationConversion", "(Lcom/fasterxml/jackson/databind/Module$SetupContext;Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;ZZZZ)V", "findCreatorAnnotation", "Lcom/fasterxml/jackson/annotation/JsonCreator$Mode;", "config", "Lcom/fasterxml/jackson/databind/cfg/MapperConfig;", "a", "Lcom/fasterxml/jackson/databind/introspect/Annotated;", "findDeserializationConverter", "", "findNullSerializer", "Lcom/fasterxml/jackson/databind/JsonSerializer;", "am", "findSerializationConverter", "Lcom/fasterxml/jackson/databind/util/Converter;", "findSubtypes", "", "Lcom/fasterxml/jackson/databind/jsontype/NamedType;", "hasRequiredMarker", "m", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedMember;", "(Lcom/fasterxml/jackson/databind/introspect/AnnotatedMember;)Ljava/lang/Boolean;", "lookupKotlinTypeConverter", "Lcom/fasterxml/jackson/databind/util/StdConverter;", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedClass;", "requiredAnnotationOrNullability", "byAnnotation", "byNullability", "(Ljava/lang/Boolean;Ljava/lang/Boolean;)Ljava/lang/Boolean;", "findValueClassReturnType", "Lkotlin/reflect/KClass;", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedMethod;", "getRequiredMarkerFromAccessorLikeMethod", "Ljava/lang/reflect/Method;", "(Ljava/lang/reflect/Method;)Ljava/lang/Boolean;", "getRequiredMarkerFromCorrespondingAccessor", "(Lcom/fasterxml/jackson/databind/introspect/AnnotatedMethod;)Ljava/lang/Boolean;", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedField;", "(Lcom/fasterxml/jackson/databind/introspect/AnnotatedField;)Ljava/lang/Boolean;", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedParameter;", "(Lcom/fasterxml/jackson/databind/introspect/AnnotatedParameter;)Ljava/lang/Boolean;", "isConstructorParameterRequired", "Lkotlin/reflect/KFunction;", "index", "", "isGetterLike", "isMethodParameterRequired", "isParameterRequired", "isRequired", "Lkotlin/reflect/KType;", "isRequiredByAnnotation", "Ljava/lang/reflect/AccessibleObject;", "(Ljava/lang/reflect/AccessibleObject;)Ljava/lang/Boolean;", "isRequiredByNullability", "Lkotlin/reflect/KProperty1;", "isSetterLike", "requireRebox", "Companion", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class KotlinAnnotationIntrospector extends NopAnnotationIntrospector {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final Lazy<KType> UNIT_TYPE$delegate = LazyKt.lazy(new Function0<KType>() { // from class: com.fasterxml.jackson.module.kotlin.KotlinAnnotationIntrospector$Companion$UNIT_TYPE$2
        @Override // kotlin.jvm.functions.Function0
        public final KType invoke() {
            return KClassifiers.createType$default(Reflection.getOrCreateKotlinClass(Unit.class), null, false, null, 7, null);
        }
    });
    private final ReflectionCache cache;
    private final Module.SetupContext context;
    private final boolean nullIsSameAsDefault;
    private final boolean nullToEmptyCollection;
    private final boolean nullToEmptyMap;
    private final boolean useJavaDurationConversion;

    public KotlinAnnotationIntrospector(Module.SetupContext context, ReflectionCache cache, boolean z, boolean z2, boolean z3, boolean z4) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(cache, "cache");
        this.context = context;
        this.cache = cache;
        this.nullToEmptyCollection = z;
        this.nullToEmptyMap = z2;
        this.nullIsSameAsDefault = z3;
        this.useJavaDurationConversion = z4;
    }

    @Override // com.fasterxml.jackson.databind.AnnotationIntrospector
    public Boolean hasRequiredMarker(final AnnotatedMember m) {
        Intrinsics.checkNotNullParameter(m, "m");
        return this.cache.javaMemberIsRequired(m, new Function1<AnnotatedMember, Boolean>() { // from class: com.fasterxml.jackson.module.kotlin.KotlinAnnotationIntrospector$hasRequiredMarker$hasRequired$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public final Boolean invoke(AnnotatedMember it) {
                Intrinsics.checkNotNullParameter(it, "it");
                Boolean boolHasRequiredMarker = null;
                try {
                    if (this.this$0.nullToEmptyCollection && m.getType().isCollectionLikeType()) {
                        boolHasRequiredMarker = false;
                    } else if (this.this$0.nullToEmptyMap && m.getType().isMapLikeType()) {
                        boolHasRequiredMarker = false;
                    } else {
                        Class<?> declaringClass = m.getMember().getDeclaringClass();
                        Intrinsics.checkNotNullExpressionValue(declaringClass, "m.member.declaringClass");
                        if (KotlinModuleKt.isKotlinClass(declaringClass)) {
                            AnnotatedMember annotatedMember = m;
                            if (annotatedMember instanceof AnnotatedField) {
                                boolHasRequiredMarker = this.this$0.hasRequiredMarker((AnnotatedField) annotatedMember);
                            } else if (annotatedMember instanceof AnnotatedMethod) {
                                boolHasRequiredMarker = this.this$0.hasRequiredMarker((AnnotatedMethod) annotatedMember);
                            } else if (annotatedMember instanceof AnnotatedParameter) {
                                boolHasRequiredMarker = this.this$0.hasRequiredMarker((AnnotatedParameter) annotatedMember);
                            }
                        }
                    }
                } catch (UnsupportedOperationException unused) {
                }
                return boolHasRequiredMarker;
            }
        });
    }

    @Override // com.fasterxml.jackson.databind.AnnotationIntrospector
    public JsonCreator.Mode findCreatorAnnotation(MapperConfig<?> config, Annotated a) {
        Intrinsics.checkNotNullParameter(config, "config");
        Intrinsics.checkNotNullParameter(a, "a");
        return super.findCreatorAnnotation(config, a);
    }

    @Override // com.fasterxml.jackson.databind.AnnotationIntrospector
    public Converter<?, ?> findSerializationConverter(Annotated a) {
        ValueClassBoxConverter<?, ?> valueClassBoxConverter;
        Intrinsics.checkNotNullParameter(a, "a");
        Converter<?, ?> converter = null;
        if (a instanceof AnnotatedMethod) {
            AnnotatedMethod annotatedMethod = (AnnotatedMethod) a;
            KClass<?> kClassFindValueClassReturnType = findValueClassReturnType(annotatedMethod);
            if (kClassFindValueClassReturnType != null) {
                if (this.useJavaDurationConversion && Intrinsics.areEqual(kClassFindValueClassReturnType, Reflection.getOrCreateKotlinClass(Duration.class))) {
                    if (Intrinsics.areEqual(annotatedMethod.getRawReturnType(), Duration.class)) {
                        valueClassBoxConverter = KotlinToJavaDurationConverter.INSTANCE;
                    } else {
                        valueClassBoxConverter = KotlinDurationValueToJavaDurationConverter.INSTANCE;
                    }
                } else {
                    ReflectionCache reflectionCache = this.cache;
                    Class<?> rawReturnType = annotatedMethod.getRawReturnType();
                    Intrinsics.checkNotNullExpressionValue(rawReturnType, "a.rawReturnType");
                    valueClassBoxConverter = reflectionCache.getValueClassBoxConverter(rawReturnType, kClassFindValueClassReturnType);
                }
                converter = valueClassBoxConverter;
            }
            return converter;
        }
        if (a instanceof AnnotatedClass) {
            return lookupKotlinTypeConverter((AnnotatedClass) a);
        }
        return null;
    }

    private final StdConverter<? extends Object, ? extends Object> lookupKotlinTypeConverter(AnnotatedClass a) {
        if (Sequence.class.isAssignableFrom(a.getRawType())) {
            JavaType type = a.getType();
            Intrinsics.checkNotNullExpressionValue(type, "a.type");
            return new SequenceToIteratorConverter(type);
        }
        if (Intrinsics.areEqual(Duration.class, a.getRawType())) {
            return this.useJavaDurationConversion ? KotlinToJavaDurationConverter.INSTANCE : null;
        }
        return null;
    }

    private final boolean requireRebox(KClass<?> kClass) {
        for (KProperty1 kProperty1 : KClasses.getMemberProperties(kClass)) {
            if (ReflectJvmMapping.getJavaField(kProperty1) != null) {
                return kProperty1.getReturnType().isMarkedNullable();
            }
        }
        throw new NoSuchElementException("Collection contains no element matching the predicate.");
    }

    @Override // com.fasterxml.jackson.databind.AnnotationIntrospector
    public JsonSerializer<?> findNullSerializer(Annotated am) {
        KClass<?> kClassFindValueClassReturnType;
        Intrinsics.checkNotNullParameter(am, "am");
        StdDelegatingSerializer delegatingSerializer = null;
        AnnotatedMethod annotatedMethod = am instanceof AnnotatedMethod ? (AnnotatedMethod) am : null;
        if (annotatedMethod != null && (kClassFindValueClassReturnType = findValueClassReturnType(annotatedMethod)) != null) {
            if (!requireRebox(kClassFindValueClassReturnType)) {
                kClassFindValueClassReturnType = null;
            }
            if (kClassFindValueClassReturnType != null) {
                ReflectionCache reflectionCache = this.cache;
                Class<?> rawReturnType = ((AnnotatedMethod) am).getRawReturnType();
                Intrinsics.checkNotNullExpressionValue(rawReturnType, "am.rawReturnType");
                delegatingSerializer = reflectionCache.getValueClassBoxConverter(rawReturnType, kClassFindValueClassReturnType).getDelegatingSerializer();
            }
        }
        return delegatingSerializer;
    }

    @Override // com.fasterxml.jackson.databind.AnnotationIntrospector
    public Object findDeserializationConverter(Annotated a) {
        KFunction<Object> kFunctionKotlinFromJava;
        Intrinsics.checkNotNullParameter(a, "a");
        if (!this.useJavaDurationConversion) {
            return null;
        }
        AnnotatedParameter annotatedParameter = a instanceof AnnotatedParameter ? (AnnotatedParameter) a : null;
        if (annotatedParameter == null) {
            return null;
        }
        Member member = annotatedParameter.getOwner().getMember();
        if (member instanceof Constructor) {
            kFunctionKotlinFromJava = this.cache.kotlinFromJava((Constructor<Object>) member);
        } else {
            kFunctionKotlinFromJava = member instanceof Method ? this.cache.kotlinFromJava((Method) member) : null;
        }
        if (kFunctionKotlinFromJava == null) {
            return null;
        }
        if (Intrinsics.areEqual(KCallables.getValueParameters(kFunctionKotlinFromJava).get(((AnnotatedParameter) a).getIndex()).getType().getClassifier(), Reflection.getOrCreateKotlinClass(Duration.class))) {
            return JavaToKotlinDurationConverter.INSTANCE;
        }
        return null;
    }

    @Override // com.fasterxml.jackson.databind.AnnotationIntrospector
    public List<NamedType> findSubtypes(Annotated a) {
        Intrinsics.checkNotNullParameter(a, "a");
        Class<?> it = a.getRawType();
        Intrinsics.checkNotNullExpressionValue(it, "it");
        if (!KotlinModuleKt.isKotlinClass(it)) {
            it = null;
        }
        if (it == null) {
            return null;
        }
        List sealedSubclasses = JvmClassMappingKt.getKotlinClass(it).getSealedSubclasses();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(sealedSubclasses, 10));
        Iterator it2 = sealedSubclasses.iterator();
        while (it2.hasNext()) {
            arrayList.add(new NamedType(JvmClassMappingKt.getJavaClass((KClass) it2.next())));
        }
        List<NamedType> mutableList = CollectionsKt.toMutableList((Collection) arrayList);
        return mutableList.isEmpty() ? null : mutableList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Boolean hasRequiredMarker(AnnotatedField annotatedField) {
        KType returnType;
        Member member = annotatedField.getMember();
        if (member == null) {
            throw new NullPointerException("null cannot be cast to non-null type java.lang.reflect.Field");
        }
        Boolean boolIsRequiredByAnnotation = isRequiredByAnnotation((Field) member);
        Member member2 = annotatedField.getMember();
        if (member2 == null) {
            throw new NullPointerException("null cannot be cast to non-null type java.lang.reflect.Field");
        }
        KProperty<?> kotlinProperty = ReflectJvmMapping.getKotlinProperty((Field) member2);
        return requiredAnnotationOrNullability(boolIsRequiredByAnnotation, (kotlinProperty == null || (returnType = kotlinProperty.getReturnType()) == null) ? null : Boolean.valueOf(isRequired(returnType)));
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0024  */
    /* JADX WARN: Code duplicated, block: B:17:? A[RETURN, SYNTHETIC] */
    private final Boolean isRequiredByAnnotation(AccessibleObject accessibleObject) {
        Annotation[] annotations = accessibleObject.getAnnotations();
        if (annotations == null) {
            return null;
        }
        for (Annotation annotation : annotations) {
            if (Intrinsics.areEqual(JvmClassMappingKt.getAnnotationClass(annotation), Reflection.getOrCreateKotlinClass(JsonProperty.class))) {
                if (annotation != null) {
                    return Boolean.valueOf(((JsonProperty) annotation).required());
                }
                return null;
            }
        }
        annotation = null;
        if (annotation != null) {
            return Boolean.valueOf(((JsonProperty) annotation).required());
        }
        return null;
    }

    private final Boolean requiredAnnotationOrNullability(Boolean byAnnotation, Boolean byNullability) {
        if (byAnnotation == null || byNullability == null) {
            return byNullability != null ? byNullability : byAnnotation;
        }
        return Boolean.valueOf(byAnnotation.booleanValue() || byNullability.booleanValue());
    }

    private final Boolean isRequiredByAnnotation(Method method) {
        Annotation annotation;
        Annotation[] annotations = method.getAnnotations();
        Intrinsics.checkNotNullExpressionValue(annotations, "this.annotations");
        Annotation[] annotationArr = annotations;
        int length = annotationArr.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                annotation = null;
                break;
            }
            annotation = annotationArr[i];
            if (Intrinsics.areEqual(JvmClassMappingKt.getJavaClass(JvmClassMappingKt.getAnnotationClass(annotation)), JsonProperty.class)) {
                break;
            }
            i++;
        }
        JsonProperty jsonProperty = annotation instanceof JsonProperty ? (JsonProperty) annotation : null;
        if (jsonProperty != null) {
            return Boolean.valueOf(jsonProperty.required());
        }
        return null;
    }

    private final boolean isRequiredByNullability(KProperty1<?, ?> kProperty1) {
        return isRequired(kProperty1.getReturnType());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Boolean hasRequiredMarker(AnnotatedMethod annotatedMethod) {
        Boolean requiredMarkerFromCorrespondingAccessor = getRequiredMarkerFromCorrespondingAccessor(annotatedMethod);
        if (requiredMarkerFromCorrespondingAccessor != null) {
            return requiredMarkerFromCorrespondingAccessor;
        }
        Method member = annotatedMethod.getMember();
        Intrinsics.checkNotNullExpressionValue(member, "this.member");
        return getRequiredMarkerFromAccessorLikeMethod(member);
    }

    private final Boolean getRequiredMarkerFromCorrespondingAccessor(AnnotatedMethod annotatedMethod) {
        KProperty1<?, ?> kProperty1;
        KMutableProperty1 kMutableProperty1;
        Class<?> declaringClass = annotatedMethod.getMember().getDeclaringClass();
        Intrinsics.checkNotNullExpressionValue(declaringClass, "member.declaringClass");
        Iterator it = KClasses.getDeclaredMemberProperties(JvmClassMappingKt.getKotlinClass(declaringClass)).iterator();
        do {
            if (!it.hasNext()) {
                return null;
            }
            kProperty1 = (KProperty1) it.next();
            if (Intrinsics.areEqual(ReflectJvmMapping.getJavaGetter(kProperty1), annotatedMethod.getMember())) {
                break;
            }
            kMutableProperty1 = kProperty1 instanceof KMutableProperty1 ? (KMutableProperty1) kProperty1 : null;
        } while (!Intrinsics.areEqual(kMutableProperty1 != null ? ReflectJvmMapping.getJavaSetter(kMutableProperty1) : null, annotatedMethod.getMember()));
        Method member = annotatedMethod.getMember();
        Intrinsics.checkNotNullExpressionValue(member, "this.member");
        return requiredAnnotationOrNullability(isRequiredByAnnotation(member), Boolean.valueOf(isRequiredByNullability(kProperty1)));
    }

    private final Boolean getRequiredMarkerFromAccessorLikeMethod(Method method) {
        KFunction<?> kotlinFunction = ReflectJvmMapping.getKotlinFunction(method);
        if (kotlinFunction != null) {
            Boolean boolIsRequiredByAnnotation = isRequiredByAnnotation(method);
            if (isGetterLike(kotlinFunction)) {
                return requiredAnnotationOrNullability(boolIsRequiredByAnnotation, Boolean.valueOf(isRequired(kotlinFunction.getReturnType())));
            }
            if (isSetterLike(kotlinFunction)) {
                return requiredAnnotationOrNullability(boolIsRequiredByAnnotation, Boolean.valueOf(isMethodParameterRequired(kotlinFunction, 0)));
            }
            return null;
        }
        return null;
    }

    private final boolean isGetterLike(KFunction<?> kFunction) {
        return kFunction.getParameters().size() == 1;
    }

    private final boolean isSetterLike(KFunction<?> kFunction) {
        return kFunction.getParameters().size() == 2 && Intrinsics.areEqual(kFunction.getReturnType(), INSTANCE.getUNIT_TYPE());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Boolean hasRequiredMarker(AnnotatedParameter annotatedParameter) {
        Member member = annotatedParameter.getMember();
        JsonProperty jsonProperty = (JsonProperty) annotatedParameter.getAnnotation(JsonProperty.class);
        Boolean boolValueOf = null;
        Boolean boolValueOf2 = jsonProperty != null ? Boolean.valueOf(jsonProperty.required()) : null;
        if (member instanceof Constructor) {
            Intrinsics.checkNotNullExpressionValue(member, "member");
            KFunction<?> kotlinFunction = ReflectJvmMapping.getKotlinFunction((Constructor) member);
            if (kotlinFunction != null) {
                boolValueOf = Boolean.valueOf(isConstructorParameterRequired(kotlinFunction, annotatedParameter.getIndex()));
            }
        } else if (member instanceof Method) {
            Intrinsics.checkNotNullExpressionValue(member, "member");
            KFunction<?> kotlinFunction2 = ReflectJvmMapping.getKotlinFunction((Method) member);
            if (kotlinFunction2 != null) {
                boolValueOf = Boolean.valueOf(isMethodParameterRequired(kotlinFunction2, annotatedParameter.getIndex()));
            }
        }
        return requiredAnnotationOrNullability(boolValueOf2, boolValueOf);
    }

    private final KClass<?> findValueClassReturnType(AnnotatedMethod annotatedMethod) {
        return this.cache.findValueClassReturnType(annotatedMethod);
    }

    private final boolean isConstructorParameterRequired(KFunction<?> kFunction, int i) {
        return isParameterRequired(kFunction, i);
    }

    private final boolean isMethodParameterRequired(KFunction<?> kFunction, int i) {
        return isParameterRequired(kFunction, i + 1);
    }

    private final boolean isParameterRequired(KFunction<?> kFunction, int i) {
        KParameter kParameter = kFunction.getParameters().get(i);
        KType type = kParameter.getType();
        Type javaType = ReflectJvmMapping.getJavaType(type);
        boolean zIsPrimitive = javaType instanceof Class ? ((Class) javaType).isPrimitive() : false;
        if (type.isMarkedNullable() || kParameter.isOptional()) {
            return false;
        }
        return !zIsPrimitive || this.context.isEnabled(DeserializationFeature.FAIL_ON_NULL_FOR_PRIMITIVES);
    }

    private final boolean isRequired(KType kType) {
        return !kType.isMarkedNullable();
    }

    /* JADX INFO: compiled from: KotlinAnnotationIntrospector.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u001b\u0010\u0003\u001a\u00020\u00048FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u0007\u0010\b\u001a\u0004\b\u0005\u0010\u0006¨\u0006\t"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/KotlinAnnotationIntrospector$Companion;", "", "()V", "UNIT_TYPE", "Lkotlin/reflect/KType;", "getUNIT_TYPE", "()Lkotlin/reflect/KType;", "UNIT_TYPE$delegate", "Lkotlin/Lazy;", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final KType getUNIT_TYPE() {
            return (KType) KotlinAnnotationIntrospector.UNIT_TYPE$delegate.getValue();
        }
    }
}
