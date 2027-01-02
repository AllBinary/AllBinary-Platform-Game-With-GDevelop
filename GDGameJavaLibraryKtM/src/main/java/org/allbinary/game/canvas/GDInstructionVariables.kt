
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import java.util.Arrays
import org.allbinary.util.BasicArrayList
import java.lang.reflect.Field
import org.allbinary.game.layer.GDGameLayer
import java.util.HashMap
import java.lang.reflect.Modifier
import java.util.WeakHashMap

open class GDInstructionVariables : java.lang.Object {
    companion object {
        private fun convert(type: Class<*>?, value: Any?): Any? {
            if (type === String::class.java) {
                return value!!.toString()
            }
            if (value is Number) {
                val number: Number? = value as Number?
                if (type === java.lang.Integer.TYPE) {
                    return number!!.toInt()
                }
                if (type === java.lang.Long.TYPE) {
                    return number!!.toLong()
                }
                if (type === java.lang.Float.TYPE) {
                    return number!!.toFloat()
                }
                if (type === java.lang.Double.TYPE) {
                    return number!!.toDouble()
                }
                if (type === java.lang.Short.TYPE) {
                    return number!!.toShort()
                }
            }
            return value
        }

    }

    constructor() : super()

    private val dynamic: WeakHashMap<Any?, HashMap<String?, Any?>?> = WeakHashMap<Any?, HashMap<String?, Any?>?>()

    private val fields: HashMap<Class<*>?, HashMap<String?, Field?>?> = HashMap<Class<*>?, HashMap<String?, Field?>?>()

    private val removed: Any = java.lang.Object()

    open fun reset() {
        this.dynamic.clear()
    }

    private fun field(owner: Any?, key: String?): Field? {
        val type: Class<*> = (owner!! as java.lang.Object).getClass()
        if (!this.fields.containsKey(type)) {
            val names: HashMap<String?, Field?> = HashMap<String?, Field?>()
            for (field in type.getFields()!!) {
                if (!Modifier.isStatic(field!!.getModifiers())) {
                    val previous: Field? = names.get(field!!.getName())
                    if (previous == null || previous!!.getDeclaringClass()!!.isAssignableFrom(field!!.getDeclaringClass())) {
                        names.put(field!!.getName(), field)
                    }
                }
            }
            this.fields.put(type, names)
        }
        if (!key!!.isEmpty() && java.lang.Character.isDigit(key!![0])) {
            return this.fields.get(type)!!.get("_" + key)
        }
        return this.fields.get(type)!!.get(key)
    }

    open fun get(owner: Any?, path: String?): Any? {
        if (owner == null || owner === this.removed) {
            return this.removed
        }
        val dot: Int = (path!! as java.lang.String).indexOf(46)
        if (dot > 0) {
            return this.get(this.get(owner, path!!.substring(0, dot)), path!!.substring(dot + 1))
        }
        if ((owner!! as java.lang.Object).getClass().isArray() && !path!!.isEmpty() && java.lang.Character.isDigit(path!![0])) {
            val index: Int = java.lang.Integer.parseInt(path)
            if (index >= 0 && index < java.lang.reflect.Array.getLength(owner)) {
                return java.lang.reflect.Array.get(owner, index)
            }
        }
        if ((owner is ArrayList<*> || owner is BasicArrayList) && !path!!.isEmpty() && java.lang.Character.isDigit(path!![0])) {
            val index_1: Int = java.lang.Integer.parseInt(path)
            if (owner is ArrayList<*>) {
                val list: ArrayList<*>? = owner as ArrayList<*>?
                return if (index_1 < list!!.size) list!!.get(index_1) else this.removed
            }
            val list_1: BasicArrayList? = owner as BasicArrayList?
            return if (index_1 < list_1!!.size()) list_1!!.get(index_1) else this.removed
        }
        if (owner is MutableMap<*, *>) {
            return (owner as MutableMap<*, *>?)!!.get(path)
        }
        if (this.dynamic.containsKey(owner) && this.dynamic.get(owner)!!.containsKey(path)) {
            return this.dynamic.get(owner)!!.get(path)
        }
        val field: Field? = this.field(owner, path)
        if (field == null) {
            if (owner is GDVariableNames) {
                val value: Any? = (owner as GDVariableNames?)!!.getVariableByName(path)
                if (value !== GDVariableNameUtil.getInstance()!!.NOT_FOUND) {
                    return value
                }
            }
            return this.removed
        }
        return field!!.get(owner)
    }

