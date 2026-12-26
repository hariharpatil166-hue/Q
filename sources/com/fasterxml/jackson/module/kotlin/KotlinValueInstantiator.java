package com.fasterxml.jackson.module.kotlin;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.Nulls;
import com.fasterxml.jackson.databind.DatabindException;
import com.fasterxml.jackson.databind.DeserializationContext;
import com.fasterxml.jackson.databind.JavaType;
import com.fasterxml.jackson.databind.JsonDeserializer;
import com.fasterxml.jackson.databind.JsonMappingException;
import com.fasterxml.jackson.databind.deser.SettableBeanProperty;
import com.fasterxml.jackson.databind.deser.impl.NullsAsEmptyProvider;
import com.fasterxml.jackson.databind.deser.impl.PropertyValueBuffer;
import com.fasterxml.jackson.databind.deser.std.StdValueInstantiator;
import com.fasterxml.jackson.databind.introspect.AnnotatedWithParams;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.reflect.KParameter;
import kotlin.reflect.KType;
import kotlin.reflect.KTypeProjection;
import kotlin.reflect.jvm.ReflectJvmMapping;

/* JADX INFO: compiled from: KotlinValueInstantiator.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\\\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0000\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\b\u001a\u00020\u0006\u0012\u0006\u0010\t\u001a\u00020\u0006¢\u0006\u0002\u0010\nJ/\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\r\u001a\u00020\u000e2\u000e\u0010\u000f\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00110\u00102\u0006\u0010\u0012\u001a\u00020\u0013H\u0016¢\u0006\u0002\u0010\u0014J\f\u0010\u0015\u001a\u00020\u0006*\u00020\u0011H\u0002J\f\u0010\u0016\u001a\u00020\u0006*\u00020\u0017H\u0002J\f\u0010\u0018\u001a\u00020\u0006*\u00020\u0019H\u0002J\u001a\u0010\u001a\u001a\u00020\u0006*\b\u0012\u0004\u0012\u00020\u001c0\u001b2\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\f\u0010\u001f\u001a\u00020\u0006*\u00020 H\u0002J\f\u0010!\u001a\u00020\u0006*\u00020\u0011H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\""}, d2 = {"Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;", "Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;", "src", "cache", "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;", "nullToEmptyCollection", "", "nullToEmptyMap", "nullIsSameAsDefault", "strictNullChecks", "(Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;ZZZZ)V", "createFromObjectWith", "", "ctxt", "Lcom/fasterxml/jackson/databind/DeserializationContext;", "props", "", "Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;", "buffer", "Lcom/fasterxml/jackson/databind/deser/impl/PropertyValueBuffer;", "(Lcom/fasterxml/jackson/databind/DeserializationContext;[Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;Lcom/fasterxml/jackson/databind/deser/impl/PropertyValueBuffer;)Ljava/lang/Object;", "hasInjectableValueId", "isGenericTypeVar", "Lkotlin/reflect/KType;", "isPrimitive", "Lkotlin/reflect/KParameter;", "markedNonNullAt", "", "Lkotlin/reflect/KTypeProjection;", "index", "", "requireEmptyValue", "Lcom/fasterxml/jackson/databind/JavaType;", "skipNulls", "jackson-module-kotlin"}, k = 1, mv = {1, 6, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class KotlinValueInstantiator extends StdValueInstantiator {
    private final ReflectionCache cache;
    private final boolean nullIsSameAsDefault;
    private final boolean nullToEmptyCollection;
    private final boolean nullToEmptyMap;
    private final boolean strictNullChecks;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public KotlinValueInstantiator(StdValueInstantiator src, ReflectionCache cache, boolean z, boolean z2, boolean z3, boolean z4) {
        super(src);
        Intrinsics.checkNotNullParameter(src, "src");
        Intrinsics.checkNotNullParameter(cache, "cache");
        this.cache = cache;
        this.nullToEmptyCollection = z;
        this.nullToEmptyMap = z2;
        this.nullIsSameAsDefault = z3;
        this.strictNullChecks = z4;
    }

    private final boolean requireEmptyValue(JavaType javaType) {
        return (this.nullToEmptyCollection && javaType.isCollectionLikeType()) || (this.nullToEmptyMap && javaType.isMapLikeType());
    }

    private final boolean isGenericTypeVar(KType kType) {
        return ReflectJvmMapping.getJavaType(kType) instanceof TypeVariable;
    }

    private final boolean markedNonNullAt(List<KTypeProjection> list, int i) {
        KType type;
        KTypeProjection kTypeProjection = (KTypeProjection) CollectionsKt.getOrNull(list, i);
        return (kTypeProjection == null || (type = kTypeProjection.getType()) == null || type.isMarkedNullable()) ? false : true;
    }

    private final boolean skipNulls(SettableBeanProperty settableBeanProperty) {
        return this.nullIsSameAsDefault || settableBeanProperty.getMetadata().getValueNulls() == Nulls.SKIP;
    }

    /* JADX WARN: Code duplicated, block: B:73:0x019c A[EDGE_INSN: B:73:0x019c->B:74:0x019e BREAK  A[LOOP:1: B:68:0x017c->B:137:?]] */
    /* JADX WARN: Code duplicated, block: B:87:0x01dd  */
    @Override // com.fasterxml.jackson.databind.deser.ValueInstantiator
    public Object createFromObjectWith(DeserializationContext ctxt, SettableBeanProperty[] props, PropertyValueBuffer buffer) throws IllegalAccessException, DatabindException {
        KParameter[] kParameterArr;
        Object[] objArr;
        int i;
        Object parameter;
        int i2;
        KType type;
        KType type2;
        Object obj;
        int i3;
        Object nullValue;
        JsonDeserializer<Object> valueDeserializer;
        DeserializationContext ctxt2 = ctxt;
        SettableBeanProperty[] props2 = props;
        PropertyValueBuffer buffer2 = buffer;
        Intrinsics.checkNotNullParameter(ctxt2, "ctxt");
        Intrinsics.checkNotNullParameter(props2, "props");
        Intrinsics.checkNotNullParameter(buffer2, "buffer");
        ReflectionCache reflectionCache = this.cache;
        AnnotatedWithParams _withArgsCreator = this._withArgsCreator;
        Intrinsics.checkNotNullExpressionValue(_withArgsCreator, "_withArgsCreator");
        ValueCreator<?> valueCreatorValueCreatorFromJava = reflectionCache.valueCreatorFromJava(_withArgsCreator);
        if (valueCreatorValueCreatorFromJava == null) {
            return super.createFromObjectWith(ctxt, props, buffer);
        }
        boolean z = true;
        int i4 = 0;
        if (valueCreatorValueCreatorFromJava instanceof MethodValueCreator) {
            int length = props2.length + 1;
            kParameterArr = new KParameter[length];
            MethodValueCreator methodValueCreator = (MethodValueCreator) valueCreatorValueCreatorFromJava;
            kParameterArr[0] = methodValueCreator.getInstanceParameter();
            objArr = new Object[length];
            objArr[0] = methodValueCreator.getCompanionObjectInstance();
            i = 1;
        } else {
            int length2 = props2.length;
            kParameterArr = new KParameter[length2];
            objArr = new Object[length2];
            i = 0;
        }
        Iterator it = valueCreatorValueCreatorFromJava.getValueParameters().iterator();
        int i5 = 0;
        while (it.hasNext()) {
            Object next = it.next();
            int i6 = i5 + 1;
            if (i5 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            KParameter kParameter = (KParameter) next;
            SettableBeanProperty settableBeanProperty = props2[i5];
            boolean zHasParameter = buffer2.hasParameter(settableBeanProperty) ^ z;
            if (!zHasParameter || !kParameter.isOptional()) {
                KType type3 = kParameter.getType();
                String str = null;
                if (!zHasParameter || isPrimitive(kParameter) || hasInjectableValueId(settableBeanProperty)) {
                    parameter = buffer2.getParameter(settableBeanProperty);
                    if (parameter != null || !skipNulls(settableBeanProperty) || !kParameter.isOptional()) {
                    }
                } else {
                    parameter = (type3.isMarkedNullable() || (valueDeserializer = settableBeanProperty.getValueDeserializer()) == null) ? null : valueDeserializer.getAbsentValue(ctxt2);
                }
                JavaType propType = settableBeanProperty.getType();
                Iterator it2 = it;
                if (parameter == null) {
                    i2 = i6;
                    Intrinsics.checkNotNullExpressionValue(propType, "propType");
                    if (requireEmptyValue(propType)) {
                        nullValue = new NullsAsEmptyProvider(settableBeanProperty.getValueDeserializer()).getNullValue(ctxt2);
                        i3 = 0;
                    } else if ((zHasParameter && settableBeanProperty.isRequired()) || (!type3.isMarkedNullable() && !isGenericTypeVar(type3))) {
                        MissingKotlinParameterException missingKotlinParameterException = new MissingKotlinParameterException(kParameter, ctxt.getParser(), "Instantiation of " + getValueTypeDesc() + " value failed for JSON property " + settableBeanProperty.getName() + " due to missing (therefore NULL) value for creator parameter " + kParameter.getName() + " which is a non-nullable type");
                        Class<?> valueClass = getValueClass();
                        String name = settableBeanProperty.getName();
                        Intrinsics.checkNotNullExpressionValue(name, "jsonProp.name");
                        JsonMappingException jsonMappingExceptionWrapWithPath = ExtensionsKt.wrapWithPath(missingKotlinParameterException, valueClass, name);
                        Intrinsics.checkNotNullExpressionValue(jsonMappingExceptionWrapWithPath, "MissingKotlinParameterEx…alueClass, jsonProp.name)");
                        throw jsonMappingExceptionWrapWithPath;
                    }
                    objArr[i] = nullValue;
                    kParameterArr[i] = kParameter;
                    i++;
                    props2 = props;
                    buffer2 = buffer;
                    i4 = i3;
                    it = it2;
                    i5 = i2;
                    z = true;
                    ctxt2 = ctxt;
                } else {
                    i2 = i6;
                    if (this.strictNullChecks) {
                        List<KTypeProjection> arguments = type3.getArguments();
                        if (!propType.isCollectionLikeType() || !markedNonNullAt(arguments, 0)) {
                            type = null;
                            break;
                        }
                        Collection collection = (Collection) parameter;
                        if (!(collection instanceof Collection) || !collection.isEmpty()) {
                            Iterator it3 = collection.iterator();
                            while (true) {
                                if (!it3.hasNext()) {
                                    type = null;
                                    break;
                                }
                                if (it3.next() == null) {
                                    str = "collection";
                                    type = arguments.get(0).getType();
                                    break;
                                }
                            }
                        } else {
                            type = null;
                            break;
                        }
                        if (!propType.isMapLikeType() || !markedNonNullAt(arguments, 1)) {
                            type2 = type;
                            break;
                        }
                        Map map = (Map) parameter;
                        if (!map.isEmpty()) {
                            Iterator it4 = map.entrySet().iterator();
                            while (true) {
                                if (!it4.hasNext()) {
                                    type2 = type;
                                    break;
                                }
                                if (((Map.Entry) it4.next()).getValue() == null) {
                                    type2 = arguments.get(1).getType();
                                    str = "map";
                                    break;
                                }
                            }
                        } else {
                            type2 = type;
                            break;
                        }
                        if (propType.isArrayType()) {
                            if (markedNonNullAt(arguments, 0)) {
                                Object[] objArr2 = (Object[]) parameter;
                                int length3 = objArr2.length;
                                obj = parameter;
                                int i7 = 0;
                                while (true) {
                                    if (i7 < length3) {
                                        if (objArr2[i7] == null) {
                                            i3 = 0;
                                            type2 = arguments.get(0).getType();
                                            str = "array";
                                            break;
                                        }
                                        i7++;
                                        objArr2 = objArr2;
                                    }
                                }
                            } else {
                                obj = parameter;
                                i3 = 0;
                            }
                            if (str != null && type2 != null) {
                                MissingKotlinParameterException missingKotlinParameterException2 = new MissingKotlinParameterException(kParameter, ctxt.getParser(), "Instantiation of " + type2 + ' ' + type3 + " failed for JSON property " + settableBeanProperty.getName() + " due to null value in a " + type3 + " that does not allow null values");
                                Class<?> valueClass2 = getValueClass();
                                String name2 = settableBeanProperty.getName();
                                Intrinsics.checkNotNullExpressionValue(name2, "jsonProp.name");
                                JsonMappingException jsonMappingExceptionWrapWithPath2 = ExtensionsKt.wrapWithPath(missingKotlinParameterException2, valueClass2, name2);
                                Intrinsics.checkNotNullExpressionValue(jsonMappingExceptionWrapWithPath2, "MissingKotlinParameterEx…alueClass, jsonProp.name)");
                                throw jsonMappingExceptionWrapWithPath2;
                            }
                        } else {
                            obj = parameter;
                        }
                        i3 = 0;
                        if (str != null) {
                            MissingKotlinParameterException missingKotlinParameterException3 = new MissingKotlinParameterException(kParameter, ctxt.getParser(), "Instantiation of " + type2 + ' ' + type3 + " failed for JSON property " + settableBeanProperty.getName() + " due to null value in a " + type3 + " that does not allow null values");
                            Class<?> valueClass3 = getValueClass();
                            String name3 = settableBeanProperty.getName();
                            Intrinsics.checkNotNullExpressionValue(name3, "jsonProp.name");
                            JsonMappingException jsonMappingExceptionWrapWithPath3 = ExtensionsKt.wrapWithPath(missingKotlinParameterException3, valueClass3, name3);
                            Intrinsics.checkNotNullExpressionValue(jsonMappingExceptionWrapWithPath3, "MissingKotlinParameterEx…alueClass, jsonProp.name)");
                            throw jsonMappingExceptionWrapWithPath3;
                        }
                    }
                    nullValue = obj;
                    objArr[i] = nullValue;
                    kParameterArr[i] = kParameter;
                    i++;
                    props2 = props;
                    buffer2 = buffer;
                    i4 = i3;
                    it = it2;
                    i5 = i2;
                    z = true;
                    ctxt2 = ctxt;
                }
                obj = parameter;
                i3 = 0;
                nullValue = obj;
                objArr[i] = nullValue;
                kParameterArr[i] = kParameter;
                i++;
                props2 = props;
                buffer2 = buffer;
                i4 = i3;
                it = it2;
                i5 = i2;
                z = true;
                ctxt2 = ctxt;
            }
            i5 = i6;
            z = true;
        }
        int i8 = i4;
        if (i == objArr.length && (valueCreatorValueCreatorFromJava instanceof ConstructorValueCreator)) {
            return super.createFromObjectWith(ctxt, objArr);
        }
        valueCreatorValueCreatorFromJava.checkAccessibility(ctxt);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        ArrayList arrayList = new ArrayList(kParameterArr.length);
        int length4 = kParameterArr.length;
        int i9 = i8;
        while (i9 < length4) {
            KParameter kParameter2 = kParameterArr[i9];
            int i10 = i8 + 1;
            if (kParameter2 != null) {
                linkedHashMap.put(kParameter2, objArr[i8]);
            }
            arrayList.add(Unit.INSTANCE);
            i9++;
            i8 = i10;
        }
        return valueCreatorValueCreatorFromJava.callBy(linkedHashMap);
    }

    private final boolean isPrimitive(KParameter kParameter) {
        Type javaType = ReflectJvmMapping.getJavaType(kParameter.getType());
        if (javaType instanceof Class) {
            return ((Class) javaType).isPrimitive();
        }
        return false;
    }

    private final boolean hasInjectableValueId(SettableBeanProperty settableBeanProperty) {
        return settableBeanProperty.getInjectableValueId() != null;
    }
}
