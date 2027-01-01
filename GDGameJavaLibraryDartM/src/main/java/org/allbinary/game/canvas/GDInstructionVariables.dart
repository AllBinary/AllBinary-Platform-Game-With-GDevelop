// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/lang/reflect/Array.dart';
import 'package:allbinary/java/lang/reflect/Field.dart';
import 'package:allbinary/java/lang/reflect/Modifier.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/Map.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDVariableNames.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDVariableNameUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

class GDInstructionVariables {
    late WeakHashMap dynamic$;
    late HashMap fields;
    dynamic removed;

    // Java field initializers run after the base constructor
    void initFieldsGDInstructionVariables() {
    this.dynamic$ = WeakHashMap();
    this.fields = HashMap();
    this.removed = Object();
    }

    GDInstructionVariables() {
        this.initFieldsGDInstructionVariables();
    }
    

    void reset() {
        this.dynamic$.clear();
    }
    

    Field field(dynamic owner, dynamic key) {
        final String type = jClassName(owner);
        if (!this.fields.containsKey(type)) {
            final HashMap names = HashMap();
            for (Field field in jiterate<Field>(type.getFields())) {
                if (!Modifier.isStatic(field.getModifiers())) {
                    final dynamic previous = names.get(field.getName());
                    if (previous == null || previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass())) {
                        names.put(field.getName(), field);
                    }
                }
            }
            this.fields.put(type, names);
        }
        if (!key.isEmpty && Character.isDigit(key.codeUnitAt(0))) {
            return this.fields.get(type).get("_" + jstr(key));
        }
        return this.fields.get(type).get(key);
    }
    

    Object get(dynamic owner, dynamic path) {
        if (owner == null || jsame(owner, this.removed)) {
            return this.removed;
        }
        final int dot = JString.indexOf(path, 46);
        if (dot > 0) {
            return this.get(this.get(owner, path.substring(0, dot)), path.substring(jint(dot + 1)));
        }
        if (jClassName(owner).isArray() && !path.isEmpty && Character.isDigit(path.codeUnitAt(0))) {
            final int index = Integer.parseInt(path);
            if (index >= 0 && index < Array.getLength(owner)) {
                return Array.get(owner, index);
            }
        }
        if (((owner is ArrayList) || (owner is BasicArrayList)) && !path.isEmpty && Character.isDigit(path.codeUnitAt(0))) {
            final int index = Integer.parseInt(path);
            if ((owner is ArrayList)) {
                final ArrayList list = owner;
                return (index < list.size() ? list.get(index) : this.removed);
            }
            final BasicArrayList list = owner;
            return (index < list.size() ? list.get(index) : this.removed);
        }
        if ((owner is Map)) {
            return (owner).get(path);
        }
        if (this.dynamic$.containsKey(owner) && this.dynamic$.get(owner).containsKey(path)) {
            return this.dynamic$.get(owner).get(path);
        }
        final dynamic field = this.field(owner, path);
        if (field == null) {
            if ((owner is GDVariableNames)) {
                final dynamic value = (owner).getVariableByName(path);
                if (!jsame(value, GDVariableNameUtil.getInstance().NOT_FOUND)) {
                    return value;
                }
            }
            return this.removed;
        }
        return field.get(owner);
    }
    

    bool has(dynamic owner, dynamic path) {
        if (JString.indexOf(path, 46) > 0) {
            final int dot = JString.indexOf(path, 46);
            return this.has(owner, path.substring(0, dot)) && this.has(this.get(owner, path.substring(0, dot)), path.substring(jint(dot + 1)));
        }
        final dynamic value = this.get(owner, path);
        return !jsame(value, this.removed) && value != null;
    }
    

    static dynamic convert(dynamic type, dynamic value) {
        if (type == 'String') {
            return jToString(value);
        }
        if ((value is num)) {
            final num number = value;
            if (type == Integer.TYPE) {
                return JBox.intValue(number);
            }
            if (type == Long.TYPE) {
                return JBox.longValue(number);
            }
            if (type == Float.TYPE) {
                return JBox.floatValue(number);
            }
            if (type == Double.TYPE) {
                return JBox.doubleValue(number);
            }
            if (type == Short.TYPE) {
                return JBox.shortValue(number);
            }
        }
        return value;
    }
    

    void set(dynamic owner, dynamic path, dynamic value) {
        if (path.isEmpty) {
            return;
        }
        final int dot = JString.indexOf(path, 46);
        if (dot > 0) {
            final String name = path.substring(0, dot);
            if (!this.has(owner, name)) {
                this.set(owner, name, HashMap());
            }
            this.set(this.get(owner, name), path.substring(jint(dot + 1)), value);
            return;
        }
        if (jClassName(owner).isArray() && Character.isDigit(path.codeUnitAt(0)) && !jsame(value, this.removed)) {
            final int index = Integer.parseInt(path);
            if (index >= 0 && index < Array.getLength(owner)) {
                Array.set(owner, index, GDInstructionVariables.convert(jClassName(owner).getComponentType(), value));
                return;
            }
        }
        if ((owner is Map)) {
            final Map values = owner;
            if (jsame(value, this.removed)) {
                values.remove(path);
            } else {
                values.put(path, value);
            }
            return;
        }
        final dynamic field = this.field(owner, path);
        if (field == null && !jsame(value, this.removed) && (owner is GDVariableNames) && (((owner as dynamic) as GDVariableNames)).setVariableByName(path, value)) {
            return;
        }
        if (field != null && !jsame(value, this.removed) && !Modifier.isFinal(field.getModifiers()) && (!field.getType().isPrimitive() || !((value is String))) && (!jClassName(value).isArray() || field.getType().isAssignableFrom(jClassName(value)))) {
            field.set(owner, GDInstructionVariables.convert(field.getType(), value));
            if (this.dynamic$.containsKey(owner)) {
                this.dynamic$.get(owner).remove(path);
            }
        } else {
            this.putDynamic(owner, path, value);
        }
    }
    

    void putDynamic(dynamic owner, dynamic path, dynamic value) {
        if (!this.dynamic$.containsKey(owner)) {
            this.dynamic$.put(owner, HashMap());
        }
        this.dynamic$.get(owner).put(path, value);
    }
    

    void appendAll(dynamic owner, String source, String name) {
        final dynamic array = this.get(owner, source);
        final dynamic target = this.get(owner, name);
        if ((array is List<List<String?>?>) && (target is List<List<String?>?>)) {
            final List<List<String?>?> rows = (array as List<List<String?>?>);
            final List<List<String?>?> previous = (target as List<List<String?>?>);
            final List<List<String?>?> joined = List<List<String?>?>.filled(jint(previous.length + (rows.length as int)), null);
            JSystem.arraycopy(previous, 0, joined, 0, previous.length);
            for (int index = 0; index < rows.length; index++) {
                joined[previous.length + index] = Arrays.copyOf((rows[index] as dynamic), rows[index]!.length);
            }
            this.set(owner, name, joined);
            return;
        }
        final int start = Array.getLength(target);
        final int size = Array.getLength(array);
        final dynamic result = Array.newInstance(jClassName(target).getComponentType(), jint(start + size));
        JSystem.arraycopy(target, 0, result, 0, start);
        for (int i = 0; i < size; i++) {
            final dynamic value = Array.get(array, i);
            if ((value is List<String?>)) {
                Array.set(result, jint(start + i), Arrays.copyOf((value as List<String?>), ((value as List<String?>)).length));
            } else {
                Array.set(result, jint(start + i), value);
            }
        }
        this.set(owner, name, result);
    }
    

    void reorder(dynamic owner, String name, bool shuffle) {
        final dynamic array = this.get(owner, name);
        for (int i = jint(Array.getLength(array) - 1); i > 0; i--) {
            if (shuffle) {
                final int pick = JMath.toInt32((JMath.random() * (jint((i + 1))).toDouble()));
                final dynamic value = Array.get(array, i);
                Array.set(array, i, Array.get(array, pick));
                Array.set(array, pick, value);
            } else {
                int minimum = i;
                for (int j = 0; j < i; j++) {
                    if (Double.parseDouble(jToString(Array.get(array, j))) < Double.parseDouble(jToString(Array.get(array, minimum)))) {
                        minimum = j;
                    }
                }
                final dynamic value = Array.get(array, i);
                Array.set(array, i, Array.get(array, minimum));
                Array.set(array, minimum, value);
            }
        }
    }
    

    void pushString(dynamic owner, String path, dynamic value) {
        final dynamic current = this.get(owner, path);
        final int size = (current != null && jClassName(current).isArray() ? Array.getLength(current) : 0);
        final List<String?> result = List<String?>.filled(jint(size + 1), null);
        for (int index = 0; index < size; index++) {
            result[index] = jstr(Array.get(current, index));
        }
        result[size] = value;
        this.set(owner, path, result);
    }
    

    void removeChild(dynamic owner, String path, dynamic child) {
        if (this.has(owner, path)) {
            this.set(this.get(owner, path), child, this.removed);
        }
    }
    

    List<String?> childKeys(dynamic owner, String path) {
        if (!this.has(owner, path)) {
            return List<String?>.filled(0, null);
        }
        final dynamic value = this.get(owner, path);
        if ((value is Map)) {
            final ArrayList names = ArrayList();
            for (Object key in jiterate<Object>((value).keySet())) {
                names.add(jstr(key));
            }
            return names.toArray(List<String?>.filled(0, null));
        }
        if (jClassName(value).isArray() || (value is ArrayList) || (value is BasicArrayList)) {
            final List<String?> indices = List<String?>.filled(this.count(owner, path), null);
            for (int index = 0; index < indices.length; index++) {
                indices[index] = jstr(index);
            }
            return indices;
        }
        if ((value is String) || (value is bool) || (value is num)) {
            return List<String?>.filled(0, null);
        }
        final ArrayList names = ArrayList();
        for (Field field in jiterate<Field>(jClassName(value).getFields())) {
            if (!Modifier.isStatic(field.getModifiers())) {
                names.add(field.getName());
            }
        }
        return this.structureKeys(value, names.toArray(List<String?>.filled(0, null)));
    }
    

    List<String?> structureKeys(dynamic structure, List<String?> declared) {
        final ArrayList names = ArrayList();
        for (String name in jiterate<String>(declared)) {
            if (this.has(structure, name)) {
                names.add(name);
            }
        }
        if (this.dynamic$.containsKey(structure)) {
            for (String name in jiterate<String>(this.dynamic$.get(structure).keySet())) {
                if (!names.contains(name) && this.has(structure, name)) {
                    names.add(name);
                }
            }
        }
        return names.toArray(List<String?>.filled(0, null));
    }
    

    int count(dynamic owner, dynamic name) {
        if (!this.has(owner, name)) {
            return 0;
        }
        final dynamic value = this.get(owner, name);
        if (jClassName(value).isArray()) {
            return Array.getLength(value);
        }
        if ((value is Map)) {
            return (value).size();
        }
        if ((value is ArrayList)) {
            return (value).size();
        }
        if ((value is BasicArrayList)) {
            return (value).size();
        }
        if ((value is num) || (value is String) || (value is bool)) {
            return 0;
        }
        int count = 0;
        for (Field field in jiterate<Field>(jClassName(value).getDeclaredFields())) {
            if (Modifier.isPublic(field.getModifiers()) && !Modifier.isStatic(field.getModifiers()) && this.has(value, field.getName())) {
                count = jint(count + 1);
            }
        }
        return count;
    }
    

    void removeAt(dynamic owner, String path, int index) {
        if (!this.has(owner, path)) {
            return;
        }
        final dynamic current = this.get(owner, path);
        if (!jClassName(current).isArray() && !((current is BasicArrayList)) && !((current is ArrayList))) {
            return;
        }
        final int size = this.count(owner, path);
        final int position = (index < 0 ? JMath.maxInt(0, jint(size + index)) : index);
        if (position >= size) {
            return;
        }
        if ((current is ArrayList)) {
            (current).removeIndex(position);
            return;
        }
        this.resize(owner, path, position, 0.0, false);
    }
    

    void resize(dynamic owner, String name, int index, double number, bool push) {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, jTagJavaArray('DOUBLE', <double>[number]));
            }
            return;
        }
        final dynamic array = this.get(owner, name);
        final int size = this.count(owner, name);
        if (!push && (index < 0 || index >= size)) {
            return;
        }
        if ((array is BasicArrayList)) {
            final BasicArrayList list = array;
            if (push) {
                list.add(number);
            } else {
                list.remove(index);
            }
            return;
        }
        final dynamic type = jClassName(array).getComponentType();
        if (type == null) {
            throw JException('IllegalArgumentException', "Expected array " + jstr(name));
        }
        final dynamic result = Array.newInstance(type, (push ? jint(size + 1) : jint(size - 1)));
        if (push) {
            JSystem.arraycopy(array, 0, result, 0, size);
            Array.set(result, size, GDInstructionVariables.convert(type, number));
        } else {
            JSystem.arraycopy(array, 0, result, 0, index);
            JSystem.arraycopy(array, jint(index + 1), result, index, jint(size - index - 1));
        }
        this.set(owner, name, result);
    }
    

    void collect(dynamic owner, String anyType, ArrayList layers) {
        final String list = jstr(anyType) + "GDGameLayerList";
        if (this.has(owner, list)) {
            this.collectList(jJavaCast<BasicArrayList>(this.get(owner, list)), layers);
        } else if (this.has(owner, jstr(list) + "OfList")) {
            this.collectList(jJavaCast<BasicArrayList>(this.get(owner, jstr(list) + "OfList")), layers);
        } else if ((owner is GDSceneGlobals)) {
            final GDInstructionState state = (owner).instructions;
            if (state.layerListMap.containsKey(anyType)) {
                this.collectList(state.layerListMap.get(anyType), layers);
            }
        }
    }
    

    void collectList(dynamic list, ArrayList layers) {
        for (int index = 0; index < list.size(); index++) {
            final dynamic element = list.get(index);
            if ((element is GDGameLayer)) {
                layers.add(element);
            } else if ((element is BasicArrayList)) {
                this.collectList(element, layers);
            }
        }
    }
}