    open fun has(owner: Any?, path: String?): Boolean {
        if ((path!! as java.lang.String).indexOf(46) > 0) {
            val dot: Int = (path!! as java.lang.String).indexOf(46)
            return this.has(owner, path!!.substring(0, dot)) && this.has(this.get(owner, path!!.substring(0, dot)), path!!.substring(dot + 1))
        }
        val value: Any? = this.get(owner, path)
        return value !== this.removed && value != null
    }

    open fun set(owner: Any?, path: String?, value: Any?) {
        if (path!!.isEmpty()) {
            return
        }
        val dot: Int = (path!! as java.lang.String).indexOf(46)
        if (dot > 0) {
            val name: String = path!!.substring(0, dot)
            if (!this.has(owner, name)) {
                this.set(owner, name, HashMap<String?, Any?>())
            }
            this.set(this.get(owner, name), path!!.substring(dot + 1), value)
            return
        }
        if ((owner!! as java.lang.Object).getClass().isArray() && java.lang.Character.isDigit(path!![0]) && value !== this.removed) {
            val index: Int = java.lang.Integer.parseInt(path)
            if (index >= 0 && index < java.lang.reflect.Array.getLength(owner)) {
                java.lang.reflect.Array.set(owner, index, GDInstructionVariables.convert((owner!! as java.lang.Object).getClass().getComponentType(), value))
                return
            }
        }
        if (owner is MutableMap<*, *>) {
            val values: MutableMap<String?, Any?>? = owner as MutableMap<String?, Any?>?
            if (value === this.removed) {
                values!!.remove(path)
            } else {
                values!!.put(path, value)
            }
            return
        }
        val field: Field? = this.field(owner, path)
        if (field == null && value !== this.removed && owner is GDVariableNames && (owner as GDVariableNames?)!!.setVariableByName(path, value)) {
            return
        }
        if (field != null && value !== this.removed && !Modifier.isFinal(field!!.getModifiers()) && (!field!!.getType()!!.isPrimitive() || !(value is String)) && (!(value!! as java.lang.Object).getClass().isArray() || field!!.getType()!!.isAssignableFrom((value!! as java.lang.Object).getClass()))) {
            field!!.set(owner, GDInstructionVariables.convert(field!!.getType(), value))
            if (this.dynamic.containsKey(owner)) {
                this.dynamic.get(owner)!!.remove(path)
            }
        } else {
            this.putDynamic(owner, path, value)
        }
    }

    open fun putDynamic(owner: Any?, path: String?, value: Any?) {
        if (!this.dynamic.containsKey(owner)) {
            this.dynamic.put(owner, HashMap<String?, Any?>())
        }
        this.dynamic.get(owner)!!.put(path, value)
    }

    open fun appendAll(owner: Any?, source: String?, name: String?) {
        val array: Any? = this.get(owner, source)
        val target: Any? = this.get(owner, name)
        if (array is Array<*> && target is Array<*>) {
            val rows: Array<Array<String?>?>? = array as Array<Array<String?>?>?
            val previous: Array<Array<String?>?>? = target as Array<Array<String?>?>?
            val joined: Array<Array<String?>?> = arrayOfNulls<Array<String?>>(previous!!.size + rows!!.size)
            System.arraycopy(previous, 0, joined, 0, previous!!.size)
            var index: Int = 0
            while (index < rows!!.size) {
                joined[previous!!.size + index] = Arrays.copyOf(rows!![index], rows!![index]!!.size)
                index++
            }
            this.set(owner, name, joined)
            return
        }
        val start: Int = java.lang.reflect.Array.getLength(target)
        val size: Int = java.lang.reflect.Array.getLength(array)
        val result: Any? = java.lang.reflect.Array.newInstance((target!! as java.lang.Object).getClass().getComponentType(), start + size)
        System.arraycopy(target, 0, result, 0, start)
        var i: Int = 0
        while (i < size) {
            val value: Any? = java.lang.reflect.Array.get(array, i)
            if (value is Array<*>) {
                java.lang.reflect.Array.set(result, start + i, Arrays.copyOf(value as Array<String?>?, (value as Array<String?>?)!!.size))
            } else {
                java.lang.reflect.Array.set(result, start + i, value)
            }
            i++
        }
        this.set(owner, name, result)
    }

