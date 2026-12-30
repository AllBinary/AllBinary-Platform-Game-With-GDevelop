// Generated Code Do Not Modify
package org.allbinary.game.canvas;

//import java.lang.reflect.Array;
import jre.lang.reflect.Field;
//import java.lang.reflect.Modifier;
import jre.util.ArrayList;
import jre.util.Arrays;
import jre.util.HashMap;
import jre.util.Map;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

class GDInstructionVariables {
    private final dynamic_ : WeakHashMap<Any, HashMap<String, Any>> = new WeakHashMap();
    private final fields : HashMap<Class<Dynamic>, HashMap<String, Field>> = new HashMap();
    private final removed : Any = {};
    public function reset() : Void {
        this.dynamic_.clear();
    }

    private function field(owner : Any, key : String) : Field {
        final type : Class<Dynamic> = std.Type.getClass(owner);
        if (!this.fields.containsKey(type)) {
            final names : HashMap<String, Field> = new HashMap();
            for (jforeachN66252 in jre.lang.JavaIterable.of(jre.lang.JavaClass.getFields(type))) {
                var field : Field = jforeachN66252;
                if (!jre.lang.reflect.Modifier.isStatic(field.getModifiers())
            ) {
                    final previous : Field = names.get(field.getName());
                    if (previous == null || jre.lang.JavaClass.isAssignableFrom(previous.getDeclaringClass(), field.getDeclaringClass())
            ) {
                        names.put(field.getName(), field);
                    }
                }
            }
            this.fields.put(type, names);
        }
        if (!(key.length == 0) && (key.charCodeAt(0) >= "0".code && key.charCodeAt(0) <= "9".code)) {
            return this.fields.get(type).get("_" + key);
        }
        return this.fields.get(type).get(key);
    }

    // throws Exception
    public function get(owner : Any, path : String) : Any {
        if (owner == null || owner == this.removed) {
            return this.removed;
        }
        final dot : Int = path.indexOf(String.fromCharCode(".".code));
        if (dot > 0) {
            return this.get(this.get(owner, path.substring(0, dot)), path.substring(dot + 1));
        }
        if (jre.lang.JavaClass.isArray(std.Type.getClass(owner)) && !(path.length == 0) && (path.charCodeAt(0) >= "0".code && path.charCodeAt(0) <= "9".code)) {
            final index : Int = jre.lang.Integer.parseInt(path);
            if (index >= 0 && index < jre.lang.reflect.JavaArray.getLength(owner)
            ) {
                return jre.lang.reflect.JavaArray.get(owner, index)
            ;
            }
        }
        if ((Std.isOfType(owner, ArrayList) || Std.isOfType(owner, BasicArrayList)) && !(path.length == 0) && (path.charCodeAt(0) >= "0".code && path.charCodeAt(0) <= "9".code)) {
            final index : Int = jre.lang.Integer.parseInt(path);
            if (Std.isOfType(owner, ArrayList)) {
                final list : ArrayList<Dynamic> = (cast owner : ArrayList<Dynamic>);
                return (index < list.size() ? list.get(index) : this.removed);
            }
            final list : BasicArrayList = (cast owner : BasicArrayList);
            return (index < list.size() ? list.get(index) : this.removed);
        }
        if (Std.isOfType(owner, Map)) {
            return ((cast owner : Map<Dynamic, Dynamic>)).get(path);
        }
        if (this.dynamic_.containsKey(owner) && this.dynamic_.get(owner).containsKey(path)) {
            return this.dynamic_.get(owner).get(path);
        }
        final field : Field = this.field(owner, path);
        if (field == null) {
            if (Std.isOfType(owner, GDVariableNames)) {
                final value : Any = ((cast owner : GDVariableNames)).getVariableByName(path);
                if (value != GDVariableNameUtil.getInstance().NOT_FOUND) {
                    return value;
                }
            }
            return this.removed;
        }
        return field.get(owner);
    }

    // throws Exception
    public function has(owner : Any, path : String) : Bool {
        if (path.indexOf(String.fromCharCode(".".code)) > 0) {
            final dot : Int = path.indexOf(String.fromCharCode(".".code));
            return this.has(owner, path.substring(0, dot)) && this.has(this.get(owner, path.substring(0, dot)), path.substring(dot + 1));
        }
        final value : Any = this.get(owner, path);
        return value != this.removed && value != null;
    }

