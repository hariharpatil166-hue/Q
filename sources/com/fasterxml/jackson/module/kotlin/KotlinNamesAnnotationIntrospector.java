package com.fasterxml.jackson.module.kotlin;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.databind.introspect.Annotated;
import com.fasterxml.jackson.databind.introspect.AnnotatedConstructor;
import com.fasterxml.jackson.databind.introspect.AnnotatedMember;
import com.fasterxml.jackson.databind.introspect.AnnotatedMethod;
import com.fasterxml.jackson.databind.introspect.AnnotatedParameter;
import com.fasterxml.jackson.databind.introspect.NopAnnotationIntrospector;
import java.lang.annotation.Annotation;
import java.lang.reflect.Constructor;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.JvmClassMappingKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.reflect.KClass;
import kotlin.reflect.KFunction;
import kotlin.reflect.KParameter;
import kotlin.reflect.KProperty1;
import kotlin.reflect.full.KClasses;
import kotlin.reflect.jvm.ReflectJvmMapping;
import kotlin.reflect.jvm.internal.KotlinReflectionInternalError;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: KotlinNamesAnnotationIntrospector.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b\u0000\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0010\u0010\u0006\u001a\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\b0\u0007\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0002\u0010\u000bJ\u0012\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0016J\u0012\u0010\u0018\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0019\u001a\u00020\u001aH\u0002J\u0012\u0010\u001b\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u001cH\u0002J\u0012\u0010\u001d\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u001cH\u0002J\u0010\u0010\u001e\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u001fH\u0016J\u0010\u0010\u001e\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020 H\u0002R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u001b\u0010\u0006\u001a\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\b0\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006!"}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/KotlinNamesAnnotationIntrospector;", "Lcom/fasterxml/jackson/databind/introspect/NopAnnotationIntrospector;", "module", "Lcom/fasterxml/jackson/module/kotlin/KotlinModule;", "cache", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;", "ignoredClassesForImplyingJsonCreator", "", "Lkotlin/reflect/KClass;", "useKotlinPropertyNameForGetter", "", "(Lcom/fasterxml/jackson/module/kotlin/KotlinModule;Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;Ljava/util/Set;Z)V", "getCache", "()Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;", "getIgnoredClassesForImplyingJsonCreator", "()Ljava/util/Set;", "getModule", "()Lcom/fasterxml/jackson/module/kotlin/KotlinModule;", "getUseKotlinPropertyNameForGetter", "()Z", "findImplicitPropertyName", "", "member", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedMember;", "findKotlinParameterName", "param", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedParameter;", "getterNameFromJava", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedMethod;", "getterNameFromKotlin", "hasCreatorAnnotation", "Lcom/fasterxml/jackson/databind/introspect/Annotated;", "Lcom/fasterxml/jackson/databind/introspect/AnnotatedConstructor;", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class KotlinNamesAnnotationIntrospector extends NopAnnotationIntrospector {
    private final ReflectionCache cache;
    private final Set<KClass<?>> ignoredClassesForImplyingJsonCreator;
    private final KotlinModule module;
    private final boolean useKotlinPropertyNameForGetter;

    public final KotlinModule getModule() {
        return this.module;
    }

    public final ReflectionCache getCache() {
        return this.cache;
    }

    public final Set<KClass<?>> getIgnoredClassesForImplyingJsonCreator() {
        return this.ignoredClassesForImplyingJsonCreator;
    }

    public final boolean getUseKotlinPropertyNameForGetter() {
        return this.useKotlinPropertyNameForGetter;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public KotlinNamesAnnotationIntrospector(KotlinModule module, ReflectionCache cache, Set<? extends KClass<?>> ignoredClassesForImplyingJsonCreator, boolean z) {
        Intrinsics.checkNotNullParameter(module, "module");
        Intrinsics.checkNotNullParameter(cache, "cache");
        Intrinsics.checkNotNullParameter(ignoredClassesForImplyingJsonCreator, "ignoredClassesForImplyingJsonCreator");
        this.module = module;
        this.cache = cache;
        this.ignoredClassesForImplyingJsonCreator = ignoredClassesForImplyingJsonCreator;
        this.useKotlinPropertyNameForGetter = z;
    }

    private final String getterNameFromJava(AnnotatedMethod member) {
        String name = member.getName();
        Intrinsics.checkNotNullExpressionValue(name, "name");
        if (StringsKt.startsWith$default(name, "get", false, 2, (Object) null)) {
            if ((StringsKt.contains$default((CharSequence) name, (CharSequence) "-", false, 2, (Object) null) ? name : null) != null) {
                String strSubstringAfter$default = StringsKt.substringAfter$default(name, "get", (String) null, 2, (Object) null);
                if (strSubstringAfter$default.length() > 0) {
                    StringBuilder sb = new StringBuilder();
                    char cCharAt = strSubstringAfter$default.charAt(0);
                    Locale locale = Locale.getDefault();
                    Intrinsics.checkNotNullExpressionValue(locale, "getDefault()");
                    StringBuilder sbAppend = sb.append((Object) CharsKt.lowercase(cCharAt, locale));
                    String strSubstring = strSubstringAfter$default.substring(1);
                    Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String).substring(startIndex)");
                    strSubstringAfter$default = sbAppend.append(strSubstring).toString();
                }
                return StringsKt.substringBefore$default(strSubstringAfter$default, '-', (String) null, 2, (Object) null);
            }
        } else if (StringsKt.startsWith$default(name, "is", false, 2, (Object) null)) {
            return StringsKt.contains$default((CharSequence) name, (CharSequence) "-", false, 2, (Object) null) ? StringsKt.substringAfter$default(name, "-", (String) null, 2, (Object) null) : name;
        }
        return null;
    }

    private final String getterNameFromKotlin(AnnotatedMethod member) {
        Object next;
        Method javaGetter;
        String name = member.getMember().getName();
        Class<?> it = member.getMember().getDeclaringClass();
        Intrinsics.checkNotNullExpressionValue(it, "it");
        if (!KotlinModuleKt.isKotlinClass(it)) {
            it = null;
        }
        if (it == null) {
            return null;
        }
        Iterator it2 = KClasses.getMemberProperties(JvmClassMappingKt.getKotlinClass(it)).iterator();
        do {
            if (!it2.hasNext()) {
                next = null;
                break;
            }
            next = it2.next();
            javaGetter = ReflectJvmMapping.getJavaGetter((KProperty1) next);
        } while (!Intrinsics.areEqual(javaGetter != null ? javaGetter.getName() : null, name));
        KProperty1 kProperty1 = (KProperty1) next;
        if (kProperty1 != null) {
            return kProperty1.getName();
        }
        return null;
    }

    @Override // com.fasterxml.jackson.databind.AnnotationIntrospector
    public String findImplicitPropertyName(AnnotatedMember member) {
        Intrinsics.checkNotNullParameter(member, "member");
        Class<?> declaringClass = member.getDeclaringClass();
        Intrinsics.checkNotNullExpressionValue(declaringClass, "member.declaringClass");
        if (!KotlinModuleKt.isKotlinClass(declaringClass)) {
            return null;
        }
        if (!(member instanceof AnnotatedMethod)) {
            if (member instanceof AnnotatedParameter) {
                return findKotlinParameterName((AnnotatedParameter) member);
            }
            return null;
        }
        AnnotatedMethod annotatedMethod = (AnnotatedMethod) member;
        if (annotatedMethod.getParameterCount() != 0) {
            return null;
        }
        if (this.useKotlinPropertyNameForGetter) {
            String str = getterNameFromKotlin(annotatedMethod);
            return str == null ? getterNameFromJava(annotatedMethod) : str;
        }
        return getterNameFromJava(annotatedMethod);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:80:0x016f  */
    public final boolean hasCreatorAnnotation(AnnotatedConstructor member) {
        Object next;
        boolean z;
        boolean z2;
        Collection<KFunction<?>> declaredFunctions;
        Collection collectionFilterOutSingleStringCallables;
        Object next2;
        Object next3;
        Class<?> declaringClass = member.getDeclaringClass();
        Intrinsics.checkNotNullExpressionValue(declaringClass, "member.declaringClass");
        KClass kotlinClass = JvmClassMappingKt.getKotlinClass(declaringClass);
        if (this.ignoredClassesForImplyingJsonCreator.contains(kotlinClass)) {
            return false;
        }
        ReflectionCache reflectionCache = this.cache;
        Constructor<?> annotated = member.getAnnotated();
        if (annotated == null) {
            throw new NullPointerException("null cannot be cast to non-null type java.lang.reflect.Constructor<kotlin.Any>");
        }
        KFunction<Object> kFunctionKotlinFromJava = reflectionCache.kotlinFromJava(annotated);
        if (kFunctionKotlinFromJava == null) {
            return false;
        }
        Collection memberProperties = KClasses.getMemberProperties(kotlinClass);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(memberProperties, 10));
        Iterator it = memberProperties.iterator();
        while (it.hasNext()) {
            arrayList.add(((KProperty1) it.next()).getName());
        }
        Set set = CollectionsKt.toSet(arrayList);
        if (KotlinNamesAnnotationIntrospectorKt.isPossibleSingleString(kFunctionKotlinFromJava, set)) {
            return false;
        }
        List<KParameter> parameters = kFunctionKotlinFromJava.getParameters();
        if (!(parameters instanceof Collection) || !parameters.isEmpty()) {
            Iterator<T> it2 = parameters.iterator();
            while (it2.hasNext()) {
                if (((KParameter) it2.next()).getName() == null) {
                    return false;
                }
            }
        }
        if (!KotlinNamesAnnotationIntrospectorKt.isPrimaryConstructor(kotlinClass, kFunctionKotlinFromJava)) {
            return false;
        }
        Collection collectionFilterOutSingleStringCallables2 = KotlinNamesAnnotationIntrospectorKt.filterOutSingleStringCallables(kotlinClass.getConstructors(), set);
        if (!(collectionFilterOutSingleStringCallables2 instanceof Collection) || !collectionFilterOutSingleStringCallables2.isEmpty()) {
            Iterator it3 = collectionFilterOutSingleStringCallables2.iterator();
            while (true) {
                if (!it3.hasNext()) {
                    z = false;
                    break;
                }
                Iterator<T> it4 = ((KFunction) it3.next()).getAnnotations().iterator();
                do {
                    if (!it4.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it4.next();
                } while (!(((Annotation) next) instanceof JsonCreator));
                if (((JsonCreator) next) != null) {
                    z = true;
                    break;
                }
            }
        } else {
            z = false;
            break;
        }
        Class<?> rawClass = member.getType().getRawClass();
        Intrinsics.checkNotNullExpressionValue(rawClass, "member.type.rawClass");
        KClass<?> companionObject = KClasses.getCompanionObject(JvmClassMappingKt.getKotlinClass(rawClass));
        if (companionObject != null && (declaredFunctions = KClasses.getDeclaredFunctions(companionObject)) != null && (collectionFilterOutSingleStringCallables = KotlinNamesAnnotationIntrospectorKt.filterOutSingleStringCallables(declaredFunctions, set)) != null) {
            Collection collection = collectionFilterOutSingleStringCallables;
            if (!collection.isEmpty()) {
                Iterator it5 = collection.iterator();
                while (true) {
                    if (!it5.hasNext()) {
                        z2 = false;
                        break;
                    }
                    KFunction kFunction = (KFunction) it5.next();
                    Iterator<T> it6 = kFunction.getAnnotations().iterator();
                    do {
                        if (!it6.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it6.next();
                    } while (!(((Annotation) next2) instanceof JsonCreator));
                    if (((JsonCreator) next2) != null) {
                        Iterator<T> it7 = kFunction.getAnnotations().iterator();
                        do {
                            if (!it7.hasNext()) {
                                next3 = null;
                                break;
                            }
                            next3 = it7.next();
                        } while (!(((Annotation) next3) instanceof JvmStatic));
                        if (((JvmStatic) next3) != null) {
                            z2 = true;
                            break;
                        }
                    }
                }
            } else {
                z2 = false;
                break;
            }
        } else {
            z2 = false;
            break;
        }
        return (z || z2) ? false : true;
    }

    @Override // com.fasterxml.jackson.databind.AnnotationIntrospector
    public boolean hasCreatorAnnotation(Annotated member) {
        Intrinsics.checkNotNullParameter(member, "member");
        if (member instanceof AnnotatedConstructor) {
            AnnotatedConstructor annotatedConstructor = (AnnotatedConstructor) member;
            if (KotlinNamesAnnotationIntrospectorKt.isKotlinConstructorWithParameters(annotatedConstructor)) {
                return this.cache.checkConstructorIsCreatorAnnotated(annotatedConstructor, new Function1<AnnotatedConstructor, Boolean>() { // from class: com.fasterxml.jackson.module.kotlin.KotlinNamesAnnotationIntrospector.hasCreatorAnnotation.2
                    {
                        super(1);
                    }

                    @Override // kotlin.jvm.functions.Function1
                    public final Boolean invoke(AnnotatedConstructor it) {
                        Intrinsics.checkNotNullParameter(it, "it");
                        return Boolean.valueOf(KotlinNamesAnnotationIntrospector.this.hasCreatorAnnotation(it));
                    }
                });
            }
        }
        return false;
    }

    private final String findKotlinParameterName(AnnotatedParameter param) {
        List<KParameter> parameters;
        KParameter kParameter;
        List<KParameter> parameters2;
        List<KParameter> parameters3;
        KParameter kParameter2;
        List<KParameter> parameters4;
        KParameter kParameter3;
        List<KParameter> parameters5;
        Class<?> declaringClass = param.getDeclaringClass();
        Intrinsics.checkNotNullExpressionValue(declaringClass, "param.declaringClass");
        if (KotlinModuleKt.isKotlinClass(declaringClass)) {
            Member member = param.getOwner().getMember();
            int size = 0;
            if (member instanceof Constructor) {
                Constructor constructor = (Constructor) member;
                int length = constructor.getParameterTypes().length;
                try {
                    KFunction kotlinFunction = ReflectJvmMapping.getKotlinFunction(constructor);
                    if (kotlinFunction != null && (parameters5 = kotlinFunction.getParameters()) != null) {
                        size = parameters5.size();
                    }
                } catch (UnsupportedOperationException | KotlinReflectionInternalError unused) {
                }
                if (size > 0 && size == length) {
                    KFunction kotlinFunction2 = ReflectJvmMapping.getKotlinFunction(constructor);
                    if (kotlinFunction2 == null || (parameters4 = kotlinFunction2.getParameters()) == null || (kParameter3 = parameters4.get(param.getIndex())) == null) {
                        return null;
                    }
                    return kParameter3.getName();
                }
                return null;
            }
            if (member instanceof Method) {
                try {
                    KFunction<?> kotlinFunction3 = ReflectJvmMapping.getKotlinFunction((Method) member);
                    int index = ((kotlinFunction3 == null || (parameters3 = kotlinFunction3.getParameters()) == null || (kParameter2 = (KParameter) CollectionsKt.firstOrNull((List) parameters3)) == null) ? null : kParameter2.getKind()) != KParameter.Kind.VALUE ? param.getIndex() + 1 : param.getIndex();
                    if (kotlinFunction3 != null && (parameters2 = kotlinFunction3.getParameters()) != null) {
                        size = parameters2.size();
                    }
                    if (size <= index) {
                        return null;
                    }
                    if (kotlinFunction3 == null || (parameters = kotlinFunction3.getParameters()) == null || (kParameter = parameters.get(index)) == null) {
                        return null;
                    }
                    return kParameter.getName();
                } catch (KotlinReflectionInternalError unused2) {
                    return null;
                }
            }
            return null;
        }
        return null;
    }
}
