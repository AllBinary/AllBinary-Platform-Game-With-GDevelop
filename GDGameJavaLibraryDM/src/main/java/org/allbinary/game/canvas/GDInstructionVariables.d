// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDInstructionVariables;

import jall;
static import java_lang_reflect_Array;
static import java_lang_reflect_Field;
static import java_lang_reflect_Modifier;
static import java_util_ArrayList;
static import java_util_Arrays;
static import java_util_HashMap;
static import java_util_Map;
static import java_util_WeakHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDVariableNames;
static import org_allbinary_game_canvas_GDVariableNameUtil;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_game_canvas_GDInstructionState;

final class GDInstructionVariables : JObjectBase
{
    alias Array = java_lang_reflect_Array.Array;
    alias Field = java_lang_reflect_Field.Field;
    alias Modifier = java_lang_reflect_Modifier.Modifier;
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Arrays = java_util_Arrays.Arrays;
    alias HashMap = java_util_HashMap.HashMap;
    alias Map = java_util_Map.Map;
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDVariableNames = org_allbinary_game_canvas_GDVariableNames.GDVariableNames;
    alias GDVariableNameUtil = org_allbinary_game_canvas_GDVariableNameUtil.GDVariableNameUtil;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private WeakHashMap dynamic; alias dynamic_jfield = dynamic;
    private HashMap fields; alias fields_jfield = fields;
    private JObject removed; alias removed_jfield = removed;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDInstructionVariables()
{
    this.dynamic = new WeakHashMap();
    this.fields = new HashMap();
    this.removed = jboxAny(new JObjectBase());
}

this()
{
    this.jfields_GDInstructionVariables();
}
    

    void reset()
    {
        this.dynamic.clear();
    }
    

