# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.lang.reflect.Array
# java-import java.lang.reflect.Field
# java-import java.lang.reflect.Modifier
# java-import java.util.ArrayList
# java-import java.util.Arrays
# java-import java.util.HashMap
# java-import java.util.Map
# java-import java.util.WeakHashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.util.BasicArrayList

mutable struct GDInstructionVariables <: JObject
    dynamic_pGDInstructionVariables::Any
    fields_pGDInstructionVariables::Any
    removed_pGDInstructionVariables::Any
    GDInstructionVariables() = new(nothing, nothing, nothing)
end


function initFieldsGDInstructionVariables(this::GDInstructionVariables)
    this.dynamic_pGDInstructionVariables = AllBinary.newWeakHashMap()
    this.fields_pGDInstructionVariables = AllBinary.newHashMap()
    this.removed_pGDInstructionVariables = JBaseObject()
    nothing
end

function initGDInstructionVariables(this::GDInstructionVariables)
    initFieldsGDInstructionVariables(this)
end

function newGDInstructionVariables()
    this = GDInstructionVariables()
    initGDInstructionVariables(this)
    this
end


function reset(this::GDInstructionVariables)
        AllBinary.clear(this.dynamic_pGDInstructionVariables)
        nothing
end


function field(this::GDInstructionVariables, owner, key)
        local type_ = getClass(owner)
        if !AllBinary.containsKey(this.fields_pGDInstructionVariables, type_)
            local names = AllBinary.newHashMap()
            for field in jIterable(AllBinary.getFields(type_))
                if !AllBinary.isStatic(Modifier, AllBinary.getModifiers(field))
                    local previous = AllBinary.get(names, AllBinary.getName(field))
                    if previous === nothing || AllBinary.isAssignableFrom(AllBinary.getDeclaringClass(previous), AllBinary.getDeclaringClass(field))
                        AllBinary.put(names, AllBinary.getName(field), field)
                    end
                end
            end
            AllBinary.put(this.fields_pGDInstructionVariables, type_, names)
        end
        if !Base.isempty(key) && AllBinary.isDigit(Character, jCharAt(key, (0 % Int32)))
            return AllBinary.get(AllBinary.get(this.fields_pGDInstructionVariables, type_), jstr("_") * jstr(key))
        end
        return AllBinary.get(AllBinary.get(this.fields_pGDInstructionVariables, type_), key)
end


function get(this::GDInstructionVariables, owner, path)
        if owner === nothing || owner === this.removed_pGDInstructionVariables
            return this.removed_pGDInstructionVariables
        end
        local dot::Int32 = jIndexOf(path, UInt16('.'))
        if dot > (0 % Int32)
            return AllBinary.get(this, AllBinary.get(this, owner, jSubstring(path, (0 % Int32), dot)), jSubstring(path, dot + (1 % Int32)))
        end
        if AllBinary.isArray(getClass(owner)) && !Base.isempty(path) && AllBinary.isDigit(Character, jCharAt(path, (0 % Int32)))
            local index::Int32 = jParseInteger(Int32, path)
            if index >= (0 % Int32) && index < AllBinary.getLength(Array, owner)
                return AllBinary.get(Array, owner, index)
            end
        end
        if (jIsCollection(owner, :ArrayList) || Base.isa(owner, BasicArrayList)) && !Base.isempty(path) && AllBinary.isDigit(Character, jCharAt(path, (0 % Int32)))
            index = jAs(Int32, jParseInteger(Int32, path))
            if jIsCollection(owner, :ArrayList)
                local list = (owner)
                return (index < AllBinary.size(list) ? AllBinary.get(list, index) : this.removed_pGDInstructionVariables)
            end
            list = (owner)
            return (index < AllBinary.size(list) ? AllBinary.get(list, index) : this.removed_pGDInstructionVariables)
        end
        if jIsCollection(owner, :Map)
            return AllBinary.get(((owner)), path)
        end
        if AllBinary.containsKey(this.dynamic_pGDInstructionVariables, owner) && AllBinary.containsKey(AllBinary.get(this.dynamic_pGDInstructionVariables, owner), path)
            return AllBinary.get(AllBinary.get(this.dynamic_pGDInstructionVariables, owner), path)
        end
        local field = AllBinary.field(this, owner, path)
        if field === nothing
            if Base.isa(owner, GDVariableNames)
                local value = AllBinary.getVariableByName(((owner)), path)
                if value !== AllBinary.getInstance(GDVariableNameUtil).NOT_FOUND
                    return value
                end
            end
            return this.removed_pGDInstructionVariables
        end
        return AllBinary.get(field, owner)
end