    private static function convert(type : Class<Dynamic>, value : Any) : Any {
        if (type == String) {
            return Std.string(value);
        }
        if (jre.lang.JavaObject.isNumber(value)) {
            final number : Dynamic = (cast value : Dynamic);
            if (type == Integer.TYPE) {
                return jre.lang.JavaNumber.toInt(number);
            }
            if (type == Long.TYPE) {
                return jre.lang.JavaNumber.toInt64(number);
            }
            if (type == (cast Float : Class<Dynamic>)) {
                return jre.lang.JavaNumber.toFloat(number);
            }
            if (type == (cast Float : Class<Dynamic>)) {
                return jre.lang.JavaNumber.toFloat(number);
            }
            if (type == (cast Int : Class<Dynamic>)) {
                return jre.lang.JavaNumber.toInt(number);
            }
        }
        return value;
    }

    // throws Exception
    public function set(owner : Any, path : String, value : Any) : Void {
        if ((path.length == 0)) {
            return;
        }
        final dot : Int = path.indexOf(String.fromCharCode(".".code));
        if (dot > 0) {
            final name : String = path.substring(0, dot);
            if (!this.has(owner, name)) {
                this.set(owner, name, new HashMap<String, Any>());
            }
            this.set(this.get(owner, name), path.substring(dot + 1), value);
            return;
        }
        if (jre.lang.JavaClass.isArray(std.Type.getClass(owner)) && (path.charCodeAt(0) >= "0".code && path.charCodeAt(0) <= "9".code) && value != this.removed) {
            final index : Int = jre.lang.Integer.parseInt(path);
            if (index >= 0 && index < jre.lang.reflect.JavaArray.getLength(owner)
            ) {
                jre.lang.reflect.JavaArray.set(owner, index, GDInstructionVariables.convert(jre.lang.JavaClass.getComponentType(std.Type.getClass(owner)), value))
            ;
                return;
            }
        }
        if (Std.isOfType(owner, Map)) {
            final values : Map<String, Any> = (cast owner : Map<String, Any>);
            if (value == this.removed) {
                values.remove(path);
            } else {
                values.put(path, value);
            }
            return;
        }
        final field : Field = this.field(owner, path);
        if (field == null && value != this.removed && Std.isOfType(owner, GDVariableNames) && ((cast owner : GDVariableNames)).setVariableByName(path, value)) {
            return;
        }
        if (field != null && value != this.removed && !jre.lang.reflect.Modifier.isFinal(field.getModifiers())
             && (!jre.lang.JavaClass.isPrimitive(field.getType()) || !(Std.isOfType(value, String))) && (!jre.lang.JavaClass.isArray(std.Type.getClass(value)) || field.getType().isAssignableFrom(std.Type.getClass(value)))) {
            field.set(owner, GDInstructionVariables.convert(field.getType(), value));
            if (this.dynamic_.containsKey(owner)) {
                this.dynamic_.get(owner).remove(path);
            }
        } else {
            this.putDynamic(owner, path, value);
        }
    }

    public function putDynamic(owner : Any, path : String, value : Any) : Void {
        if (!this.dynamic_.containsKey(owner)) {
            this.dynamic_.put(owner, new HashMap<String, Any>());
        }
        this.dynamic_.get(owner).put(path, value);
    }

    // throws Exception
    public function appendAll(owner : Any, source : String, name : String) : Void {
        final array : Any = this.get(owner, source);
        final target : Any = this.get(owner, name);
        if (jre.lang.JavaObject.isArray(array) && jre.lang.JavaObject.isArray(target)) {
            final rows : haxe.ds.Vector<haxe.ds.Vector<String>> = (cast array : haxe.ds.Vector<haxe.ds.Vector<String>>);
            final previous : haxe.ds.Vector<haxe.ds.Vector<String>> = (cast target : haxe.ds.Vector<haxe.ds.Vector<String>>);
            final joined : haxe.ds.Vector<haxe.ds.Vector<String>> = new haxe.ds.Vector<haxe.ds.Vector<String>>(previous.length + rows.length);
            haxe.ds.Vector.blit(previous, 0, joined, 0, previous.length);
            for (index in 0...rows.length) {
                joined[previous.length + index] = Arrays.copyOf(rows[index], rows[index].length);
            }
            this.set(owner, name, joined);
            return;
        }
        final start : Int = jre.lang.reflect.JavaArray.getLength(target)
            ;
        final size : Int = jre.lang.reflect.JavaArray.getLength(array)
            ;
        final result : Any = jre.lang.reflect.JavaArray.newInstance(jre.lang.JavaClass.getComponentType(std.Type.getClass(target)), start + size)
            ;
        haxe.ds.Vector.blit(target, 0, result, 0, start);
        for (i in 0...size) {
            final value : Any = jre.lang.reflect.JavaArray.get(array, i)
            ;
            if (jre.lang.JavaObject.isArray(value)) {
                jre.lang.reflect.JavaArray.set(result, start + i, Arrays.copyOf((cast value : haxe.ds.Vector<String>), ((cast value : haxe.ds.Vector<String>)).length))
            ;
            } else {
                jre.lang.reflect.JavaArray.set(result, start + i, value)
            ;
            }
        }
        this.set(owner, name, result);
    }

