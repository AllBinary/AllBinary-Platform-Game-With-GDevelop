// Generated Code Do Not Modify
// package org.allbinary.game.canvas

::GDInstructionVariables <- class(::JObject) {
    static jclassname = "GDInstructionVariables";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    dynamic = null;
    fields = null;
    removed = null;

    function initFields_GDInstructionVariables() {
        this.dynamic = ::WeakHashMap().jinit_WeakHashMap_0();
        this.fields = ::HashMap().jinit_HashMap_0();
        this.removed = ::JObject().jinit_JObject_0();
    }

    function jinit_GDInstructionVariables_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDInstructionVariables();
        return this;
    }
    

    function reset_0() {
        this.dynamic.clear_0();
    }
    

    function field_2(owner, key) {
        local type_ = ::jgetclass(owner);
        if (!this.fields.containsKey_1(type_)) {
            local names = ::HashMap().jinit_HashMap_0();
            foreach (field in ::jforeach(type_.getFields_0())) {
                if (!::Modifier.isStatic_1(field.getModifiers_0())) {
                    local previous = names.get_1(::jcall(field, "getName_0"));
                    if (((previous == null) || previous.getDeclaringClass_0().isAssignableFrom_1(field.getDeclaringClass_0()))) {
                        names.put_2(::jcall(field, "getName_0"), field);
                    }
                }
            }
            this.fields.put_2(type_, names);
        }
        if ((!::jcall(key, "isEmpty_0") && ::Character.isDigit_1(::jcall(key, "charAt_1", 0)))) {
            return this.fields.get_1(type_).get_1(("_" + key));
        }
        return this.fields.get_1(type_).get_1(key);
    }
    

    function get_2(owner, path) {
        if (((owner == null) || (owner == this.removed))) {
            return this.removed;
        }
        local dot = ::jcall(path, "indexOf_1", '.');
        if ((dot > 0)) {
            return this.get_2(this.get_2(owner, ::jcall(path, "substring_2", 0, dot)), ::jcall(path, "substring_1", ::jint(dot + 1)));
        }
        if (((::jgetclass(owner).isArray_0() && !::jcall(path, "isEmpty_0")) && ::Character.isDigit_1(::jcall(path, "charAt_1", 0)))) {
            local index = ::Integer.parseInt_1(path);
            if (((index >= 0) && (index < ::Array.getLength_1(owner)))) {
                return ::Array.get_2(owner, index);
            }
        }
        if (((((::jinstanceof(owner, "ArrayList") || ::jinstanceof(owner, "BasicArrayList"))) && !::jcall(path, "isEmpty_0")) && ::Character.isDigit_1(::jcall(path, "charAt_1", 0)))) {
            local index = ::Integer.parseInt_1(path);
            if (::jinstanceof(owner, "ArrayList")) {
                local list = owner;
                return ((index < list.size_0()) ? list.get_1(index) : this.removed);
            }
            local list = owner;
            return ((index < list.size_0()) ? list.get_1(index) : this.removed);
        }
        if (::jinstanceof(owner, "Map")) {
            return (owner).get_1(path);
        }
        if ((this.dynamic.containsKey_1(owner) && this.dynamic.get_1(owner).containsKey_1(path))) {
            return this.dynamic.get_1(owner).get_1(path);
        }
        local field = this.field_2(owner, path);
        if ((field == null)) {
            if (::jinstanceof(owner, "GDVariableNames")) {
                local value = (owner).getVariableByName_1(path);
                if ((value != ::GDVariableNameUtil.getInstance_0().NOT_FOUND)) {
                    return value;
                }
            }
            return this.removed;
        }
        return field.get_1(owner);
    }
    

    function has_2(owner, path) {
        if ((::jcall(path, "indexOf_1", '.') > 0)) {
            local dot = ::jcall(path, "indexOf_1", '.');
            return (this.has_2(owner, ::jcall(path, "substring_2", 0, dot)) && this.has_2(this.get_2(owner, ::jcall(path, "substring_2", 0, dot)), ::jcall(path, "substring_1", ::jint(dot + 1))));
        }
        local value = this.get_2(owner, path);
        return ((value != this.removed) && (value != null));
    }
    

    function convert_2(type_, value) {
        if ((type_ == "String")) {
            return ::jcall(value, "toString_0");
        }
        if (::jinstanceof(value, "Number")) {
            local number = value;
            if ((type_ == ::jinheritedstatic(::Integer, "TYPE"))) {
                return ::jcall(number, "intValue_0");
            }
            if ((type_ == ::jinheritedstatic(::Long, "TYPE"))) {
                return ::jcall(number, "longValue_0");
            }
            if ((type_ == ::jinheritedstatic(::Float, "TYPE"))) {
                return ::jcall(number, "floatValue_0");
            }
            if ((type_ == ::jinheritedstatic(::Double, "TYPE"))) {
                return ::jcall(number, "doubleValue_0");
            }
            if ((type_ == ::jinheritedstatic(::Short, "TYPE"))) {
                return ::jcall(number, "shortValue_0");
            }
        }
        return value;
    }
    

    function set_3(owner, path, value) {
        if (::jcall(path, "isEmpty_0")) {
            return;
        }
        local dot = ::jcall(path, "indexOf_1", '.');
        if ((dot > 0)) {
            local name = ::jcall(path, "substring_2", 0, dot);
            if (!this.has_2(owner, name)) {
                this.set_3(owner, name, ::HashMap().jinit_HashMap_0());
            }
            this.set_3(this.get_2(owner, name), ::jcall(path, "substring_1", ::jint(dot + 1)), value);
            return;
        }
        if (((::jgetclass(owner).isArray_0() && ::Character.isDigit_1(::jcall(path, "charAt_1", 0))) && (value != this.removed))) {
            local index = ::Integer.parseInt_1(path);
            if (((index >= 0) && (index < ::Array.getLength_1(owner)))) {
                ::Array.set_3(owner, index, ::GDInstructionVariables.convert_2(::jgetclass(owner).getComponentType_0(), value));
                return;
            }
        }
        if (::jinstanceof(owner, "Map")) {
            local values = owner;
            if ((value == this.removed)) {
                values.remove_1(path);
            } else {
                values.put_2(path, value);
            }
            return;
        }
        local field = this.field_2(owner, path);
        if (((((field == null) && (value != this.removed)) && ::jinstanceof(owner, "GDVariableNames")) && (owner).setVariableByName_2(path, value))) {
            return;
        }
        if ((((((field != null) && (value != this.removed)) && !::Modifier.isFinal_1(field.getModifiers_0())) && ((!field.getType_0().isPrimitive_0() || !(::jinstanceof(value, "String"))))) && ((!::jgetclass(value).isArray_0() || field.getType_0().isAssignableFrom_1(::jgetclass(value)))))) {
            field.set_2(owner, ::GDInstructionVariables.convert_2(field.getType_0(), value));
            if (this.dynamic.containsKey_1(owner)) {
                this.dynamic.get_1(owner).remove_1(path);
            }
        } else {
            this.putDynamic_3(owner, path, value);
        }
    }
    

    function putDynamic_3(owner, path, value) {
        if (!this.dynamic.containsKey_1(owner)) {
            this.dynamic.put_2(owner, ::HashMap().jinit_HashMap_0());
        }
        this.dynamic.get_1(owner).put_2(path, value);
    }
    

    function appendAll_3(owner, source, name) {
        local array_ = this.get_2(owner, source);
        local target = this.get_2(owner, name);
        if ((::jinstanceof(array_, "") && ::jinstanceof(target, ""))) {
            local rows = array_;
            local previous = target;
            local joined = ::jnewarray(::jint(previous.len() + rows.len()), null);
            ::System.arraycopy_5(previous, 0, joined, 0, previous.len());
            for (local index = 0; (index < rows.len()); index++) {
                { let jix1 = ::jint(previous.len() + index); joined[jix1] = ::Arrays.copyOf_2(rows[index], rows[index].len()) };
            }
            this.set_3(owner, name, joined);
            return;
        }
        local start = ::Array.getLength_1(target);
        local size = ::Array.getLength_1(array_);
        local result = ::Array.newInstance_2(::jgetclass(target).getComponentType_0(), ::jint(start + size));
        ::System.arraycopy_5(target, 0, result, 0, start);
        for (local i = 0; (i < size); i++) {
            local value = ::Array.get_2(array_, i);
            if (::jinstanceof(value, "")) {
                ::Array.set_3(result, ::jint(start + i), ::Arrays.copyOf_2(value, (value).len()));
            } else {
                ::Array.set_3(result, ::jint(start + i), value);
            }
        }
        this.set_3(owner, name, result);
    }
    

    function reorder_3(owner, name, shuffle) {
        local array_ = this.get_2(owner, name);
        for (local i = (::Array.getLength_1(array_) - 1); (i > 0); i--) {
            if (shuffle) {
                local pick = ::jd2i(((::Math.random_0() * ((::jint(i + 1))).tofloat())));
                local value = ::Array.get_2(array_, i);
                ::Array.set_3(array_, i, ::Array.get_2(array_, pick));
                ::Array.set_3(array_, pick, value);
            } else {
                local minimum = i;
                for (local j = 0; (j < i); j++) {
                    if ((::Double.parseDouble_1(::jcall(::Array.get_2(array_, j), "toString_0")) < ::Double.parseDouble_1(::jcall(::Array.get_2(array_, minimum), "toString_0")))) {
                        minimum = j;
                    }
                }
                local value = ::Array.get_2(array_, i);
                ::Array.set_3(array_, i, ::Array.get_2(array_, minimum));
                ::Array.set_3(array_, minimum, value);
            }
        }
    }
    

    function pushString_3(owner, path, value) {
        local current = this.get_2(owner, path);
        local size = (((current != null) && ::jgetclass(current).isArray_0()) ? ::Array.getLength_1(current) : 0);
        local result = ::jnewarray(::jint(size + 1), null);
        for (local index = 0; (index < size); index++) {
            result[index] = ::String.valueOf_1(::Array.get_2(current, index));
        }
        result[size] = value;
        this.set_3(owner, path, result);
    }
    

    function removeChild_3(owner, path, child) {
        if (this.has_2(owner, path)) {
            this.set_3(this.get_2(owner, path), child, this.removed);
        }
    }
    

    function childKeys_2(owner, path) {
        if (!this.has_2(owner, path)) {
            return ::jnewarray(0, null);
        }
        local value = this.get_2(owner, path);
        if (::jinstanceof(value, "Map")) {
            local names = ::ArrayList().jinit_ArrayList_0();
            foreach (key in ::jforeach((value).keySet_0())) {
                names.add_1(::String.valueOf_1(key));
            }
            return names.toArray_1(::jnewarray(0, null));
        }
        if (((::jgetclass(value).isArray_0() || ::jinstanceof(value, "ArrayList")) || ::jinstanceof(value, "BasicArrayList"))) {
            local indices = ::jnewarray(this.count_2(owner, path), null);
            for (local index = 0; (index < indices.len()); index++) {
                indices[index] = ::Integer.toString_1(index);
            }
            return indices;
        }
        if (((::jinstanceof(value, "String") || ::jinstanceof(value, "Boolean")) || ::jinstanceof(value, "Number"))) {
            return ::jnewarray(0, null);
        }
        local names = ::ArrayList().jinit_ArrayList_0();
        foreach (field in ::jforeach(::jgetclass(value).getFields_0())) {
            if (!::Modifier.isStatic_1(field.getModifiers_0())) {
                names.add_1(::jcall(field, "getName_0"));
            }
        }
        return this.structureKeys_2(value, names.toArray_1(::jnewarray(0, null)));
    }
    

    function structureKeys_2(structure, declared) {
        local names = ::ArrayList().jinit_ArrayList_0();
        foreach (name in ::jforeach(declared)) {
            if (this.has_2(structure, name)) {
                names.add_1(name);
            }
        }
        if (this.dynamic.containsKey_1(structure)) {
            foreach (name in ::jforeach(this.dynamic.get_1(structure).keySet_0())) {
                if ((!::jcall(names, "contains_1", name) && this.has_2(structure, name))) {
                    names.add_1(name);
                }
            }
        }
        return names.toArray_1(::jnewarray(0, null));
    }
    

    function count_2(owner, name) {
        if (!this.has_2(owner, name)) {
            return 0;
        }
        local value = this.get_2(owner, name);
        if (::jgetclass(value).isArray_0()) {
            return ::Array.getLength_1(value);
        }
        if (::jinstanceof(value, "Map")) {
            return (value).size_0();
        }
        if (::jinstanceof(value, "ArrayList")) {
            return (value).size_0();
        }
        if (::jinstanceof(value, "BasicArrayList")) {
            return (value).size_0();
        }
        if (((::jinstanceof(value, "Number") || ::jinstanceof(value, "String")) || ::jinstanceof(value, "Boolean"))) {
            return 0;
        }
        local count = 0;
        foreach (field in ::jforeach(::jgetclass(value).getDeclaredFields_0())) {
            if (((::Modifier.isPublic_1(field.getModifiers_0()) && !::Modifier.isStatic_1(field.getModifiers_0())) && this.has_2(value, ::jcall(field, "getName_0")))) {
                count += (count != 2147483647 ? 1 : -4294967295);
            }
        }
        return count;
    }
    

    function removeAt_3(owner, path, index) {
        if (!this.has_2(owner, path)) {
            return;
        }
        local current = this.get_2(owner, path);
        if (((!::jgetclass(current).isArray_0() && !(::jinstanceof(current, "BasicArrayList"))) && !(::jinstanceof(current, "ArrayList")))) {
            return;
        }
        local size = this.count_2(owner, path);
        local position = ((index < 0) ? ::Math.max_2(0, ::jint(size + index)) : index);
        if ((position >= size)) {
            return;
        }
        if (::jinstanceof(current, "ArrayList")) {
            (current).remove_1(position);
            return;
        }
        this.resize_5(owner, path, position, 0, false);
    }
    

    function resize_5(owner, name, index, number, push) {
        if (!this.has_2(owner, name)) {
            if (push) {
                this.set_3(owner, name, [number]);
            }
            return;
        }
        local array_ = this.get_2(owner, name);
        local size = this.count_2(owner, name);
        if ((!push && (((index < 0) || (index >= size))))) {
            return;
        }
        if (::jinstanceof(array_, "BasicArrayList")) {
            local list = array_;
            if (push) {
                list.add_1(::Double.valueOf_1(number));
            } else {
                list.remove_1(index);
            }
            return;
        }
        local type_ = ::jgetclass(array_).getComponentType_0();
        if ((type_ == null)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Expected array " + name));
        }
        local result = ::Array.newInstance_2(type_, (push ? ::jint(size + 1) : ::jint(size - 1)));
        if (push) {
            ::System.arraycopy_5(array_, 0, result, 0, size);
            ::Array.set_3(result, size, ::GDInstructionVariables.convert_2(type_, number));
        } else {
            ::System.arraycopy_5(array_, 0, result, 0, index);
            ::System.arraycopy_5(array_, ::jint(index + 1), result, index, ::jint(::jint(size - index) - 1));
        }
        this.set_3(owner, name, result);
    }
    

    function collect_3(owner, anyType, layers) {
        local list = (anyType + "GDGameLayerList");
        if (this.has_2(owner, list)) {
            this.collectList_2(this.get_2(owner, list), layers);
        } else if (this.has_2(owner, (list + "OfList"))) {
            this.collectList_2(this.get_2(owner, (list + "OfList")), layers);
        } else if (::jinstanceof(owner, "GDSceneGlobals")) {
            local state = (owner).instructions;
            if (state.layerListMap.containsKey_1(anyType)) {
                this.collectList_2(state.layerListMap.get_1(anyType), layers);
            }
        }
    }
    

    function collectList_2(list, layers) {
        for (local index = 0; (index < list.size_0()); index++) {
            local element = list.get_1(index);
            if (::jinstanceof(element, "GDGameLayer")) {
                layers.add_1(element);
            } else if (::jinstanceof(element, "BasicArrayList")) {
                this.collectList_2(element, layers);
            }
        }
    }
}