function has(this::GDInstructionVariables, owner, path)
        if jIndexOf(path, UInt16('.')) > (0 % Int32)
            local dot::Int32 = jIndexOf(path, UInt16('.'))
            return AllBinary.has(this, owner, jSubstring(path, (0 % Int32), dot)) && AllBinary.has(this, AllBinary.get(this, owner, jSubstring(path, (0 % Int32), dot)), jSubstring(path, dot + (1 % Int32)))
        end
        local value = AllBinary.get(this, owner, path)
        return value !== this.removed_pGDInstructionVariables && value !== nothing
end


function convert(::Type{GDInstructionVariables}, type_::jOverloadType(:Class), value)
        if type_ === String
            return AllBinary.toString(value)
        end
        if Base.isa(value, Number)
            local number = (value)
            if type_ === staticGet_TYPE(Integer)
                return AllBinary.intValue(number)
            end
            if type_ === staticGet_TYPE(Long)
                return AllBinary.longValue(number)
            end
            if type_ === staticGet_TYPE(Float)
                return AllBinary.floatValue(number)
            end
            if type_ === staticGet_TYPE(Double)
                return AllBinary.doubleValue(number)
            end
            if type_ === staticGet_TYPE(Short)
                return AllBinary.shortValue(number)
            end
        end
        return value
end


function set(this::GDInstructionVariables, owner, path, value)
        if Base.isempty(path)
            return
        end
        local dot::Int32 = jIndexOf(path, UInt16('.'))
        if dot > (0 % Int32)
            local name = jSubstring(path, (0 % Int32), dot)
            if !AllBinary.has(this, owner, name)
                AllBinary.set(this, owner, name, AllBinary.newHashMap())
            end
            AllBinary.set(this, AllBinary.get(this, owner, name), jSubstring(path, dot + (1 % Int32)), value)
            return
        end
        if AllBinary.isArray(getClass(owner)) && AllBinary.isDigit(Character, jCharAt(path, (0 % Int32))) && value !== this.removed_pGDInstructionVariables
            local index::Int32 = jParseInteger(Int32, path)
            if index >= (0 % Int32) && index < AllBinary.getLength(Array, owner)
                AllBinary.set(Array, owner, index, AllBinary.convert(GDInstructionVariables, AllBinary.getComponentType(getClass(owner)), value))
                return
            end
        end
        if jIsCollection(owner, :Map)
            local values = (owner)
            if value === this.removed_pGDInstructionVariables
                AllBinary.remove(values, path)
            else
                AllBinary.put(values, path, value)
            end
            return
        end
        local field = AllBinary.field(this, owner, path)
        if field === nothing && value !== this.removed_pGDInstructionVariables && Base.isa(owner, GDVariableNames) && AllBinary.setVariableByName(((owner)), path, value)
            return
        end
        if field !== nothing && value !== this.removed_pGDInstructionVariables && !AllBinary.isFinal(Modifier, AllBinary.getModifiers(field)) && (!AllBinary.isPrimitive(AllBinary.getType(field)) || !(Base.isa(value, String))) && (!AllBinary.isArray(getClass(value)) || AllBinary.isAssignableFrom(AllBinary.getType(field), getClass(value)))
            AllBinary.set(field, owner, AllBinary.convert(GDInstructionVariables, AllBinary.getType(field), value))
            if AllBinary.containsKey(this.dynamic_pGDInstructionVariables, owner)
                AllBinary.remove(AllBinary.get(this.dynamic_pGDInstructionVariables, owner), path)
            end
        else
            AllBinary.putDynamic(this, owner, path, value)
        end
        nothing
end


function putDynamic(this::GDInstructionVariables, owner, path, value)
        if !AllBinary.containsKey(this.dynamic_pGDInstructionVariables, owner)
            AllBinary.put(this.dynamic_pGDInstructionVariables, owner, AllBinary.newHashMap())
        end
        AllBinary.put(AllBinary.get(this.dynamic_pGDInstructionVariables, owner), path, value)
        nothing
end


function appendAll(this::GDInstructionVariables, owner, source, name)
        local array = AllBinary.get(this, owner, source)
        local target = AllBinary.get(this, owner, name)
        if Base.isa(array, AbstractVector) && Base.isa(target, AbstractVector)
            local rows = (array)
            local previous = (target)
            local joined = jNewArray(Any, jArrayLength(previous) + jArrayLength(rows), nothing)
            jArraycopy(previous, (0 % Int32), joined, (0 % Int32), jArrayLength(previous))
            let
                local index::Int32 = (0 % Int32)
                while index < jArrayLength(rows)
                joined[jArrayLength(previous) + index + 1] = AllBinary.copyOf(Arrays, rows[index + 1], jArrayLength(rows[index + 1]))
                    index += Int32(1)
                end
            end
            AllBinary.set(this, owner, name, joined)
            return
        end
        local start::Int32 = AllBinary.getLength(Array, target)
        local size::Int32 = AllBinary.getLength(Array, array)
        local result = AllBinary.newInstance(Array, AllBinary.getComponentType(getClass(target)), start + size)
        jArraycopy(target, (0 % Int32), result, (0 % Int32), start)
        let
            local i::Int32 = (0 % Int32)
            while i < size
            local value = AllBinary.get(Array, array, i)
            if Base.isa(value, AbstractVector)
                AllBinary.set(Array, result, start + i, AllBinary.copyOf(Arrays, (value), jArrayLength(((value)))))
            else
                AllBinary.set(Array, result, start + i, value)
            end
                i += Int32(1)
            end
        end
        AllBinary.set(this, owner, name, result)
        nothing