    // throws Exception
    public function reorder(owner : Any, name : String, shuffle : Bool) : Void {
        final array : Any = this.get(owner, name);
        {
            var i : Int = jre.lang.JavaNumber.toInt(jre.lang.reflect.JavaArray.getLength(array)
             - 1);
            while (i > 0) {
            if (shuffle) {
                final pick : Int = jre.lang.JavaMath.d2i((Math.random() * (i + 1)));
                final value : Any = jre.lang.reflect.JavaArray.get(array, i)
            ;
                jre.lang.reflect.JavaArray.set(array, i, jre.lang.reflect.JavaArray.get(array, pick)
            )
            ;
                jre.lang.reflect.JavaArray.set(array, pick, value)
            ;
            } else {
                var minimum : Int = i;
                for (j in 0...i) {
                    if (Std.parseFloat(Std.string(jre.lang.reflect.JavaArray.get(array, j)
            )) < Std.parseFloat(Std.string(jre.lang.reflect.JavaArray.get(array, minimum)
            ))) {
                        minimum = j;
                    }
                }
                final value : Any = jre.lang.reflect.JavaArray.get(array, i)
            ;
                jre.lang.reflect.JavaArray.set(array, i, jre.lang.reflect.JavaArray.get(array, minimum)
            )
            ;
                jre.lang.reflect.JavaArray.set(array, minimum, value)
            ;
            }
                i--;
            }
        }
    }

