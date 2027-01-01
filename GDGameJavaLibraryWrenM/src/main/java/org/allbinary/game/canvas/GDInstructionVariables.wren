// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

class GDInstructionVariables is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionVariables" }

  dynamic { _dynamic }
  dynamic=(value) { _dynamic = value }
  fields { _fields }
  fields=(value) { _fields = value }
  removed { _removed }
  removed=(value) { _removed = value }

  initZeroes_GDInstructionVariables() {
    _dynamic = null
    _fields = null
    _removed = null
  }
  initFields_GDInstructionVariables() {
        _dynamic = WeakHashMap.new()
        _fields = HashMap.new()
        _removed = JObject.new()
  }

  construct new() {
    initZeroes_GDInstructionVariables()
    super()
    initFields_GDInstructionVariables()
  }
    

    reset() {
        _dynamic.clear()
    }
    

    field(owner, key) {
        var type = JR.className(owner)
        if (!_fields.containsKey(type)) {
            var names = HashMap.new()
            for (field in JR.iterable(type.getFields())) {
                if (!Modifier.isStatic(field.getModifiers())) {
                    var previous = names.get(field.getName())
                    if (((previous == null) || previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass()))) {
                        names.put(field.getName(), field)
                    }
                }
            }
            _fields.put(type, names)
        }
        if ((!key.isEmpty && Character.isDigit(JR.charAt(key, 0)))) {
            return _fields.get(type).get("_" + JR.str(key))
        }
        return _fields.get(type).get(key)
    }
    

    get(owner, path) {
        if (((owner == null) || (owner == _removed))) {
            return _removed
        }
        var dot = JR.indexOf(path, ".".bytes[0])
        if ((dot > 0)) {
            return this.get(this.get(owner, JR.substring(path, 0, dot)), JR.substring(path, JR.i32(dot + 1)))
        }
        if (((JR.className(owner).isArray() && !path.isEmpty) && Character.isDigit(JR.charAt(path, 0)))) {
            var index = JR.parseInt(path, 10)
            if (((index >= 0) && (index < Array.getLength(owner)))) {
                return Array.get(owner, index)
            }
        }
        if ((((((owner is ArrayList) || (owner is BasicArrayList))) && !path.isEmpty) && Character.isDigit(JR.charAt(path, 0)))) {
            var index = JR.parseInt(path, 10)
            if ((owner is ArrayList)) {
                var list = owner
                return ((index < list.size()) ? list.get(index) : _removed)
            }
            var list = owner
            return ((index < list.size()) ? list.get(index) : _removed)
        }
        if ((owner is JObject && JR.isA(owner, "Hashtable"))) {
            return (owner).get(path)
        }
        if ((_dynamic.containsKey(owner) && _dynamic.get(owner).containsKey(path))) {
            return _dynamic.get(owner).get(path)
        }
        var field = this.field(owner, path)
        if ((field == null)) {
            if ((owner is GDVariableNames)) {
                var value = (owner).getVariableByName(path)
                if ((value != GDVariableNameUtil.getInstance().NOT_FOUND)) {
                    return value
                }
            }
            return _removed
        }
        return field.get(owner)
    }
    

    has(owner, path) {
        if ((JR.indexOf(path, ".".bytes[0]) > 0)) {
            var dot = JR.indexOf(path, ".".bytes[0])
            return (this.has(owner, JR.substring(path, 0, dot)) && this.has(this.get(owner, JR.substring(path, 0, dot)), JR.substring(path, JR.i32(dot + 1))))
        }
        var value = this.get(owner, path)
        return ((value != _removed) && (value != null))
    }
    

    static convert(type, value) {
        if ((type == "String")) {
            return JR.objectString(value)
        }
        if ((value is Num)) {
            var number = value
            if ((type == Integer.TYPE)) {
                return JR.intValue(number)
            }
            if ((type == Long.TYPE)) {
                return JR.longValue(number)
            }
            if ((type == Float.TYPE)) {
                return JR.floatValue(number)
            }
            if ((type == Double.TYPE)) {
                return JR.doubleValue(number)
            }
            if ((type == Short.TYPE)) {
                return JR.shortValue(number)
            }
        }
        return value
    }
    

    set(owner, path, value) {
        if (path.isEmpty) {
            return
        }
        var dot = JR.indexOf(path, ".".bytes[0])
        if ((dot > 0)) {
            var name = JR.substring(path, 0, dot)
            if (!this.has(owner, name)) {
                this.set(owner, name, HashMap.new())
            }
            this.set(this.get(owner, name), JR.substring(path, JR.i32(dot + 1)), value)
            return
        }
        if (((JR.className(owner).isArray() && Character.isDigit(JR.charAt(path, 0))) && (value != _removed))) {
            var index = JR.parseInt(path, 10)
            if (((index >= 0) && (index < Array.getLength(owner)))) {
                Array.set(owner, index, GDInstructionVariables.convert(JR.className(owner).getComponentType(), value))
                return
            }
        }
        if ((owner is JObject && JR.isA(owner, "Hashtable"))) {
            var values = owner
            if ((value == _removed)) {
                values.remove(path)
            } else {
                values.put(path, value)
            }
            return
        }
        var field = this.field(owner, path)
        if (((((field == null) && (value != _removed)) && (owner is GDVariableNames)) && (owner).setVariableByName(path, value))) {
            return
        }
        if ((((((field != null) && (value != _removed)) && !Modifier.isFinal(field.getModifiers())) && ((!field.getType().isPrimitive() || !((value is String))))) && ((!JR.className(value).isArray() || field.getType().isAssignableFrom(JR.className(value)))))) {
            field.set(owner, GDInstructionVariables.convert(field.getType(), value))
            if (_dynamic.containsKey(owner)) {
                _dynamic.get(owner).remove(path)
            }
        } else {
            this.putDynamic(owner, path, value)
        }
    }
    

    putDynamic(owner, path, value) {
        if (!_dynamic.containsKey(owner)) {
            _dynamic.put(owner, HashMap.new())
        }
        _dynamic.get(owner).put(path, value)
    }
    

    appendAll(owner, source, name) {
        var array = this.get(owner, source)
        var target = this.get(owner, name)
        if (((array is List) && (target is List))) {
            var rows = array
            var previous = target
            var joined = List.filled(JR.i32(previous.count + rows.count), null)
            JR.arraycopy(previous, 0, joined, 0, previous.count)
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < rows.count))) break
                joined[JR.i32(previous.count + index)] = Arrays.copyOf(rows[index], rows[index].count)
                }
            }
            this.set(owner, name, joined)
            return
        }
        var start = Array.getLength(target)
        var size = Array.getLength(array)
        var result = Array.newInstance(JR.className(target).getComponentType(), JR.i32(start + size))
        JR.arraycopy(target, 0, result, 0, start)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < size))) break
            var value = Array.get(array, i)
            if ((value is List)) {
                Array.set(result, JR.i32(start + i), Arrays.copyOf(value, (value).count))
            } else {
                Array.set(result, JR.i32(start + i), value)
            }
            }
        }
        this.set(owner, name, result)
    }
    

    reorder(owner, name, shuffle) {
        var array = this.get(owner, name)
        if (true) {
            var i = (Array.getLength(array) - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i - 1)
                }
                jfirst = false
                if (!((i > 0))) break
            if (shuffle) {
                var pick = JR.d2i(((JR.random() * (JR.i32(i + 1)))))
                var value = Array.get(array, i)
                Array.set(array, i, Array.get(array, pick))
                Array.set(array, pick, value)
            } else {
                var minimum = i
                if (true) {
                    var j = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            j = JR.i32(j + 1)
                        }
                        jfirst = false
                        if (!((j < i))) break
                    if ((JR.parseDouble(JR.objectString(Array.get(array, j))) < JR.parseDouble(JR.objectString(Array.get(array, minimum))))) {
                        minimum = j
                    }
                    }
                }
                var value = Array.get(array, i)
                Array.set(array, i, Array.get(array, minimum))
                Array.set(array, minimum, value)
            }
            }
        }
    }
    

    pushString(owner, path, value) {
        var current = this.get(owner, path)
        var size = (((current != null) && JR.className(current).isArray()) ? Array.getLength(current) : 0)
        var result = List.filled(JR.i32(size + 1), null)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            result[index] = JR.str(Array.get(current, index))
            }
        }
        result[size] = value
        this.set(owner, path, result)
    }
    

    removeChild(owner, path, child) {
        if (this.has(owner, path)) {
            this.set(this.get(owner, path), child, _removed)
        }
    }
    

    childKeys(owner, path) {
        if (!this.has(owner, path)) {
            return List.filled(0, null)
        }
        var value = this.get(owner, path)
        if ((value is JObject && JR.isA(value, "Hashtable"))) {
            var names = ArrayList.new()
            for (key in JR.iterable((value).keySet())) {
                names.add(JR.str(key))
            }
            return names.toArray(List.filled(0, null))
        }
        if (((JR.className(value).isArray() || (value is ArrayList)) || (value is BasicArrayList))) {
            var indices = List.filled(this.count(owner, path), null)
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < indices.count))) break
                indices[index] = JR.str(index)
                }
            }
            return indices
        }
        if ((((value is String) || (value is Boolean)) || (value is Num))) {
            return List.filled(0, null)
        }
        var names = ArrayList.new()
        for (field in JR.iterable(JR.className(value).getFields())) {
            if (!Modifier.isStatic(field.getModifiers())) {
                names.add(field.getName())
            }
        }
        return this.structureKeys(value, names.toArray(List.filled(0, null)))
    }
    

    structureKeys(structure, declared) {
        var names = ArrayList.new()
        for (name in JR.iterable(declared)) {
            if (this.has(structure, name)) {
                names.add(name)
            }
        }
        if (_dynamic.containsKey(structure)) {
            for (name in JR.iterable(_dynamic.get(structure).keySet())) {
                if ((!names.contains(name) && this.has(structure, name))) {
                    names.add(name)
                }
            }
        }
        return names.toArray(List.filled(0, null))
    }
    

    count(owner, name) {
        if (!this.has(owner, name)) {
            return 0
        }
        var value = this.get(owner, name)
        if (JR.className(value).isArray()) {
            return Array.getLength(value)
        }
        if ((value is JObject && JR.isA(value, "Hashtable"))) {
            return (value).size()
        }
        if ((value is ArrayList)) {
            return (value).size()
        }
        if ((value is BasicArrayList)) {
            return (value).size()
        }
        if ((((value is Num) || (value is String)) || (value is Boolean))) {
            return 0
        }
        var count = 0
        for (field in JR.iterable(JR.className(value).getDeclaredFields())) {
            if (((Modifier.isPublic(field.getModifiers()) && !Modifier.isStatic(field.getModifiers())) && this.has(value, field.getName()))) {
                count = JR.i32(count + 1)
            }
        }
        return count
    }
    

    removeAt(owner, path, index) {
        if (!this.has(owner, path)) {
            return
        }
        var current = this.get(owner, path)
        if (((!JR.className(current).isArray() && !((current is BasicArrayList))) && !((current is ArrayList)))) {
            return
        }
        var size = this.count(owner, path)
        var position = ((index < 0) ? (0).max(JR.i32(size + index)) : index)
        if ((position >= size)) {
            return
        }
        if ((current is ArrayList)) {
            (current).remove(position)
            return
        }
        this.resize(owner, path, position, 0, false)
    }
    

    resize(owner, name, index, number, push) {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, [number])
            }
            return
        }
        var array = this.get(owner, name)
        var size = this.count(owner, name)
        if ((!push && (((index < 0) || (index >= size))))) {
            return
        }
        if ((array is BasicArrayList)) {
            var list = array
            if (push) {
                list.add(number)
            } else {
                list.remove(index)
            }
            return
        }
        var type = JR.className(array).getComponentType()
        if ((type == null)) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Expected array " + JR.str(name)))
        }
        var result = Array.newInstance(type, (push ? JR.i32(size + 1) : JR.i32(size - 1)))
        if (push) {
            JR.arraycopy(array, 0, result, 0, size)
            Array.set(result, size, GDInstructionVariables.convert(type, number))
        } else {
            JR.arraycopy(array, 0, result, 0, index)
            JR.arraycopy(array, JR.i32(index + 1), result, index, JR.i32(JR.i32(size - index) - 1))
        }
        this.set(owner, name, result)
    }
    

    collect(owner, anyType, layers) {
        var list = JR.str(anyType) + "GDGameLayerList"
        if (this.has(owner, list)) {
            this.collectList(this.get(owner, list), layers)
        } else if (this.has(owner, JR.str(list) + "OfList")) {
            this.collectList(this.get(owner, JR.str(list) + "OfList"), layers)
        } else if ((owner is GDSceneGlobals)) {
            var state = (owner).instructions
            if (state.layerListMap.containsKey(anyType)) {
                this.collectList(state.layerListMap.get(anyType), layers)
            }
        }
    }
    

    collectList(list, layers) {
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < list.size()))) break
            var element = list.get(index)
            if ((element is GDGameLayer)) {
                layers.add(element)
            } else if ((element is BasicArrayList)) {
                this.collectList(element, layers)
            }
            }
        }
    }
}

import "../../../../java/lang/reflect/Array" for Array
import "../../../../java/lang/reflect/Modifier" for Modifier
import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/Arrays" for Arrays
import "../../../../java/util/HashMap" for HashMap
import "../../../../java/util/WeakHashMap" for WeakHashMap
import "../../../../org/allbinary/game/layer/GDGameLayer" for GDGameLayer
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../java/lang/Integer" for Integer
import "../../../../java/lang/Long" for Long
import "../../../../java/lang/Short" for Short
import "../../../../java/lang/Character" for Character
import "../../../../java/lang/Float" for Float
import "../../../../java/lang/Double" for Double
import "../../../../java/lang/Boolean" for Boolean
import "./GDVariableNames" for GDVariableNames
import "./GDVariableNameUtil" for GDVariableNameUtil
import "./GDSceneGlobals" for GDSceneGlobals