end


function reorder(this::GDInstructionVariables, owner, name, shuffle)
        local array = AllBinary.get(this, owner, name)
        let
            local i::Int32 = jSub(AllBinary.getLength(Array, array), (1 % Int32))
            while i > (0 % Int32)
            if shuffle
                local pick::Int32 = (jToInt32((jMath_random() * Float64((i + (1 % Int32))))) % Int32)
                value = AllBinary.get(Array, array, i)
                AllBinary.set(Array, array, i, AllBinary.get(Array, array, pick))
                AllBinary.set(Array, array, pick, value)
            else
                local minimum::Int32 = i
                let
                    local j::Int32 = (0 % Int32)
                    while j < i
                    if Base.parse(Float64, AllBinary.toString(AllBinary.get(Array, array, j))) < Base.parse(Float64, AllBinary.toString(AllBinary.get(Array, array, minimum)))
                        minimum = j
                    end
                        j += Int32(1)
                    end
                end
                local value = AllBinary.get(Array, array, i)
                AllBinary.set(Array, array, i, AllBinary.get(Array, array, minimum))
                AllBinary.set(Array, array, minimum, value)
            end
                i -= Int32(1)
            end
        end
        nothing
end


function pushString(this::GDInstructionVariables, owner, path, value)
        local current = AllBinary.get(this, owner, path)
        local size::Int32 = (current !== nothing && AllBinary.isArray(getClass(current)) ? AllBinary.getLength(Array, current) : (0 % Int32))
        local result = jNewArray(Any, size + (1 % Int32), nothing)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            result[index + 1] = jstr(AllBinary.get(Array, current, index))
                index += Int32(1)
            end
        end
        result[size + 1] = value
        AllBinary.set(this, owner, path, result)
        nothing
end


function removeChild(this::GDInstructionVariables, owner, path, child)
        if AllBinary.has(this, owner, path)
            AllBinary.set(this, AllBinary.get(this, owner, path), child, this.removed_pGDInstructionVariables)
        end
        nothing
end


function childKeys(this::GDInstructionVariables, owner, path)
        if !AllBinary.has(this, owner, path)
            return jNewArray(Any, (0 % Int32), nothing)
        end
        local value = AllBinary.get(this, owner, path)
        if jIsCollection(value, :Map)
            local names = AllBinary.newArrayList()
            for key in jIterable(AllBinary.keySet(((value))))
                AllBinary.add(names, jstr(key))
            end
            return AllBinary.toArray(names, jNewArray(Any, (0 % Int32), nothing))
        end
        if AllBinary.isArray(getClass(value)) || jIsCollection(value, :ArrayList) || Base.isa(value, BasicArrayList)
            local indices = jNewArray(Any, AllBinary.count(this, owner, path), nothing)
            let
                local index::Int32 = (0 % Int32)
                while index < jArrayLength(indices)
                indices[index + 1] = jstr(index)
                    index += Int32(1)
                end
            end
            return indices
        end
        if Base.isa(value, String) || Base.isa(value, Bool) || Base.isa(value, Number)
            return jNewArray(Any, (0 % Int32), nothing)
        end
        names = AllBinary.newArrayList()
        for field in jIterable(AllBinary.getFields(getClass(value)))
            if !AllBinary.isStatic(Modifier, AllBinary.getModifiers(field))
                AllBinary.add(names, AllBinary.getName(field))
            end
        end
        return AllBinary.structureKeys(this, value, AllBinary.toArray(names, jNewArray(Any, (0 % Int32), nothing)))
end


function structureKeys(this::GDInstructionVariables, structure, declared)
        local names = AllBinary.newArrayList()
        for name in jIterable(declared)
            if AllBinary.has(this, structure, name)
                AllBinary.add(names, name)
            end
        end
        if AllBinary.containsKey(this.dynamic_pGDInstructionVariables, structure)
            for name in jIterable(AllBinary.keySet(AllBinary.get(this.dynamic_pGDInstructionVariables, structure)))
                if !AllBinary.contains(names, name) && AllBinary.has(this, structure, name)
                    AllBinary.add(names, name)
                end
            end
        end
        return AllBinary.toArray(names, jNewArray(Any, (0 % Int32), nothing))