    open fun reorder(owner: Any?, name: String?, shuffle: Boolean) {
        val array: Any? = this.get(owner, name)
        var i: Int = java.lang.reflect.Array.getLength(array) - 1
        while (i > 0) {
            if (shuffle) {
                val pick: Int = (Math.random() * (i + 1).toDouble()).toInt()
                val value: Any? = java.lang.reflect.Array.get(array, i)
                java.lang.reflect.Array.set(array, i, java.lang.reflect.Array.get(array, pick))
                java.lang.reflect.Array.set(array, pick, value)
            } else {
                var minimum: Int = i
                var j: Int = 0
                while (j < i) {
                    if (java.lang.Double.parseDouble(java.lang.reflect.Array.get(array, j)!!.toString()) < java.lang.Double.parseDouble(java.lang.reflect.Array.get(array, minimum)!!.toString())) {
                        minimum = j
                    }
                    j++
                }
                val value_1: Any? = java.lang.reflect.Array.get(array, i)
                java.lang.reflect.Array.set(array, i, java.lang.reflect.Array.get(array, minimum))
                java.lang.reflect.Array.set(array, minimum, value_1)
            }
            i--
        }
    }

    open fun pushString(owner: Any?, path: String?, value: String?) {
        val current: Any? = this.get(owner, path)
        val size: Int = if (current != null && (current!! as java.lang.Object).getClass().isArray()) java.lang.reflect.Array.getLength(current) else 0
        val result: Array<String?> = arrayOfNulls<String>(size + 1)
        var index: Int = 0
        while (index < size) {
            result[index] = java.lang.String.valueOf(java.lang.reflect.Array.get(current, index))
            index++
        }
        result[size] = value
        this.set(owner, path, result)
    }

    open fun removeChild(owner: Any?, path: String?, child: String?) {
        if (this.has(owner, path)) {
            this.set(this.get(owner, path), child, this.removed)
        }
    }

    open fun childKeys(owner: Any?, path: String?): Array<String?>? {
        if (!this.has(owner, path)) {
            return arrayOfNulls<String>(0)
        }
        val value: Any? = this.get(owner, path)
        if (value is MutableMap<*, *>) {
            val names: ArrayList<String?> = ArrayList<String?>()
            for (key in (value as MutableMap<*, *>?)!!.keys) {
                names.add(java.lang.String.valueOf(key))
            }
            return (names as java.util.Collection<Any?>).toArray(arrayOfNulls<String>(0)) as Array<String?>
        }
        if ((value!! as java.lang.Object).getClass().isArray() || value is ArrayList<*> || value is BasicArrayList) {
            val indices: Array<String?> = arrayOfNulls<String>(this.count(owner, path))
            var index: Int = 0
            while (index < indices.size) {
                indices[index] = java.lang.Integer.toString(index)
                index++
            }
            return indices
        }
        if (value is String || value is Boolean || value is Number) {
            return arrayOfNulls<String>(0)
        }
        val names_1: ArrayList<String?> = ArrayList<String?>()
        for (field in (value!! as java.lang.Object).getClass().getFields()!!) {
            if (!Modifier.isStatic(field!!.getModifiers())) {
                names_1.add(field!!.getName())
            }
        }
        return this.structureKeys(value, (names_1 as java.util.Collection<Any?>).toArray(arrayOfNulls<String>(0)) as Array<String?>)
    }

    open fun structureKeys(structure: Any?, declared: Array<String?>?): Array<String?>? {
        val names: ArrayList<String?> = ArrayList<String?>()
        for (name in declared!!) {
            if (this.has(structure, name)) {
                names.add(name)
            }
        }
        if (this.dynamic.containsKey(structure)) {
            for (name_1 in this.dynamic.get(structure)!!.keys) {
                if (!names.contains(name_1) && this.has(structure, name_1)) {
                    names.add(name_1)
                }
            }
        }
        return (names as java.util.Collection<Any?>).toArray(arrayOfNulls<String>(0)) as Array<String?>
    }

