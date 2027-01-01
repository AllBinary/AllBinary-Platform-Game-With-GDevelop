// Generated Code Do Not Modify

using System;
using System.Linq;
//using Array = java.lang.reflect.Array;
//using Field = java.lang.reflect.Field;
using Modifier = java.lang.reflect.Modifier;
using java.util;
using Arrays = java.util.Arrays;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

public class GDInstructionVariables
{
    private readonly WeakHashMap<object, HashMap<string, object>> dynamic = new WeakHashMap<object, HashMap<string, object>>();
    private readonly HashMap<Type, HashMap<string, global::System.Reflection.FieldInfo>> fields = new HashMap<Type, HashMap<string, global::System.Reflection.FieldInfo>>();
    private readonly object removed = new object();
    public virtual void reset()
    {
        this.dynamic.clear();
    }

    private global::System.Reflection.FieldInfo field(object owner, string key)
    {
        Type type = owner.GetType();
        if (!this.fields.containsKey(type)) {
            HashMap<string, global::System.Reflection.FieldInfo> names = new HashMap<string, global::System.Reflection.FieldInfo>();
            foreach (global::System.Reflection.FieldInfo field in type.getFields()) {
                if (!Modifier.isStatic(field.getModifiers())) {
                    global::System.Reflection.FieldInfo previous = names.get(field.getName());
                    if (previous == null || previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass())) {
                        names.put(field.getName(), field);
                    }
                }
            }
            this.fields.put(type, names);
        }
        if (!(key.Length == 0) && global::java.lang.JavaCharacter.isDigit(key[0])) {
            return this.fields.get(type).get("_" + JavaText.of(key));
        }
        return this.fields.get(type).get(key);
    }

    // throws Exception
    public virtual object get(object owner, string path)
    {
        if (owner == null || owner == this.removed) {
            return this.removed;
        }
        int dot = path.indexOf('.');
        if (dot > 0) {
            return this.get(this.get(owner, path.Substring(0, (dot) - (0))), path.Substring(dot + 1));
        }
        if (owner.GetType().isArray() && !(path.Length == 0) && global::java.lang.JavaCharacter.isDigit(path[0])) {
            int index_swtLocal0 = JavaOps.parseInt(path);
            if (index_swtLocal0 >= 0 && index_swtLocal0 < global::java.lang.reflect.JavaArray.getLength(owner)) {
                return global::java.lang.reflect.JavaArray.get(owner, index_swtLocal0);
            }
        }
        if ((owner is ArrayList<object> || owner is BasicArrayList) && !(path.Length == 0) && global::java.lang.JavaCharacter.isDigit(path[0])) {
            int index_swtLocal1 = JavaOps.parseInt(path);
            if (owner is ArrayList<object>) {
                ArrayList<object> list_swtLocal2 = ((ArrayList<object>) owner);
                return (index_swtLocal1 < list_swtLocal2.size() ? list_swtLocal2.get(index_swtLocal1) : this.removed);
            }
            BasicArrayList list_swtLocal3 = ((BasicArrayList) owner);
            return (index_swtLocal1 < list_swtLocal3.size() ? list_swtLocal3.get(index_swtLocal1) : this.removed);
        }
        if (owner is Map<object, object>) {
            return (((Map<object, object>) owner)).get(path);
        }
        if (this.dynamic.containsKey(owner) && this.dynamic.get(owner).containsKey(path)) {
            return this.dynamic.get(owner).get(path);
        }
        global::System.Reflection.FieldInfo field = this.field(owner, path);
        if (field == null) {
            if (owner is GDVariableNames) {
                object value = (((GDVariableNames) owner)).getVariableByName(path);
                if (value != GDVariableNameUtil.getInstance().NOT_FOUND) {
                    return value;
                }
            }
            return this.removed;
        }
        return field.get(owner);
    }

    // throws Exception
    public virtual bool has(object owner, string path)
    {
        if (path.indexOf('.') > 0) {
            int dot = path.indexOf('.');
            return this.has(owner, path.Substring(0, (dot) - (0))) && this.has(this.get(owner, path.Substring(0, (dot) - (0))), path.Substring(dot + 1));
        }
        object value = this.get(owner, path);
        return value != this.removed && value != null;
    }

    private static object convert(Type type, object value)
    {
        if (type == typeof(string)) {
            return JavaText.toString(value);
        }
        if (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal) {
            object number = ((object) value);
            if (type == typeof(int)) {
                return global::java.lang.JavaNumber.intValue(number);
            }
            if (type == typeof(long)) {
                return global::java.lang.JavaNumber.longValue(number);
            }
            if (type == typeof(float)) {
                return global::java.lang.JavaNumber.floatValue(number);
            }
            if (type == typeof(double)) {
                return global::java.lang.JavaNumber.doubleValue(number);
            }
            if (type == typeof(short)) {
                return global::java.lang.JavaNumber.shortValue(number);
            }
        }
        return value;
    }

    // throws Exception
    public virtual void set(object owner, string path, object value)
    {
        if ((path.Length == 0)) {
            return;
        }
        int dot = path.indexOf('.');
        if (dot > 0) {
            string name = path.Substring(0, (dot) - (0));
            if (!this.has(owner, name)) {
                this.set(owner, name, new HashMap<string, object>());
            }
            this.set(this.get(owner, name), path.Substring(dot + 1), value);
            return;
        }
        if (owner.GetType().isArray() && global::java.lang.JavaCharacter.isDigit(path[0]) && value != this.removed) {
            int index = JavaOps.parseInt(path);
            if (index >= 0 && index < global::java.lang.reflect.JavaArray.getLength(owner)) {
                global::java.lang.reflect.JavaArray.set(owner, index, GDInstructionVariables.convert(owner.GetType().getComponentType(), value));
                return;
            }
        }
        if (owner is Map<object, object>) {
            Map<string, object> values = ((Map<string, object>) owner);
            if (value == this.removed) {
                values.remove(path);
            } else {
                values.put(path, value);
            }
            return;
        }
        global::System.Reflection.FieldInfo field = this.field(owner, path);
        if (field == null && value != this.removed && owner is GDVariableNames && (((GDVariableNames) owner)).setVariableByName(path, value)) {
            return;
        }
        if (field != null && value != this.removed && !Modifier.isFinal(field.getModifiers()) && (!field.getType().isPrimitive() || !(value is string)) && (!value.GetType().isArray() || field.getType().isAssignableFrom(value.GetType()))) {
            field.set(owner, GDInstructionVariables.convert(field.getType(), value));
            if (this.dynamic.containsKey(owner)) {
                this.dynamic.get(owner).remove(path);
            }
        } else {
            this.putDynamic(owner, path, value);
        }
    }

    public virtual void putDynamic(object owner, string path, object value)
    {
        if (!this.dynamic.containsKey(owner)) {
            this.dynamic.put(owner, new HashMap<string, object>());
        }
        this.dynamic.get(owner).put(path, value);
    }

    // throws Exception
    public virtual void appendAll(object owner, string source, string name)
    {
        object array = this.get(owner, source);
        object target = this.get(owner, name);
        if (array is string[][] && target is string[][]) {
            string[][] rows = ((string[][]) array);
            string[][] previous = ((string[][]) target);
            string[][] joined = new string[previous.Length + rows.Length][];
            Array.Copy((Array) previous, 0, (Array) joined, 0, previous.Length);
            for (int index = 0; index < rows.Length; index++) {
                joined[previous.Length + index] = Arrays.copyOf(rows[index], rows[index].Length);
            }
            this.set(owner, name, joined);
            return;
        }
        int start = global::java.lang.reflect.JavaArray.getLength(target);
        int size = global::java.lang.reflect.JavaArray.getLength(array);
        object result = global::java.lang.reflect.JavaArray.newInstance(target.GetType().getComponentType(), start + size);
        Array.Copy((Array) target, 0, (Array) result, 0, start);
        for (int i = 0; i < size; i++) {
            object value = global::java.lang.reflect.JavaArray.get(array, i);
            if (value is string[]) {
                global::java.lang.reflect.JavaArray.set(result, start + i, Arrays.copyOf(((string[]) value), (((string[]) value)).Length));
            } else {
                global::java.lang.reflect.JavaArray.set(result, start + i, value);
            }
        }
        this.set(owner, name, result);
    }

    // throws Exception
    public virtual void reorder(object owner, string name, bool shuffle)
    {
        object array = this.get(owner, name);
        for (int i = global::java.lang.reflect.JavaArray.getLength(array) - 1; i > 0; i--) {
            if (shuffle) {
                int pick = ((int) (global::java.lang.JavaMath.random() * (i + 1)));
                object value_swtLocal5 = global::java.lang.reflect.JavaArray.get(array, i);
                global::java.lang.reflect.JavaArray.set(array, i, global::java.lang.reflect.JavaArray.get(array, pick));
                global::java.lang.reflect.JavaArray.set(array, pick, value_swtLocal5);
            } else {
                int minimum = i;
                for (int j = 0; j < i; j++) {
                    if (JavaOps.parseDouble(JavaText.toString(global::java.lang.reflect.JavaArray.get(array, j))) < JavaOps.parseDouble(JavaText.toString(global::java.lang.reflect.JavaArray.get(array, minimum)))) {
                        minimum = j;
                    }
                }
                object value_swtLocal4 = global::java.lang.reflect.JavaArray.get(array, i);
                global::java.lang.reflect.JavaArray.set(array, i, global::java.lang.reflect.JavaArray.get(array, minimum));
                global::java.lang.reflect.JavaArray.set(array, minimum, value_swtLocal4);
            }
        }
    }

    // throws Exception
    public virtual void pushString(object owner, string path, string value)
    {
        object current = this.get(owner, path);
        int size = (current != null && current.GetType().isArray() ? global::java.lang.reflect.JavaArray.getLength(current) : 0);
        string[] result = new string[size + 1];
        for (int index = 0; index < size; index++) {
            result[index] = JavaText.valueOf(global::java.lang.reflect.JavaArray.get(current, index));
        }
        result[size] = value;
        this.set(owner, path, result);
    }

    // throws Exception
    public virtual void removeChild(object owner, string path, string child)
    {
        if (this.has(owner, path)) {
            this.set(this.get(owner, path), child, this.removed);
        }
    }

    // throws Exception
    public virtual string[] childKeys(object owner, string path)
    {
        if (!this.has(owner, path)) {
            return new string[0];
        }
        object value = this.get(owner, path);
        if (value is Map<object, object>) {
            ArrayList<string> names_swtLocal6 = new ArrayList<string>();
            foreach (object key in (((Map<object, object>) value)).keySet()) {
                names_swtLocal6.add(JavaText.valueOf(key));
            }
            return names_swtLocal6.toArray(new string[0]);
        }
        if (value.GetType().isArray() || value is ArrayList<object> || value is BasicArrayList) {
            string[] indices = new string[this.count(owner, path)];
            for (int index = 0; index < indices.Length; index++) {
                indices[index] = (index).ToString();
            }
            return indices;
        }
        if (value is string || value is bool || value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal) {
            return new string[0];
        }
        ArrayList<string> names_swtLocal7 = new ArrayList<string>();
        foreach (global::System.Reflection.FieldInfo field in value.GetType().getFields()) {
            if (!Modifier.isStatic(field.getModifiers())) {
                names_swtLocal7.add(field.getName());
            }
        }
        return this.structureKeys(value, names_swtLocal7.toArray(new string[0]));
    }

    // throws Exception
    public virtual string[] structureKeys(object structure, string[] declared)
    {
        ArrayList<string> names = new ArrayList<string>();
        foreach (string name_swtLocal8 in declared) {
            if (this.has(structure, name_swtLocal8)) {
                names.add(name_swtLocal8);
            }
        }
        if (this.dynamic.containsKey(structure)) {
            foreach (string name_swtLocal9 in this.dynamic.get(structure).keySet()) {
                if (!names.contains(name_swtLocal9) && this.has(structure, name_swtLocal9)) {
                    names.add(name_swtLocal9);
                }
            }
        }
        return names.toArray(new string[0]);
    }

    // throws Exception
    public virtual int count(object owner, string name)
    {
        if (!this.has(owner, name)) {
            return 0;
        }
        object value = this.get(owner, name);
        if (value.GetType().isArray()) {
            return global::java.lang.reflect.JavaArray.getLength(value);
        }
        if (value is Map<object, object>) {
            return (((Map<object, object>) value)).size();
        }
        if (value is ArrayList<object>) {
            return (((ArrayList<object>) value)).size();
        }
        if (value is BasicArrayList) {
            return (((BasicArrayList) value)).size();
        }
        if (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal || value is string || value is bool) {
            return 0;
        }
        int count = 0;
        foreach (global::System.Reflection.FieldInfo field in value.GetType().getDeclaredFields()) {
            if (Modifier.isPublic(field.getModifiers()) && !Modifier.isStatic(field.getModifiers()) && this.has(value, field.getName())) {
                count++;
            }
        }
        return count;
    }

    // throws Exception
    public virtual void removeAt(object owner, string path, int index)
    {
        if (!this.has(owner, path)) {
            return;
        }
        object current = this.get(owner, path);
        if (!current.GetType().isArray() && !(current is BasicArrayList) && !(current is ArrayList<object>)) {
            return;
        }
        int size = this.count(owner, path);
        int position = (index < 0 ? Math.Max(0, size + index) : index);
        if (position >= size) {
            return;
        }
        if (current is ArrayList<object>) {
            (((ArrayList<object>) current)).remove(position);
            return;
        }
        this.resize(owner, path, position, 0, false);
    }

    // throws Exception
    public virtual void resize(object owner, string name, int index, double number, bool push)
    {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, new double[] { number });
            }
            return;
        }
        object array = this.get(owner, name);
        int size = this.count(owner, name);
        if (!push && (index < 0 || index >= size)) {
            return;
        }
        if (array is BasicArrayList) {
            BasicArrayList list = ((BasicArrayList) array);
            if (push) {
                list.add(JavaOps.doubleValueOf(number));
            } else {
                list.remove(index);
            }
            return;
        }
        Type type = array.GetType().getComponentType();
        if (type == null) {
            throw new ArgumentException("Expected array " + JavaText.of(name));
        }
        object result = global::java.lang.reflect.JavaArray.newInstance(type, (push ? size + 1 : size - 1));
        if (push) {
            Array.Copy((Array) array, 0, (Array) result, 0, size);
            global::java.lang.reflect.JavaArray.set(result, size, GDInstructionVariables.convert(type, number));
        } else {
            Array.Copy((Array) array, 0, (Array) result, 0, index);
            Array.Copy((Array) array, index + 1, (Array) result, index, size - index - 1);
        }
        this.set(owner, name, result);
    }

    // throws Exception
    public virtual void collect(object owner, string anyType, ArrayList<GDGameLayer> layers)
    {
        string list = JavaText.of(anyType) + "GDGameLayerList";
        if (this.has(owner, list)) {
            this.collectList(((BasicArrayList) this.get(owner, list)), layers);
        } else if (this.has(owner, JavaText.of(list) + "OfList")) {
            this.collectList(((BasicArrayList) this.get(owner, JavaText.of(list) + "OfList")), layers);
        } else if (owner is GDSceneGlobals) {
            GDInstructionState state = (((GDSceneGlobals) owner)).instructions;
            if (state.layerListMap.containsKey(anyType)) {
                this.collectList(state.layerListMap.get(anyType), layers);
            }
        }
    }

    public virtual void collectList(BasicArrayList list, ArrayList<GDGameLayer> layers)
    {
        for (int index = 0; index < list.size(); index++) {
            object element = list.get(index);
            if (element is GDGameLayer) {
                layers.add(((GDGameLayer) element));
            } else if (element is BasicArrayList) {
                this.collectList(((BasicArrayList) element), layers);
            }
        }
    }

}