end


function count(this::GDInstructionVariables, owner, name)
        if !AllBinary.has(this, owner, name)
            return (0 % Int32)
        end
        local value = AllBinary.get(this, owner, name)
        if AllBinary.isArray(getClass(value))
            return jAs(Int32, AllBinary.getLength(Array, value))
        end
        if jIsCollection(value, :Map)
            return AllBinary.size(((value)))
        end
        if jIsCollection(value, :ArrayList)
            return AllBinary.size(((value)))
        end
        if Base.isa(value, BasicArrayList)
            return AllBinary.size(((value)))
        end
        if Base.isa(value, Number) || Base.isa(value, String) || Base.isa(value, Bool)
            return (0 % Int32)
        end
        local count::Int32 = (0 % Int32)
        for field in jIterable(AllBinary.getDeclaredFields(getClass(value)))
            if AllBinary.isPublic(Modifier, AllBinary.getModifiers(field)) && !AllBinary.isStatic(Modifier, AllBinary.getModifiers(field)) && AllBinary.has(this, value, AllBinary.getName(field))
                count += Int32(1)
            end
        end
        return count
end


function removeAt(this::GDInstructionVariables, owner, path, index)
        index = jAs(Int32, index)
        if !AllBinary.has(this, owner, path)
            return
        end
        local current = AllBinary.get(this, owner, path)
        if !AllBinary.isArray(getClass(current)) && !(Base.isa(current, BasicArrayList)) && !(jIsCollection(current, :ArrayList))
            return
        end
        local size::Int32 = AllBinary.count(this, owner, path)
        local position::Int32 = (index < (0 % Int32) ? Base.max((0 % Int32), size + index) : index)
        if position >= size
            return
        end
        if jIsCollection(current, :ArrayList)
            AllBinary.remove(((current)), position)
            return
        end
        AllBinary.resize(this, owner, path, position, (0 % Int32), false)
        nothing
end


function resize(this::GDInstructionVariables, owner, name, index, number, push)
        index = jAs(Int32, index)
        number = jAs(Float64, number)
        if !AllBinary.has(this, owner, name)
            if push
                AllBinary.set(this, owner, name, Float64[number])
            end
            return
        end
        local array = AllBinary.get(this, owner, name)
        local size::Int32 = AllBinary.count(this, owner, name)
        if !push && (index < (0 % Int32) || index >= size)
            return
        end
        if Base.isa(array, BasicArrayList)
            local list = (array)
            if push
                AllBinary.add(list, AllBinary.valueOf(Double, number))
            else
                AllBinary.remove(list, index)
            end
            return
        end
        local type_ = AllBinary.getComponentType(getClass(array))
        if type_ === nothing
            throw(jNewException("IllegalArgumentException", jstr("Expected array ") * jstr(name)))
        end
        local result = AllBinary.newInstance(Array, type_, (push ? size + (1 % Int32) : size - (1 % Int32)))
        if push
            jArraycopy(array, (0 % Int32), result, (0 % Int32), size)
            AllBinary.set(Array, result, size, AllBinary.convert(GDInstructionVariables, type_, number))
        else
            jArraycopy(array, (0 % Int32), result, (0 % Int32), index)
            jArraycopy(array, index + (1 % Int32), result, index, size - index - (1 % Int32))
        end
        AllBinary.set(this, owner, name, result)
        nothing
end


function collect(this::GDInstructionVariables, owner, anyType, layers::jOverloadType(:ArrayList))
        local list = jstr(anyType) * jstr("GDGameLayerList")
        if AllBinary.has(this, owner, list)
            AllBinary.collectList(this, (AllBinary.get(this, owner, list)), layers)
        elseif AllBinary.has(this, owner, jstr(list) * jstr("OfList"))
            AllBinary.collectList(this, (AllBinary.get(this, owner, jstr(list) * jstr("OfList"))), layers)
        elseif Base.isa(owner, GDSceneGlobals)
            local state = ((owner)).instructions
            if AllBinary.containsKey(state.layerListMap, anyType)
                AllBinary.collectList(this, AllBinary.get(state.layerListMap, anyType), layers)
            end
        end
        nothing
end


function collectList(this::GDInstructionVariables, list::jOverloadType(:BasicArrayList), layers::jOverloadType(:ArrayList))
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(list)
            local element = AllBinary.get(list, index)
            if Base.isa(element, GDGameLayer)
                AllBinary.add(layers, (element))
            elseif Base.isa(element, BasicArrayList)
                AllBinary.collectList(this, (element), layers)
            end
                index += Int32(1)
            end
        end
        nothing
end