    private Field field(JObject owner, string key)
    {
        string type = jclassName(owner);
        if (!this.fields.containsKey(type)) {
            HashMap names = new HashMap();
            foreach (Field field; jiterableOf!(Field)(type.getFields())) {
                if (!Modifier.isStatic(field.getModifiers())) {
                    Field previous = jcast!(Field)(names.get(jbox(field.getName())));
                    if (previous is null || previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass())) {
                        names.put(jbox(field.getName()), field);
                    }
                }
            }
            this.fields.put(type, names);
        }
        if (!jstring_isEmpty(key) && Character.isDigit(jstring_charAt(key, 0))) {
            return (jcast!(Field)((jcast!(HashMap)(this.fields.get(type))).get(jbox("_" ~ jstr(key)))));
        }
        return (jcast!(Field)((jcast!(HashMap)(this.fields.get(type))).get(jbox(key))));
    }
    

    JObject get(JObject owner, string path)
    {
        if (owner is null || owner is this.removed) {
            return jboxAny(this.removed);
        }
        int dot = jstring_indexOf(path, cast(wchar) '.');
        if (dot > 0) {
            return jbox(this.get(this.get(owner, jstring_substring(path, 0, dot)), jstring_substring(path, dot + 1)));
        }
        if (jclassName(owner).isArray() && !jstring_isEmpty(path) && Character.isDigit(jstring_charAt(path, 0))) {
            int index = Integer.parseInt(path);
            if (index >= 0 && index < Array.getLength(owner)) {
                return jbox(Array.get(owner, index));
            }
        }
        if (((jcast!(ArrayList)(owner) !is null) || (jcast!(BasicArrayList)(owner) !is null)) && !jstring_isEmpty(path) && Character.isDigit(jstring_charAt(path, 0))) {
            int index = Integer.parseInt(path);
            if ((jcast!(ArrayList)(owner) !is null)) {
                ArrayList list = jcast!(ArrayList)(owner);
                return jboxAny((index < list.size() ? list.get(index) : this.removed));
            }
            BasicArrayList list = jcast!(BasicArrayList)(owner);
            return jboxAny((index < list.size() ? list.get(index) : this.removed));
        }
        if ((jcast!(Map)(owner) !is null)) {
            return jbox((jcast!(Map)(owner)).get(jbox(path)));
        }
        if (this.dynamic.containsKey(owner) && (jcast!(HashMap)(this.dynamic.get(owner))).containsKey(jbox(path))) {
            return jbox((jcast!(HashMap)(this.dynamic.get(owner))).get(jbox(path)));
        }
        Field field = this.field(owner, path);
        if (field is null) {
            if ((jcast!(GDVariableNames)(owner) !is null)) {
                JObject value = jboxAny((jcast!(GDVariableNames)(owner)).getVariableByName(path));
                if (value !is GDVariableNameUtil.getInstance().NOT_FOUND) {
                    return jboxAny(value);
                }
            }
            return jboxAny(this.removed);
        }
        return jbox(field.get(owner));
    }
    

    bool has(JObject owner, string path)
    {
        if (jstring_indexOf(path, cast(wchar) '.') > 0) {
            int dot = jstring_indexOf(path, cast(wchar) '.');
            return this.has(owner, jstring_substring(path, 0, dot)) && this.has(this.get(owner, jstring_substring(path, 0, dot)), jstring_substring(path, dot + 1));
        }
        JObject value = jboxAny(this.get(owner, path));
        return value !is this.removed && value !is null;
    }
    

    static JObject convert(string type, JObject value)
    {
        if (type == "java.lang.String") {
            return jbox(jstr(value));
        }
        if ((jcast!(Number)(value) !is null)) {
            Number number = jcast!(Number)(value);
            if (type == Integer.TYPE) {
                return jbox(Integer.valueOf(number.intValue()));
            }
            if (type == Long.TYPE) {
                return jbox(Long.valueOf(number.longValue()));
            }
            if (type == Float.TYPE) {
                return jbox(Float.valueOf(number.floatValue()));
            }
            if (type == Double.TYPE) {
                return jbox(Double.valueOf(number.doubleValue()));
            }
            if (type == Short.TYPE) {
                return jboxAny((number.shortValue()));
            }
        }
        return jboxAny(value);
    }
    

    void set(JObject owner, string path, JObject value)
    {
        if (jstring_isEmpty(path)) {
            return;
        }
        int dot = jstring_indexOf(path, cast(wchar) '.');
        if (dot > 0) {
            string name = jstring_substring(path, 0, dot);
            if (!this.has(owner, name)) {
                this.set(owner, name, new HashMap());
            }
            this.set(this.get(owner, name), jstring_substring(path, dot + 1), value);
            return;
        }
        if (jclassName(owner).isArray() && Character.isDigit(jstring_charAt(path, 0)) && value !is this.removed) {
            int index = Integer.parseInt(path);
            if (index >= 0 && index < Array.getLength(owner)) {
                Array.set(owner, index, GDInstructionVariables.convert(jclassName(owner).getComponentType(), value));
                return;
            }
        }
        if ((jcast!(Map)(owner) !is null)) {
            Map values = jcast!(Map)(owner);
            if (value is this.removed) {
                values.remove(jbox(path));
            } else {
                values.put(jbox(path), value);
            }
            return;
        }
        Field field = this.field(owner, path);
        if (field is null && value !is this.removed && (jcast!(GDVariableNames)(owner) !is null) && (jcast!(GDVariableNames)(owner)).setVariableByName(path, value)) {
            return;
        }
        if (field !is null && value !is this.removed && !Modifier.isFinal(field.getModifiers()) && (!field.getType().isPrimitive() || !((jcast!(JString)(value) !is null))) && (!jclassName(value).isArray() || field.getType().isAssignableFrom(jclassName(value)))) {
            field.set(owner, GDInstructionVariables.convert(field.getType(), value));
            if (this.dynamic.containsKey(owner)) {
                (jcast!(HashMap)(this.dynamic.get(owner))).remove(jbox(path));
            }
        } else {
            this.putDynamic(owner, path, value);
        }
    }
    

    void putDynamic(JObject owner, string path, JObject value)
    {
        if (!this.dynamic.containsKey(owner)) {
            this.dynamic.put(owner, new HashMap());
        }
        (jcast!(HashMap)(this.dynamic.get(owner))).put(jbox(path), value);
    }
    

    void appendAll(JObject owner, string source, string name)
    {
        JObject array = jboxAny(this.get(owner, source));
        JObject target = jboxAny(this.get(owner, name));
        if ((jcast!(string[][])(array) !is null) && (jcast!(string[][])(target) !is null)) {
            string[][] rows = jarrayOf!(string[][])(array);
            string[][] previous = jarrayOf!(string[][])(target);
            string[][] joined = jnewArray!(string[][])(cast(int) previous.length + cast(int) rows.length);
            System.arraycopy(previous, 0, joined, 0, cast(int) previous.length);
            for (int index = 0; index < cast(int) rows.length; index++) {
                joined[cast(int) previous.length + index] = jarrayOf!(string[])(Arrays.copyOf(rows[index], cast(int) rows[index].length));
            }
            this.set(owner, name, jboxAny(joined));
            return;
        }
        int start = Array.getLength(target);
        int size = Array.getLength(array);
        JObject result = jboxAny(Array.newInstance(jclassName(target).getComponentType(), start + size));
        System.arraycopy(target, 0, result, 0, start);
        for (int i = 0; i < size; i++) {
            JObject value = jboxAny(Array.get(array, i));
            if ((jcast!(string[])(value) !is null)) {
                Array.set(result, start + i, jboxAny(Arrays.copyOf(jarrayOf!(string[])(value), cast(int) (jarrayOf!(string[])(value)).length)));
            } else {
                Array.set(result, start + i, value);
            }
        }
        this.set(owner, name, result);
    }
    

    void reorder(JObject owner, string name, bool shuffle)
    {
        JObject array = jboxAny(this.get(owner, name));
        for (int i = Array.getLength(array) - 1; i > 0; i--) {
            if (shuffle) {
                int pick = jdoubleToInt((Math.random() * cast(double) ((i + 1))));
                JObject value = jboxAny(Array.get(array, i));
                Array.set(array, i, Array.get(array, pick));
                Array.set(array, pick, value);
            } else {
                int minimum = i;
                for (int j = 0; j < i; j++) {
                    if (Double.parseDouble(jstr(Array.get(array, j))) < Double.parseDouble(jstr(Array.get(array, minimum)))) {
                        minimum = j;
                    }
                }
                JObject value = jboxAny(Array.get(array, i));
                Array.set(array, i, Array.get(array, minimum));
                Array.set(array, minimum, value);
            }
        }
    }
    

    void pushString(JObject owner, string path, string value)
    {
        JObject current = jboxAny(this.get(owner, path));
        int size = (current !is null && jclassName(current).isArray() ? Array.getLength(current) : 0);
        string[] result = jnewArray!(string[])(size + 1);
        for (int index = 0; index < size; index++) {
            result[index] = jstr(Array.get(current, index));
        }
        result[size] = value;
        this.set(owner, path, jboxAny(result));
    }
    

    void removeChild(JObject owner, string path, string child)
    {
        if (this.has(owner, path)) {
            this.set(this.get(owner, path), child, this.removed);
        }
    }
    

    string[] childKeys(JObject owner, string path)
    {
        if (!this.has(owner, path)) {
            return jnewArray!(string[])(0);
        }
        JObject value = jboxAny(this.get(owner, path));
        if ((jcast!(Map)(value) !is null)) {
            ArrayList names = new ArrayList();
            foreach (JObject key; jiterableOf!(JObject)((jcast!(Map)(value)).keySet())) {
                names.add(jbox(jstr(key)));
            }
            return (jarrayOf!(string[])(names.toArray(jnewArray!(string[])(0))));
        }
        if (jclassName(value).isArray() || (jcast!(ArrayList)(value) !is null) || (jcast!(BasicArrayList)(value) !is null)) {
            string[] indices = jnewArray!(string[])(this.count(owner, path));
            for (int index = 0; index < cast(int) indices.length; index++) {
                indices[index] = Integer.toString(index);
            }
            return indices;
        }
        if ((jcast!(JString)(value) !is null) || (jcast!(Boolean)(value) !is null) || (jcast!(Number)(value) !is null)) {
            return jnewArray!(string[])(0);
        }
        ArrayList names = new ArrayList();
        foreach (Field field; jiterableOf!(Field)(jclassName(value).getFields())) {
            if (!Modifier.isStatic(field.getModifiers())) {
                names.add(jbox(field.getName()));
            }
        }
        return this.structureKeys(value, jarrayOf!(string[])(names.toArray(jnewArray!(string[])(0))));
    }
    

    string[] structureKeys(JObject structure, string[] declared)
    {
        ArrayList names = new ArrayList();
        foreach (string name; declared) {
            if (this.has(structure, name)) {
                names.add(jbox(name));
            }
        }
        if (this.dynamic.containsKey(structure)) {
            foreach (string name; jiterableOf!(string)((jcast!(HashMap)(this.dynamic.get(structure))).keySet())) {
                if (!names.contains(jbox(name)) && this.has(structure, name)) {
                    names.add(jbox(name));
                }
            }
        }
        return (jarrayOf!(string[])(names.toArray(jnewArray!(string[])(0))));
    }
    

    int count(JObject owner, string name)
    {
        if (!this.has(owner, name)) {
            return 0;
        }
        JObject value = jboxAny(this.get(owner, name));
        if (jclassName(value).isArray()) {
            return Array.getLength(value);
        }
        if ((jcast!(Map)(value) !is null)) {
            return (jcast!(Map)(value)).size();
        }
        if ((jcast!(ArrayList)(value) !is null)) {
            return (jcast!(ArrayList)(value)).size();
        }
        if ((jcast!(BasicArrayList)(value) !is null)) {
            return (jcast!(BasicArrayList)(value)).size();
        }
        if ((jcast!(Number)(value) !is null) || (jcast!(JString)(value) !is null) || (jcast!(Boolean)(value) !is null)) {
            return 0;
        }
        int count = 0;
        foreach (Field field; jiterableOf!(Field)(jclassName(value).getDeclaredFields())) {
            if (Modifier.isPublic(field.getModifiers()) && !Modifier.isStatic(field.getModifiers()) && this.has(value, field.getName())) {
                count++;
            }
        }
        return count;
    }
    

    void removeAt(JObject owner, string path, int index)
    {
        if (!this.has(owner, path)) {
            return;
        }
        JObject current = jboxAny(this.get(owner, path));
        if (!jclassName(current).isArray() && !((jcast!(BasicArrayList)(current) !is null)) && !((jcast!(ArrayList)(current) !is null))) {
            return;
        }
        int size = this.count(owner, path);
        int position = (index < 0 ? Math.max(0, size + index) : index);
        if (position >= size) {
            return;
        }
        if ((jcast!(ArrayList)(current) !is null)) {
            (jcast!(ArrayList)(current)).remove(position);
            return;
        }
        this.resize(owner, path, position, 0, false);
    }
    

    void resize(JObject owner, string name, int index, double number, bool push)
    {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, jboxAny(jtyped(cast(double[])[number])));
            }
            return;
        }
        JObject array = jboxAny(this.get(owner, name));
        int size = this.count(owner, name);
        if (!push && (index < 0 || index >= size)) {
            return;
        }
        if ((jcast!(BasicArrayList)(array) !is null)) {
            BasicArrayList list = jcast!(BasicArrayList)(array);
            if (push) {
                list.add(Double.valueOf(number));
            } else {
                list.remove(Integer.valueOf(index));
            }
            return;
        }
        string type = jclassName(array).getComponentType();
        if (type is null) {
            throw jthrowable(new JIllegalArgumentException("Expected array " ~ jstr(name)));
        }
        JObject result = jboxAny(Array.newInstance(type, (push ? size + 1 : size - 1)));
        if (push) {
            System.arraycopy(array, 0, result, 0, size);
            Array.set(result, size, GDInstructionVariables.convert(type, Double.valueOf(number)));
        } else {
            System.arraycopy(array, 0, result, 0, index);
            System.arraycopy(array, index + 1, result, index, size - index - 1);
        }
        this.set(owner, name, result);
    }
    

    void collect(JObject owner, string anyType, ArrayList layers)
    {
        string list = jstr(anyType) ~ "GDGameLayerList";
        if (this.has(owner, list)) {
            this.collectList(jcast!(BasicArrayList)(this.get(owner, list)), layers);
        } else if (this.has(owner, jstr(list) ~ "OfList")) {
            this.collectList(jcast!(BasicArrayList)(this.get(owner, jstr(list) ~ "OfList")), layers);
        } else if ((jcast!(GDSceneGlobals)(owner) !is null)) {
            GDInstructionState state = (jcast!(GDSceneGlobals)(owner)).instructions;
            if (state.layerListMap.containsKey(jbox(anyType))) {
                this.collectList(jcast!(BasicArrayList)(state.layerListMap.get(jbox(anyType))), layers);
            }
        }
    }
    

    void collectList(BasicArrayList list, ArrayList layers)
    {
        for (int index = 0; index < list.size(); index++) {
            JObject element = jboxAny(list.get(index));
            if ((jcast!(GDGameLayer)(element) !is null)) {
                layers.add(jcast!(GDGameLayer)(element));
            } else if ((jcast!(BasicArrayList)(element) !is null)) {
                this.collectList(jcast!(BasicArrayList)(element), layers);
            }
        }
    }
}

