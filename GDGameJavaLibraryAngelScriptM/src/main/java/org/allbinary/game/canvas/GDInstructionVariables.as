// Generated Code Do Not Modify
// package org.allbinary.game.canvas

class GDInstructionVariables : JObjectBase
{
    WeakHashMap@ dynamic_GDInstructionVariables;
    HashMap@ fields_GDInstructionVariables;
    JObject@ removed_GDInstructionVariables;

    // Java field initializers run after the super constructor
    void jfields_GDInstructionVariables()
    {
    @this.dynamic_GDInstructionVariables = WeakHashMap().jinit_WeakHashMap();
    @this.fields_GDInstructionVariables = HashMap().jinit_HashMap();
    @this.removed_GDInstructionVariables = JObjectBase();
    }

    GDInstructionVariables@ jinit_GDInstructionVariables()
    {
        this.jfields_GDInstructionVariables();
        return this;
    }
    

    void reset()
    {
        this.dynamic_GDInstructionVariables.clear();
    }
    

    Field@ field(JObject@ owner, string key)
    {
        string type = jClassName(owner);
        if (!this.fields_GDInstructionVariables.containsKey(type)) {
            HashMap@ names = HashMap().jinit_HashMap();
            { auto@ jeach0 = jclass_getFields(type); for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
                Field@ field = jeach0[jindex0];
                if (!Modifier::isStatic(field.getModifiers())) {
                    Field@ previous = cast<Field>(names.get(jbox(field.getName())));
                    if (previous is null || jclass_isAssignableFrom(previous.getDeclaringClass(), field.getDeclaringClass())) {
                        names.put(jbox(field.getName()), field);
                    }
                }
            } }
            this.fields_GDInstructionVariables.put(type, names);
        }
        if (!key.isEmpty() && Character::isDigit(String::charAt(key, 0))) {
            return (cast<Field>((cast<HashMap>(this.fields_GDInstructionVariables.get(type))).get(jbox("_" + key))));
        }
        return (cast<Field>((cast<HashMap>(this.fields_GDInstructionVariables.get(type))).get(jbox(key))));
    }
    

    JObject@ get(JObject@ owner, string path)
    {
        if (owner is null || owner is this.removed_GDInstructionVariables) {
            return this.removed_GDInstructionVariables;
        }
        int dot = String::indexOf(path, uint16('.'));
        if (dot > 0) {
            auto jo1 = this.get(owner, String::substring(path, 0, dot)); return this.get(jo1, String::substring(path, dot + 1));
        }
        if (jclass_isArray(jClassName(owner)) && !path.isEmpty() && Character::isDigit(String::charAt(path, 0))) {
            int index = Integer::parseInt(path);
            if (index >= 0 && index < Array::getLength(owner)) {
                return Array::get(owner, index);
            }
        }
        if (((cast<ArrayList>(owner) !is null) || (cast<BasicArrayList>(owner) !is null)) && !path.isEmpty() && Character::isDigit(String::charAt(path, 0))) {
            int index = Integer::parseInt(path);
            if ((cast<ArrayList>(owner) !is null)) {
                ArrayList@ list = cast<ArrayList>(owner);
                return (index < list.size() ? list.get(index) : this.removed_GDInstructionVariables);
            }
            BasicArrayList@ list = cast<BasicArrayList>(owner);
            return (index < list.size() ? list.get(index) : this.removed_GDInstructionVariables);
        }
        if ((cast<Map>(owner) !is null)) {
            return (cast<Map>(owner)).get(jbox(path));
        }
        if (this.dynamic_GDInstructionVariables.containsKey(owner) && (cast<HashMap>(this.dynamic_GDInstructionVariables.get(owner))).containsKey(jbox(path))) {
            return (cast<HashMap>(this.dynamic_GDInstructionVariables.get(owner))).get(jbox(path));
        }
        Field@ field = this.field(owner, path);
        if (field is null) {
            if ((cast<GDVariableNames>(owner) !is null)) {
                JObject@ value = (cast<GDVariableNames>(owner)).getVariableByName(path);
                if (value !is GDVariableNameUtil::getInstance().NOT_FOUND) {
                    return value;
                }
            }
            return this.removed_GDInstructionVariables;
        }
        return field.get(owner);
    }
    

    bool has(JObject@ owner, string path)
    {
        if (String::indexOf(path, uint16('.')) > 0) {
            int dot = String::indexOf(path, uint16('.'));
            JObject@ jo2; return this.has(owner, String::substring(path, 0, dot)) && (((@jo2 = this.get(owner, String::substring(path, 0, dot))) is null || true) && this.has(jo2, String::substring(path, dot + 1)));
        }
        JObject@ value = this.get(owner, path);
        return value !is this.removed_GDInstructionVariables && value !is null;
    }
    

    void set(JObject@ owner, string path, JObject@ value)
    {
        if (path.isEmpty()) {
            return;
        }
        int dot = String::indexOf(path, uint16('.'));
        if (dot > 0) {
            string name = String::substring(path, 0, dot);
            if (!this.has(owner, name)) {
                this.set(owner, name, HashMap().jinit_HashMap());
            }
            auto jo3 = this.get(owner, name); this.set(jo3, String::substring(path, dot + 1), value);
            return;
        }
        if (jclass_isArray(jClassName(owner)) && Character::isDigit(String::charAt(path, 0)) && value !is this.removed_GDInstructionVariables) {
            int index = Integer::parseInt(path);
            if (index >= 0 && index < Array::getLength(owner)) {
                Array::set(owner, index, GDInstructionVariables::convert(jclass_getComponentType(jClassName(owner)), value));
                return;
            }
        }
        if ((cast<Map>(owner) !is null)) {
            Map@ values = cast<Map>(owner);
            if (value is this.removed_GDInstructionVariables) {
                values.remove(jbox(path));
            } else {
                values.put(jbox(path), value);
            }
            return;
        }
        Field@ field = this.field(owner, path);
        if (field is null && value !is this.removed_GDInstructionVariables && (cast<GDVariableNames>(owner) !is null) && (cast<GDVariableNames>(owner)).setVariableByName(path, value)) {
            return;
        }
        if (field !is null && value !is this.removed_GDInstructionVariables && !Modifier::isFinal(field.getModifiers()) && (!jclass_isPrimitive(field.getType()) || !((cast<JString>(value) !is null))) && (!jclass_isArray(jClassName(value)) || jclass_isAssignableFrom(field.getType(), jClassName(value)))) {
            field.set(owner, GDInstructionVariables::convert(field.getType(), value));
            if (this.dynamic_GDInstructionVariables.containsKey(owner)) {
                (cast<HashMap>(this.dynamic_GDInstructionVariables.get(owner))).remove(jbox(path));
            }
        } else {
            this.putDynamic(owner, path, value);
        }
    }
    

    void putDynamic(JObject@ owner, string path, JObject@ value)
    {
        if (!this.dynamic_GDInstructionVariables.containsKey(owner)) {
            this.dynamic_GDInstructionVariables.put(owner, HashMap().jinit_HashMap());
        }
        (cast<HashMap>(this.dynamic_GDInstructionVariables.get(owner))).put(jbox(path), value);
    }
    

    void appendAll(JObject@ owner, string source, string name)
    {
        JObject@ array_ = this.get(owner, source);
        JObject@ target = this.get(owner, name);
        if ((cast<JArrayRef>(array_) !is null) && (cast<JArrayRef>(target) !is null)) {
            string[]@[]@ rows = cast<array<string[]@>>(jrefOf(array_));
            string[]@[]@ previous = cast<array<string[]@>>(jrefOf(target));
            string[]@[]@ joined = array<string[]@>(int(previous.length()) + int(rows.length()));
            System::arraycopy(@previous, 0, @joined, 0, int(previous.length()));
            for (int index = 0; index < int(rows.length()); index++) {
                @joined[int(previous.length()) + index] = jarrayOf_String(Arrays::copyOf(rows[index], int(rows[index].length())));
            }
            this.set(owner, name, jboxRef(ref(@joined)));
            return;
        }
        int start = Array::getLength(target);
        int size = Array::getLength(array_);
        JObject@ result = Array::newInstance(jclass_getComponentType(jClassName(target)), start + size);
        System::arraycopy(@target, 0, @result, 0, start);
        for (int i = 0; i < size; i++) {
            JObject@ value = Array::get(array_, i);
            if ((cast<JArray_String>(value) !is null)) {
                Array::set(result, start + i, jbox(Arrays::copyOf(jarrayOf_String(value), int((jarrayOf_String(value)).length()))));
            } else {
                Array::set(result, start + i, value);
            }
        }
        this.set(owner, name, result);
    }
    

    void reorder(JObject@ owner, string name, bool shuffle)
    {
        JObject@ array_ = this.get(owner, name);
        for (int i = Array::getLength(array_) - 1; i > 0; i--) {
            if (shuffle) {
                int pick = int(jdoubleToInt((Math::random() * double((i + 1)))));
                JObject@ value = Array::get(array_, i);
                Array::set(array_, i, Array::get(array_, pick));
                Array::set(array_, pick, value);
            } else {
                int minimum = i;
                for (int j = 0; j < i; j++) {
                    if (Double::parseDouble(Array::get(array_, j).toString()) < Double::parseDouble(Array::get(array_, minimum).toString())) {
                        minimum = j;
                    }
                }
                JObject@ value = Array::get(array_, i);
                Array::set(array_, i, Array::get(array_, minimum));
                Array::set(array_, minimum, value);
            }
        }
    }
    

    void pushString(JObject@ owner, string path, string value)
    {
        JObject@ current = this.get(owner, path);
        int size = (current !is null && jclass_isArray(jClassName(current)) ? Array::getLength(current) : 0);
        string[]@ result = array<string>(size + 1);
        for (int index = 0; index < size; index++) {
            result[index] = jstr(Array::get(current, index));
        }
        result[size] = value;
        this.set(owner, path, jbox(result));
    }
    

    void removeChild(JObject@ owner, string path, string child)
    {
        if (this.has(owner, path)) {
            auto jo4 = this.get(owner, path); this.set(jo4, child, this.removed_GDInstructionVariables);
        }
    }
    

    string[]@ childKeys(JObject@ owner, string path)
    {
        if (!this.has(owner, path)) {
            return array<string>(0);
        }
        JObject@ value = this.get(owner, path);
        if ((cast<Map>(value) !is null)) {
            ArrayList@ names = ArrayList().jinit_ArrayList();
            { Iterator@ jeach1 = (cast<Map>(value)).keySet().iterator(); while (jeach1.hasNext()) {
                JObject@ key = jeach1.next();
                names.add(jbox(jstr(key)));
            } }
            return (jarrayOf_String(names.toArray(array<string>(0))));
        }
        if (jclass_isArray(jClassName(value)) || (cast<ArrayList>(value) !is null) || (cast<BasicArrayList>(value) !is null)) {
            string[]@ indices = array<string>(this.count(owner, path));
            for (int index = 0; index < int(indices.length()); index++) {
                indices[index] = Integer::toString(index);
            }
            return indices;
        }
        if ((cast<JString>(value) !is null) || (cast<JBoolean>(value) !is null) || (cast<Number>(value) !is null)) {
            return array<string>(0);
        }
        ArrayList@ names = ArrayList().jinit_ArrayList();
        { auto@ jeach2 = jclass_getFields(jClassName(value)); for (uint jindex2 = 0; jindex2 < jeach2.length(); jindex2++) {
            Field@ field = jeach2[jindex2];
            if (!Modifier::isStatic(field.getModifiers())) {
                names.add(jbox(field.getName()));
            }
        } }
        return this.structureKeys(value, jarrayOf_String(names.toArray(array<string>(0))));
    }
    

    string[]@ structureKeys(JObject@ structure, string[]@ declared)
    {
        ArrayList@ names = ArrayList().jinit_ArrayList();
        { auto@ jeach3 = declared; for (uint jindex3 = 0; jindex3 < jeach3.length(); jindex3++) {
            string name = jeach3[jindex3];
            if (this.has(structure, name)) {
                names.add(jbox(name));
            }
        } }
        if (this.dynamic_GDInstructionVariables.containsKey(structure)) {
            { Iterator@ jeach4 = (cast<HashMap>(this.dynamic_GDInstructionVariables.get(structure))).keySet().iterator(); while (jeach4.hasNext()) {
                string name = jstringOf(jeach4.next());
                if (!names.contains(jbox(name)) && this.has(structure, name)) {
                    names.add(jbox(name));
                }
            } }
        }
        return (jarrayOf_String(names.toArray(array<string>(0))));
    }
    

    int count(JObject@ owner, string name)
    {
        if (!this.has(owner, name)) {
            return 0;
        }
        JObject@ value = this.get(owner, name);
        if (jclass_isArray(jClassName(value))) {
            return Array::getLength(value);
        }
        if ((cast<Map>(value) !is null)) {
            return (cast<Map>(value)).size();
        }
        if ((cast<ArrayList>(value) !is null)) {
            return (cast<ArrayList>(value)).size();
        }
        if ((cast<BasicArrayList>(value) !is null)) {
            return (cast<BasicArrayList>(value)).size();
        }
        if ((cast<Number>(value) !is null) || (cast<JString>(value) !is null) || (cast<JBoolean>(value) !is null)) {
            return 0;
        }
        int count = 0;
        { auto@ jeach5 = jclass_getDeclaredFields(jClassName(value)); for (uint jindex5 = 0; jindex5 < jeach5.length(); jindex5++) {
            Field@ field = jeach5[jindex5];
            if (Modifier::isPublic(field.getModifiers()) && !Modifier::isStatic(field.getModifiers()) && this.has(value, field.getName())) {
                count++;
            }
        } }
        return count;
    }
    

    void removeAt(JObject@ owner, string path, int index)
    {
        if (!this.has(owner, path)) {
            return;
        }
        JObject@ current = this.get(owner, path);
        if (!jclass_isArray(jClassName(current)) && !((cast<BasicArrayList>(current) !is null)) && !((cast<ArrayList>(current) !is null))) {
            return;
        }
        int size = this.count(owner, path);
        int position = (index < 0 ? Math::max(0, size + index) : index);
        if (position >= size) {
            return;
        }
        if ((cast<ArrayList>(current) !is null)) {
            (cast<ArrayList>(current)).remove(position);
            return;
        }
        this.resize(owner, path, position, 0, false);
    }
    

    void resize(JObject@ owner, string name, int index, double number, bool push)
    {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, jbox(array<double> = {number}));
            }
            return;
        }
        JObject@ array_ = this.get(owner, name);
        int size = this.count(owner, name);
        if (!push && (index < 0 || index >= size)) {
            return;
        }
        if ((cast<BasicArrayList>(array_) !is null)) {
            BasicArrayList@ list = cast<BasicArrayList>(array_);
            if (push) {
                list.add(Double::valueOf(number));
            } else {
                list.remove(Integer::valueOf(index));
            }
            return;
        }
        string type = jclass_getComponentType(jClassName(array_));
        if (type.isEmpty()) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Expected array " + name));
        }
        JObject@ result = Array::newInstance(type, (push ? size + 1 : size - 1));
        if (push) {
            System::arraycopy(@array_, 0, @result, 0, size);
            Array::set(result, size, GDInstructionVariables::convert(type, Double::valueOf(number)));
        } else {
            System::arraycopy(@array_, 0, @result, 0, index);
            System::arraycopy(@array_, index + 1, @result, index, size - index - 1);
        }
        this.set(owner, name, result);
    }
    

    void collect(JObject@ owner, string anyType, ArrayList@ layers)
    {
        string list = anyType + "GDGameLayerList";
        if (this.has(owner, list)) {
            this.collectList(cast<BasicArrayList>(this.get(owner, list)), layers);
        } else if (this.has(owner, list + "OfList")) {
            this.collectList(cast<BasicArrayList>(this.get(owner, list + "OfList")), layers);
        } else if ((cast<GDSceneGlobals>(owner) !is null)) {
            GDInstructionState@ state = (cast<GDSceneGlobals>(owner)).instructions;
            if (state.layerListMap.containsKey(jbox(anyType))) {
                this.collectList(cast<BasicArrayList>(state.layerListMap.get(jbox(anyType))), layers);
            }
        }
    }
    

    void collectList(BasicArrayList@ list, ArrayList@ layers)
    {
        for (int index = 0; index < list.size(); index++) {
            JObject@ element = list.get(index);
            if ((cast<GDGameLayer>(element) !is null)) {
                layers.add(cast<GDGameLayer>(element));
            } else if ((cast<BasicArrayList>(element) !is null)) {
                this.collectList(cast<BasicArrayList>(element), layers);
            }
        }
    }
}

namespace GDInstructionVariables
{
    

    JObject@ convert(string type, JObject@ value)
    {
        if (type == "String") {
            return jbox(value.toString());
        }
        if ((cast<Number>(value) !is null)) {
            Number@ number = cast<Number>(value);
            if (type == Integer::TYPE) {
                return Integer::valueOf(number.intValue());
            }
            if (type == Long::TYPE) {
                return Long::valueOf(number.longValue());
            }
            if (type == Float::TYPE) {
                return Float::valueOf(number.floatValue());
            }
            if (type == Double::TYPE) {
                return Double::valueOf(number.doubleValue());
            }
            if (type == Short::TYPE) {
                return (Short::valueOf(number.shortValue()));
            }
        }
        return value;
    }
}