    open fun count(owner: Any?, name: String?): Int {
        if (!this.has(owner, name)) {
            return 0
        }
        val value: Any? = this.get(owner, name)
        if ((value!! as java.lang.Object).getClass().isArray()) {
            return java.lang.reflect.Array.getLength(value)
        }
        if (value is MutableMap<*, *>) {
            return (value as MutableMap<*, *>?)!!.size
        }
        if (value is ArrayList<*>) {
            return (value as ArrayList<*>?)!!.size
        }
        if (value is BasicArrayList) {
            return (value as BasicArrayList?)!!.size()
        }
        if (value is Number || value is String || value is Boolean) {
            return 0
        }
        var count: Int = 0
        for (field in (value!! as java.lang.Object).getClass().getDeclaredFields()!!) {
            if (Modifier.isPublic(field!!.getModifiers()) && !Modifier.isStatic(field!!.getModifiers()) && this.has(value, field!!.getName())) {
                count++
            }
        }
        return count
    }

    open fun removeAt(owner: Any?, path: String?, index: Int) {
        if (!this.has(owner, path)) {
            return
        }
        val current: Any? = this.get(owner, path)
        if (!(current!! as java.lang.Object).getClass().isArray() && !(current is BasicArrayList) && !(current is ArrayList<*>)) {
            return
        }
        val size: Int = this.count(owner, path)
        val position: Int = if (index < 0) Math.max(0, size + index) else index
        if (position >= size) {
            return
        }
        if (current is ArrayList<*>) {
            (current as ArrayList<*>?)!!.removeAt(position)
            return
        }
        this.resize(owner, path, position, 0.0, false)
    }

    open fun resize(owner: Any?, name: String?, index: Int, number: Double, push: Boolean) {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, doubleArrayOf(number))
            }
            return
        }
        val array: Any? = this.get(owner, name)
        val size: Int = this.count(owner, name)
        if (!push && (index < 0 || index >= size)) {
            return
        }
        if (array is BasicArrayList) {
            val list: BasicArrayList? = array as BasicArrayList?
            if (push) {
                list!!.add(java.lang.Double.valueOf(number)!!)
            } else {
                list!!.remove(index)
            }
            return
        }
        val type: Class<*>? = (array!! as java.lang.Object).getClass().getComponentType()
        if (type == null) {
            throw IllegalArgumentException("Expected array " + name)
        }
        val result: Any? = java.lang.reflect.Array.newInstance(type, if (push) size + 1 else size - 1)
        if (push) {
            System.arraycopy(array, 0, result, 0, size)
            java.lang.reflect.Array.set(result, size, GDInstructionVariables.convert(type, number))
        } else {
            System.arraycopy(array, 0, result, 0, index)
            System.arraycopy(array, index + 1, result, index, size - index - 1)
        }
        this.set(owner, name, result)
    }

    open fun collect(owner: Any?, anyType: String?, layers: ArrayList<GDGameLayer?>?) {
        val list: String = anyType + "GDGameLayerList"
        if (this.has(owner, list)) {
            this.collectList(this.get(owner, list) as BasicArrayList?, layers)
        } else if (this.has(owner, list + "OfList")) {
            this.collectList(this.get(owner, list + "OfList") as BasicArrayList?, layers)
        } else if (owner is GDSceneGlobals) {
            val state: GDInstructionState = (owner as GDSceneGlobals?)!!.instructions
            if (state.layerListMap.containsKey(anyType)) {
                this.collectList(state.layerListMap.get(anyType), layers)
            }
        }
    }

    open fun collectList(list: BasicArrayList?, layers: ArrayList<GDGameLayer?>?) {
        var index: Int = 0
        while (index < list!!.size()) {
            val element: Any = list!!.get(index)
            if (element is GDGameLayer) {
                layers!!.add(element as GDGameLayer)
            } else if (element is BasicArrayList) {
                this.collectList(element as BasicArrayList, layers)
            }
            index++
        }
    }

}


