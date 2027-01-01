/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.lang.reflect.Field
import _root_.java.lang.reflect.Modifier
import _root_.java.util.ArrayList
import _root_.java.util.Arrays
import _root_.java.util.HashMap
import _root_.java.util.Map
import _root_.java.util.WeakHashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.util.BasicArrayList

/** Bind dynamic GDevelop variable paths to public fields on generated objects.  * Members added at runtime have no generated field and live with their owner. */
final class GDInstructionVariables {
    import _root_.org.allbinary.game.canvas.GDInstructionVariables.{*}

    private val dynamic : WeakHashMap[Object, HashMap[String, Object]] = new WeakHashMap()

    private val fields : HashMap[Class[?], HashMap[String, Field]] = new HashMap()

    private val removed : Object = new Object()

    def reset() : Unit = {
        this.dynamic.clear()
    }

    private def field(owner : Object, key : String) : Field = {
        val `type` : Class[?] = owner.getClass()
        if (!this.fields.containsKey(`type`)) {
            val names : HashMap[String, Field] = new HashMap()

            {
                val array_N90439 = `type`.getFields()
                var index_N90439 : Int = 0
                while (index_N90439 < array_N90439.length) {
                    val field : Field = array_N90439(index_N90439)
                    index_N90439 += 1
                    if (!Modifier.isStatic(field.getModifiers())) {
                        // A generated object variable can shadow a field inherited from GDObject.
                        val previous : Field = names.get(field.getName())
                        if ((previous == null) || previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass())) {
                            names.put(field.getName(), field)
                        }
                    }
                }
            }
            this.fields.put(`type`, names)
        }
        if (!key.isEmpty() && Character.isDigit(key.charAt(0))) {
            return this.fields.get(`type`).get("_" + key)
        }
        return this.fields.get(`type`).get(key)
    }

    def get(owner : Object, path : String) : Object = {
        // A missing intermediate key cannot supply a child field (for example a new inventory item).
        if ((owner == null) || (owner eq this.removed)) {
            return this.removed
        }
        val dot : Int = path.indexOf('.')
        if (dot > 0) {
            return this.get(this.get(owner, path.substring(0, dot)), path.substring(dot + 1))
        }
        if ((owner.getClass().isArray() && !path.isEmpty()) && Character.isDigit(path.charAt(0))) {
            val index : Int = Integer.parseInt(path)
            if ((index >= 0) && (index < _root_.java.lang.reflect.Array.getLength(owner))) {
                return _root_.java.lang.reflect.Array.get(owner, index)
            }
        }
        if (((owner.isInstanceOf[ArrayList[Object]] || owner.isInstanceOf[BasicArrayList]) && !path.isEmpty()) && Character.isDigit(path.charAt(0))) {
            val index : Int = Integer.parseInt(path)
            if (owner.isInstanceOf[ArrayList[Object]]) {
                val list : ArrayList[? <: Object] = owner.asInstanceOf[ArrayList[? <: Object]]
                return (if (index < list.size()) list.get(index) else this.removed)
            }
            val list : BasicArrayList = owner.asInstanceOf[BasicArrayList]
            return (if (index < list.size()) list.get(index) else this.removed)
        }
        if (owner.isInstanceOf[Map[Object, Object]]) {
            return (owner.asInstanceOf[Map[? <: Object, ? <: Object]]).get(path)
        }
        if (this.dynamic.containsKey(owner) && this.dynamic.get(owner).containsKey(path)) {
            return this.dynamic.get(owner).get(path).asInstanceOf[Object]
        }
        val field : Field = this.field(owner, path)
        if (field == null) {
            if (owner.isInstanceOf[GDVariableNames]) {
                val value : Object = (owner.asInstanceOf[GDVariableNames]).getVariableByName(path)
                if (value ne GDVariableNameUtil.getInstance().NOT_FOUND) {
                    return value
                }
            }
            return this.removed
        }
        return field.get(owner)
    }

    def has(owner : Object, path : String) : Boolean = {
        if (path.indexOf('.') > 0) {
            val dot : Int = path.indexOf('.')
            return this.has(owner, path.substring(0, dot)) && this.has(this.get(owner, path.substring(0, dot)), path.substring(dot + 1))
        }
        val value : Object = this.get(owner, path)
        return (value ne this.removed) && (value != null)
    }

    def set(owner : Object, path : String, value : Object) : Unit = {
        if (path.isEmpty()) {
            return
        }
        val dot : Int = path.indexOf('.')
        if (dot > 0) {
            val name : String = path.substring(0, dot)
            if (!this.has(owner, name)) {
                this.set(owner, name, new HashMap[String, Object]())
            }
            this.set(this.get(owner, name), path.substring(dot + 1), value)
            return
        }
        if ((owner.getClass().isArray() && Character.isDigit(path.charAt(0))) && (value ne this.removed)) {
            val index : Int = Integer.parseInt(path)
            if ((index >= 0) && (index < _root_.java.lang.reflect.Array.getLength(owner))) {
                _root_.java.lang.reflect.Array.set(owner, index, GDInstructionVariables.convert(owner.getClass().getComponentType(), value))
                return
            }
        }
        if (owner.isInstanceOf[Map[Object, Object]]) {
            val values : Map[String, Object] = owner.asInstanceOf[Map[String, Object]]
            if (value eq this.removed) {
                values.remove(path)
            } else {
                values.put(path, value)
            }
            return
        }
        val field : Field = this.field(owner, path)
        if ((((field == null) && (value ne this.removed)) && owner.isInstanceOf[GDVariableNames]) && (owner.asInstanceOf[GDVariableNames]).setVariableByName(path, value)) {
            return
        }
        if (((((field != null) && (value ne this.removed)) && !Modifier.isFinal(field.getModifiers())) && (!field.getType().isPrimitive() || !(value.isInstanceOf[String]))) && (!value.getClass().isArray() || field.getType().isAssignableFrom(value.getClass()))) {
            field.set(owner, GDInstructionVariables.convert(field.getType(), value))
            if (this.dynamic.containsKey(owner)) {
                this.dynamic.get(owner).remove(path)
            }
        } else {
            this.putDynamic(owner, path, value)
        }
    }

    def putDynamic(owner : Object, path : String, value : Object) : Unit = {
        if (!this.dynamic.containsKey(owner)) {
            this.dynamic.put(owner, new HashMap[String, Object]())
        }
        this.dynamic.get(owner).put(path, value)
    }

    def appendAll(owner : Object, source : String, name : String) : Unit = {
        val array : Object = this.get(owner, source)
        val target : Object = this.get(owner, name)
        if (array.isInstanceOf[Array[Array[String]]] && target.isInstanceOf[Array[Array[String]]]) {
            val rows : Array[Array[String]] = array.asInstanceOf[Array[Array[String]]]
            val previous : Array[Array[String]] = target.asInstanceOf[Array[Array[String]]]
            val joined : Array[Array[String]] = new Array[Array[String]](previous.length + rows.length)
            System.arraycopy(previous, 0, joined, 0, previous.length)

            {
                var index : Int = 0
                while (index < rows.length) {
                    joined(previous.length + index) = Arrays.copyOf(rows(index), rows(index).length)
                    index += 1
                }
            }
            this.set(owner, name, joined)
            return
        }
        val start : Int = _root_.java.lang.reflect.Array.getLength(target)
        val size : Int = _root_.java.lang.reflect.Array.getLength(array)
        val result : Object = _root_.java.lang.reflect.Array.newInstance(target.getClass().getComponentType(), start + size)
        System.arraycopy(target, 0, result, 0, start)

        {
            var i : Int = 0
            while (i < size) {
                val value : Object = _root_.java.lang.reflect.Array.get(array, i)
                if (value.isInstanceOf[Array[String]]) {
                    _root_.java.lang.reflect.Array.set(result, start + i, Arrays.copyOf(value.asInstanceOf[Array[String]], (value.asInstanceOf[Array[String]]).length))
                } else {
                    _root_.java.lang.reflect.Array.set(result, start + i, value)
                }
                i += 1
            }
        }
        this.set(owner, name, result)
    }

    def reorder(owner : Object, name : String, shuffle : Boolean) : Unit = {
        val array : Object = this.get(owner, name)

        {
            var i : Int = _root_.java.lang.reflect.Array.getLength(array) - 1
            while (i > 0) {
                if (shuffle) {
                    val pick : Int = (Math.random() * (i + 1)).toInt
                    val value : Object = _root_.java.lang.reflect.Array.get(array, i)
                    _root_.java.lang.reflect.Array.set(array, i, _root_.java.lang.reflect.Array.get(array, pick))
                    _root_.java.lang.reflect.Array.set(array, pick, value)
                } else {
                    var minimum : Int = i

                    {
                        var j : Int = 0
                        while (j < i) {
                            if (_root_.java.lang.Double.parseDouble(_root_.java.lang.reflect.Array.get(array, j).toString()) < _root_.java.lang.Double.parseDouble(_root_.java.lang.reflect.Array.get(array, minimum).toString())) {
                                minimum = j
                            }
                            j += 1
                        }
                    }
                    val value : Object = _root_.java.lang.reflect.Array.get(array, i)
                    _root_.java.lang.reflect.Array.set(array, i, _root_.java.lang.reflect.Array.get(array, minimum))
                    _root_.java.lang.reflect.Array.set(array, minimum, value)
                }
                i -= 1
            }
        }
    }

    def pushString(owner : Object, path : String, value : String) : Unit = {
        val current : Object = this.get(owner, path)
        val size : Int = (if ((current != null) && current.getClass().isArray()) _root_.java.lang.reflect.Array.getLength(current) else 0)
        val result : Array[String] = new Array[String](size + 1)

        {
            var index : Int = 0
            while (index < size) {
                result(index) = String.valueOf(_root_.java.lang.reflect.Array.get(current, index))
                index += 1
            }
        }
        result(size) = value
        this.set(owner, path, result)
    }

    def removeChild(owner : Object, path : String, child : String) : Unit = {
        if (this.has(owner, path)) {
            this.set(this.get(owner, path), child, this.removed)
        }
    }

    def childKeys(owner : Object, path : String) : Array[String] = {
        if (!this.has(owner, path)) {
            return new Array[String](0)
        }
        val value : Object = this.get(owner, path)
        if (value.isInstanceOf[Map[Object, Object]]) {
            val names : ArrayList[String] = new ArrayList()

            {
                val iterator_N99340 = (value.asInstanceOf[Map[? <: Object, ? <: Object]]).keySet().iterator()
                while (iterator_N99340.hasNext()) {
                    val key : Object = iterator_N99340.next().asInstanceOf[Object]
                    names.add(String.valueOf(key))
                }
            }
            return names.toArray(new Array[String](0))
        }
        if ((value.getClass().isArray() || value.isInstanceOf[ArrayList[Object]]) || value.isInstanceOf[BasicArrayList]) {
            val indices : Array[String] = new Array[String](this.count(owner, path))

            {
                var index : Int = 0
                while (index < indices.length) {
                    indices(index) = Integer.toString(index)
                    index += 1
                }
            }
            return indices
        }
        if ((value.isInstanceOf[String] || value.isInstanceOf[_root_.java.lang.Boolean]) || value.isInstanceOf[Number]) {
            return new Array[String](0)
        }
        val names : ArrayList[String] = new ArrayList()

        {
            val array_N100011 = value.getClass().getFields()
            var index_N100011 : Int = 0
            while (index_N100011 < array_N100011.length) {
                val field : Field = array_N100011(index_N100011)
                index_N100011 += 1
                if (!Modifier.isStatic(field.getModifiers())) {
                    names.add(field.getName())
                }
            }
        }
        return this.structureKeys(value, names.toArray(new Array[String](0)).asInstanceOf[Array[String]])
    }

    def structureKeys(structure : Object, declared : Array[String]) : Array[String] = {
        val names : ArrayList[String] = new ArrayList()

        {
            val array_N100383 = declared
            var index_N100383 : Int = 0
            while (index_N100383 < array_N100383.length) {
                val name : String = array_N100383(index_N100383)
                index_N100383 += 1
                if (this.has(structure, name)) {
                    names.add(name)
                }
            }
        }
        if (this.dynamic.containsKey(structure)) {

            {
                val iterator_N100542 = this.dynamic.get(structure).keySet().iterator()
                while (iterator_N100542.hasNext()) {
                    val name : String = iterator_N100542.next().asInstanceOf[String]
                    if (!names.contains(name) && this.has(structure, name)) {
                        names.add(name)
                    }
                }
            }
        }
        return names.toArray(new Array[String](0))
    }

    def count(owner : Object, name : String) : Int = {
        if (!this.has(owner, name)) {
            return 0
        }
        val value : Object = this.get(owner, name)
        if (value.getClass().isArray()) {
            return _root_.java.lang.reflect.Array.getLength(value)
        }
        if (value.isInstanceOf[Map[Object, Object]]) {
            return (value.asInstanceOf[Map[? <: Object, ? <: Object]]).size()
        }
        if (value.isInstanceOf[ArrayList[Object]]) {
            return (value.asInstanceOf[ArrayList[? <: Object]]).size()
        }
        if (value.isInstanceOf[BasicArrayList]) {
            return (value.asInstanceOf[BasicArrayList]).size()
        }
        if ((value.isInstanceOf[Number] || value.isInstanceOf[String]) || value.isInstanceOf[_root_.java.lang.Boolean]) {
            return 0
        }
        var count : Int = 0

        {
            val array_N101390 = value.getClass().getDeclaredFields()
            var index_N101390 : Int = 0
            while (index_N101390 < array_N101390.length) {
                val field : Field = array_N101390(index_N101390)
                index_N101390 += 1
                if ((Modifier.isPublic(field.getModifiers()) && !Modifier.isStatic(field.getModifiers())) && this.has(value, field.getName())) {
                    count += 1
                }
            }
        }
        return count
    }

    def removeAt(owner : Object, path : String, index : Int) : Unit = {
        if (!this.has(owner, path)) {
            return
        }
        val current : Object = this.get(owner, path)
        if ((!current.getClass().isArray() && !(current.isInstanceOf[BasicArrayList])) && !(current.isInstanceOf[ArrayList[Object]])) {
            return
        }
        val size : Int = this.count(owner, path)
        val position : Int = (if (index < 0) Math.max(0, size + index) else index)
        if (position >= size) {
            return
        }
        if (current.isInstanceOf[ArrayList[Object]]) {
            (current.asInstanceOf[ArrayList[? <: Object]]).remove(position)
            return
        }
        this.resize(owner, path, position, 0, false)
    }

    def resize(owner : Object, name : String, index : Int, number : Double, push : Boolean) : Unit = {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, Array[Double](number))
            }
            return
        }
        val array : Object = this.get(owner, name)
        val size : Int = this.count(owner, name)
        if (!push && ((index < 0) || (index >= size))) {
            return
        }
        if (array.isInstanceOf[BasicArrayList]) {
            val list : BasicArrayList = array.asInstanceOf[BasicArrayList]
            if (push) {
                list.add(_root_.java.lang.Double.valueOf(number))
            } else {
                list.remove(Integer.valueOf(index))
            }
            return
        }
        val `type` : Class[?] = array.getClass().getComponentType()
        if (`type` == null) {
            throw new IllegalArgumentException("Expected array " + name)
        }
        val result : Object = _root_.java.lang.reflect.Array.newInstance(`type`, (if (push) size + 1 else size - 1))
        if (push) {
            System.arraycopy(array, 0, result, 0, size)
            _root_.java.lang.reflect.Array.set(result, size, GDInstructionVariables.convert(`type`, _root_.java.lang.Double.valueOf(number)))
        } else {
            System.arraycopy(array, 0, result, 0, index)
            System.arraycopy(array, index + 1, result, index, (size - index) - 1)
        }
        this.set(owner, name, result)
    }

    def collect(owner : Object, anyType : String, layers : ArrayList[GDGameLayer]) : Unit = {
        val list : String = anyType + "GDGameLayerList"
        if (this.has(owner, list)) {
            this.collectList(this.get(owner, list).asInstanceOf[BasicArrayList], layers)
        } else if (this.has(owner, list + "OfList")) {
            this.collectList(this.get(owner, list + "OfList").asInstanceOf[BasicArrayList], layers)
        } else if (owner.isInstanceOf[GDSceneGlobals]) {
            // GWT cannot enumerate fields. Use the same registered lists for picks and expressions.
            val state : GDInstructionState = (owner.asInstanceOf[GDSceneGlobals]).instructions
            if (state.layerListMap.containsKey(anyType)) {
                this.collectList(state.layerListMap.get(anyType), layers)
            }
        }
    }

    def collectList(list : BasicArrayList, layers : ArrayList[GDGameLayer]) : Unit = {

        {
            var index : Int = 0
            while (index < list.size()) {
                val element : Object = list.get(index)
                if (element.isInstanceOf[GDGameLayer]) {
                    layers.add(element.asInstanceOf[GDGameLayer])
                } else if (element.isInstanceOf[BasicArrayList]) {
                    this.collectList(element.asInstanceOf[BasicArrayList], layers)
                }
                index += 1
            }
        }
    }

}

object GDInstructionVariables {
    private def convert(`type` : Class[?], value : Object) : Object = {
        if (`type` eq classOf[String]) {
            return value.toString()
        }
        if (value.isInstanceOf[Number]) {
            val number : Number = value.asInstanceOf[Number]
            if (`type` eq Integer.TYPE) {
                return Integer.valueOf(number.intValue())
            }
            if (`type` eq _root_.java.lang.Long.TYPE) {
                return _root_.java.lang.Long.valueOf(number.longValue())
            }
            if (`type` eq _root_.java.lang.Float.TYPE) {
                return _root_.java.lang.Float.valueOf(number.floatValue())
            }
            if (`type` eq _root_.java.lang.Double.TYPE) {
                return _root_.java.lang.Double.valueOf(number.doubleValue())
            }
            if (`type` eq _root_.java.lang.Short.TYPE) {
                return _root_.java.lang.Short.valueOf(number.shortValue())
            }
        }
        return value
    }

}