    // throws Exception
    public function pushString(owner : Any, path : String, value : String) : Void {
        final current : Any = this.get(owner, path);
        final size : Int = (current != null && jre.lang.JavaClass.isArray(std.Type.getClass(current)) ? jre.lang.reflect.JavaArray.getLength(current)
             : 0);
        final result : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size + 1) null]);
        for (index in 0...size) {
            result[index] = Std.string(jre.lang.reflect.JavaArray.get(current, index)
            );
        }
        result[size] = value;
        this.set(owner, path, result);
    }

    // throws Exception
    public function removeChild(owner : Any, path : String, child : String) : Void {
        if (this.has(owner, path)) {
            this.set(this.get(owner, path), child, this.removed);
        }
    }

    // throws Exception
    public function childKeys(owner : Any, path : String) : haxe.ds.Vector<String> {
        if (!this.has(owner, path)) {
            return haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        }
        final value : Any = this.get(owner, path);
        if (Std.isOfType(value, Map)) {
            final names : ArrayList<String> = new ArrayList();
            for (jforeachN75153 in jre.lang.JavaIterable.of(((cast value : Map<Dynamic, Dynamic>)).keySet())) {
                var key : Any = jforeachN75153;
                names.add(Std.string(key));
            }
            return names.toArray(haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]));
        }
        if (jre.lang.JavaClass.isArray(std.Type.getClass(value)) || Std.isOfType(value, ArrayList) || Std.isOfType(value, BasicArrayList)) {
            final indices : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.count(owner, path)) null]);
            for (index in 0...indices.length) {
                indices[index] = Std.string(index);
            }
            return indices;
        }
        if (Std.isOfType(value, String) || Std.isOfType(value, Bool) || jre.lang.JavaObject.isNumber(value)) {
            return haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        }
        final names : ArrayList<String> = new ArrayList();
        for (jforeachN75824 in jre.lang.JavaIterable.of(jre.lang.JavaClass.getFields(std.Type.getClass(value)))) {
            var field : Field = jforeachN75824;
            if (!jre.lang.reflect.Modifier.isStatic(field.getModifiers())
            ) {
                names.add(field.getName());
            }
        }
        return this.structureKeys(value, names.toArray(haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null])));
    }

    // throws Exception
    public function structureKeys(structure : Any, declared : haxe.ds.Vector<String>) : haxe.ds.Vector<String> {
        final names : ArrayList<String> = new ArrayList();
        for (jforeachN76196 in jre.lang.JavaIterable.of(declared)) {
            var name : String = jforeachN76196;
            if (this.has(structure, name)) {
                names.add(name);
            }
        }
        if (this.dynamic_.containsKey(structure)) {
            for (jforeachN76355 in jre.lang.JavaIterable.of(this.dynamic_.get(structure).keySet())) {
                var name : String = jforeachN76355;
                if (!names.contains(name) && this.has(structure, name)) {
                    names.add(name);
                }
            }
        }
        return names.toArray(haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]));
    }

    // throws Exception
    public function count(owner : Any, name : String) : Int {
        if (!this.has(owner, name)) {
            return 0;
        }
        final value : Any = this.get(owner, name);
        if (jre.lang.JavaClass.isArray(std.Type.getClass(value))) {
            return jre.lang.reflect.JavaArray.getLength(value)
            ;
        }
        if (Std.isOfType(value, Map)) {
            return ((cast value : Map<Dynamic, Dynamic>)).size();
        }
        if (Std.isOfType(value, ArrayList)) {
            return ((cast value : ArrayList<Dynamic>)).size();
        }
        if (Std.isOfType(value, BasicArrayList)) {
            return ((cast value : BasicArrayList)).size();
        }
        if (jre.lang.JavaObject.isNumber(value) || Std.isOfType(value, String) || Std.isOfType(value, Bool)) {
            return 0;
        }
        var count : Int = 0;
        for (jforeachN77203 in jre.lang.JavaIterable.of(jre.lang.JavaClass.getDeclaredFields(std.Type.getClass(value)))) {
            var field : Field = jforeachN77203;
            if (jre.lang.reflect.Modifier.isPublic(field.getModifiers())
             && !jre.lang.reflect.Modifier.isStatic(field.getModifiers())
             && this.has(value, field.getName())) {
                count++;
            }
        }
        return count;
    }

    // throws Exception
    public function removeAt(owner : Any, path : String, index : Int) : Void {
        if (!this.has(owner, path)) {
            return;
        }
        final current : Any = this.get(owner, path);
        if (!jre.lang.JavaClass.isArray(std.Type.getClass(current)) && !(Std.isOfType(current, BasicArrayList)) && !(Std.isOfType(current, ArrayList))) {
            return;
        }
        final size : Int = this.count(owner, path);
        final position : Int = (index < 0 ? jre.lang.JavaMath.imax(0, size + index) : index);
        if (position >= size) {
            return;
        }
        if (Std.isOfType(current, ArrayList)) {
            ((cast current : ArrayList<Dynamic>)).remove(position);
            return;
        }
        this.resize(owner, path, position, 0, false);
    }

    // throws Exception
    public function resize(owner : Any, name : String, index : Int, number : Float, push : Bool) : Void {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, haxe.ds.Vector.fromArrayCopy(([number] : Array<Float>)));
            }
            return;
        }
        final array : Any = this.get(owner, name);
        final size : Int = this.count(owner, name);
        if (!push && (index < 0 || index >= size)) {
            return;
        }
        if (Std.isOfType(array, BasicArrayList)) {
            final list : BasicArrayList = (cast array : BasicArrayList);
            if (push) {
                list.add((number));
            } else {
                list.remove(index);
            }
            return;
        }
        final type : Class<Dynamic> = jre.lang.JavaClass.getComponentType(std.Type.getClass(array));
        if (type == null) {
            throw new IllegalArgumentException("Expected array " + name);
        }
        final result : Any = jre.lang.reflect.JavaArray.newInstance(type, (push ? size + 1 : size - 1))
            ;
        if (push) {
            haxe.ds.Vector.blit(array, 0, result, 0, size);
            jre.lang.reflect.JavaArray.set(result, size, GDInstructionVariables.convert(type, number))
            ;
        } else {
            haxe.ds.Vector.blit(array, 0, result, 0, index);
            haxe.ds.Vector.blit(array, index + 1, result, index, size - index - 1);
        }
        this.set(owner, name, result);
    }

    // throws Exception
    public function collect(owner : Any, anyType : String, layers : ArrayList<GDGameLayer>) : Void {
        final list : String = anyType + "GDGameLayerList";
        if (this.has(owner, list)) {
            this.collectList((cast this.get(owner, list) : BasicArrayList), layers);
        } else if (this.has(owner, list + "OfList")) {
            this.collectList((cast this.get(owner, list + "OfList") : BasicArrayList), layers);
        } else if (Std.isOfType(owner, GDSceneGlobals)) {
            final state : GDInstructionState = ((cast owner : GDSceneGlobals)).instructions;
            if (state.layerListMap.containsKey(anyType)) {
                this.collectList(state.layerListMap.get(anyType), layers);
            }
        }
    }

    public function collectList(list : BasicArrayList, layers : ArrayList<GDGameLayer>) : Void {
        for (index in 0...list.size()) {
            final element : Any = list.get(index);
            if (Std.isOfType(element, GDGameLayer)) {
                layers.add((cast element : GDGameLayer));
            } else if (Std.isOfType(element, BasicArrayList)) {
                this.collectList((cast element : BasicArrayList), layers);
            }
        }
    }

    public function new() {
    }
}

