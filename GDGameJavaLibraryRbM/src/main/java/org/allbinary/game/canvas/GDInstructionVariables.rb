# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
# require "java/lang/reflect/Array"
# require "java/lang/reflect/Field"
# require "java/lang/reflect/Modifier"
# require "java/util/Arrays"
# require "java/util/Map"

module ::Org; module Allbinary; module Game; module Canvas

class GDInstructionVariables
    attr_accessor :dynamic, :fields, :removed

    def jfields_org_allbinary_game_canvas_GDInstructionVariables
        @dynamic = ::Java::Util::WeakHashMap.new()
        @fields = ::Java::Util::HashMap.new()
        @removed = Object.new
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDInstructionVariables
    end
    

    def reset()
        @dynamic.clear()
    end
    

    def field(owner, key)
        type = owner.class
        if !(@fields.containsKey(type))
            names = ::Java::Util::HashMap.new()
            (type.getFields()).java_for_each do |field|
                if !(Modifier.isStatic(field.getModifiers()))
                    previous = names.get(field.getName())
                    if previous == nil || previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass())
                        names.put(field.getName(), field)
                    end
                end
            end
            @fields.put(type, names)
        end
        if !(key.empty?) && (key[0]).match?(/\d/)
            return @fields.get(type).get("_" + (key).java_text)
        end
        return @fields.get(type).get(key)
    end
    

    # throws Exception
    def get(owner, path)
        if owner == nil || owner == @removed
            return @removed
        end
        dot = path.indexOf(".")
        if dot > 0
            return self.get(self.get(owner, path[0...dot]), path[((((dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
        end
        if owner.class.isArray() && !(path.empty?) && (path[0]).match?(/\d/)
            index = JavaSemanticsText.parse_int(path, 10, 32)
            if index >= 0 && index < Array.getLength(owner)
                return Array.get(owner, index)
            end
        end
        if (owner.is_a?(::Java::Util::ArrayList) || owner.is_a?(::Org::Allbinary::Util::BasicArrayList)) && !(path.empty?) && (path[0]).match?(/\d/)
            index = JavaSemanticsText.parse_int(path, 10, 32)
            if owner.is_a?(::Java::Util::ArrayList)
                list = owner
                return (index < list.size() ? list.get(index) : @removed)
            end
            list = owner
            return (index < list.size() ? list.get(index) : @removed)
        end
        if owner.is_a?(Map)
            return (owner).get(path)
        end
        if @dynamic.containsKey(owner) && @dynamic.get(owner).containsKey(path)
            return @dynamic.get(owner).get(path)
        end
        field = self.field(owner, path)
        if field == nil
            if owner.is_a?(GDVariableNames)
                value = (owner).getVariableByName(path)
                if value != GDVariableNameUtil.getInstance().NOT_FOUND
                    return value
                end
            end
            return @removed
        end
        return field.get(owner)
    end
    

    # throws Exception
    def has(owner, path)
        if path.indexOf(".") > 0
            dot = path.indexOf(".")
            return self.has(owner, path[0...dot]) && self.has(self.get(owner, path[0...dot]), path[((((dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
        end
        value = self.get(owner, path)
        return value != @removed && value != nil
    end
    

    def self.convert(type, value)
        if type == String
            return value.to_s
        end
        if value.is_a?(Number)
            number = value
            if type == Integer::TYPE
                return number.to_i
            end
            if type == Long::TYPE
                return number.to_i
            end
            if type == Float::TYPE
                return number.to_f
            end
            if type == Double::TYPE
                return number.to_f
            end
            if type == Short::TYPE
                return number.to_i
            end
        end
        return value
    end
    

    # throws Exception
    def set(owner, path, value)
        if path.empty?
            return
        end
        dot = path.indexOf(".")
        if dot > 0
            name = path[0...dot]
            if !(self.has(owner, name))
                self.set(owner, name, ::Java::Util::HashMap.new())
            end
            self.set(self.get(owner, name), path[((((dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..], value)
            return
        end
        if owner.class.isArray() && (path[0]).match?(/\d/) && value != @removed
            index = JavaSemanticsText.parse_int(path, 10, 32)
            if index >= 0 && index < Array.getLength(owner)
                Array.set(owner, index, GDInstructionVariables.convert(owner.class.getComponentType(), value))
                return
            end
        end
        if owner.is_a?(Map)
            values = owner
            if value == @removed
                values.remove(path)
            else
                values.put(path, value)
            end
            return
        end
        field = self.field(owner, path)
        if field == nil && value != @removed && owner.is_a?(GDVariableNames) && (owner).setVariableByName(path, value)
            return
        end
        if field != nil && value != @removed && !(Modifier.isFinal(field.getModifiers())) && (!(field.getType().isPrimitive()) || !(value.is_a?(String))) && (!(value.class.isArray()) || field.getType().isAssignableFrom(value.class))
            field.set(owner, GDInstructionVariables.convert(field.getType(), value))
            if @dynamic.containsKey(owner)
                @dynamic.get(owner).remove(path)
            end
        else
            self.putDynamic(owner, path, value)
        end
    end
    

    def putDynamic(owner, path, value)
        if !(@dynamic.containsKey(owner))
            @dynamic.put(owner, ::Java::Util::HashMap.new())
        end
        @dynamic.get(owner).put(path, value)
    end
    

    # throws Exception
    def appendAll(owner, source, name)
        array = self.get(owner, source)
        target = self.get(owner, name)
        if array.is_a?(Array) && target.is_a?(Array)
            rows = array
            previous = target
            joined = Array.new(((((previous.length + rows.length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
            ::Java::Lang::System.arraycopy(previous, 0, joined, 0, previous.length)
            index = 0
            while index < rows.length
                joined[previous.length + index] = Arrays.copyOf(rows[index], rows[index].length)
                index += 1
            end
            self.set(owner, name, joined)
            return
        end
        start = Array.getLength(target)
        size = Array.getLength(array)
        result = Array.newInstance(target.class.getComponentType(), ((((start + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        ::Java::Lang::System.arraycopy(target, 0, result, 0, start)
        i = 0
        while i < size
            value = Array.get(array, i)
            if value.is_a?(Array)
                Array.set(result, ((((start + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), Arrays.copyOf(value, (value).length))
            else
                Array.set(result, ((((start + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), value)
            end
            i += 1
        end
        self.set(owner, name, result)
    end
    

    # throws Exception
    def reorder(owner, name, shuffle)
        array = self.get(owner, name)
        i = Array.getLength(array) - 1
        while i > 0
            if shuffle
                pick = ((rand * ((((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f)).java_d2i
                value = Array.get(array, i)
                Array.set(array, i, Array.get(array, pick))
                Array.set(array, pick, value)
            else
                minimum = i
                j = 0
                while j < i
                    if JavaSemanticsText.parse_float(Array.get(array, j).to_s) < JavaSemanticsText.parse_float(Array.get(array, minimum).to_s)
                        minimum = j
                    end
                    j += 1
                end
                value = Array.get(array, i)
                Array.set(array, i, Array.get(array, minimum))
                Array.set(array, minimum, value)
            end
            i -= 1
        end
    end
    

    # throws Exception
    def pushString(owner, path, value)
        current = self.get(owner, path)
        size = (current != nil && current.class.isArray() ? Array.getLength(current) : 0)
        result = Array.new(((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
        index = 0
        while index < size
            result[index] = (Array.get(current, index)).java_text
            index += 1
        end
        result[size] = value
        self.set(owner, path, result)
    end
    

    # throws Exception
    def removeChild(owner, path, child)
        if self.has(owner, path)
            self.set(self.get(owner, path), child, @removed)
        end
    end
    

    # throws Exception
    def childKeys(owner, path)
        if !(self.has(owner, path))
            return Array.new(0, nil)
        end
        value = self.get(owner, path)
        if value.is_a?(Map)
            names = ::Java::Util::ArrayList.new()
            ((value).keySet()).java_for_each do |key|
                names.add((key).java_text)
            end
            return names.toArray(Array.new(0, nil))
        end
        if value.class.isArray() || value.is_a?(::Java::Util::ArrayList) || value.is_a?(::Org::Allbinary::Util::BasicArrayList)
            indices = Array.new(self.count(owner, path), nil)
            index = 0
            while index < indices.length
                indices[index] = (index).to_s
                index += 1
            end
            return indices
        end
        if value.is_a?(String) || value.is_a?(Object) || value.is_a?(Number)
            return Array.new(0, nil)
        end
        names = ::Java::Util::ArrayList.new()
        (value.class.getFields()).java_for_each do |field|
            if !(Modifier.isStatic(field.getModifiers()))
                names.add(field.getName())
            end
        end
        return self.structureKeys(value, names.toArray(Array.new(0, nil)))
    end
    

    # throws Exception
    def structureKeys(structure, declared)
        names = ::Java::Util::ArrayList.new()
        jfaN76196 = declared
        jfiN76196 = 0
        while jfiN76196 < jfaN76196.length
            name = jfaN76196[jfiN76196]
            jfiN76196 += 1
            if self.has(structure, name)
                names.add(name)
            end
        end
        if @dynamic.containsKey(structure)
            (@dynamic.get(structure).keySet()).java_for_each do |name|
                if !(names.contains(name)) && self.has(structure, name)
                    names.add(name)
                end
            end
        end
        return names.toArray(Array.new(0, nil))
    end
    

    # throws Exception
    def count(owner, name)
        if !(self.has(owner, name))
            return 0
        end
        value = self.get(owner, name)
        if value.class.isArray()
            return Array.getLength(value)
        end
        if value.is_a?(Map)
            return (value).size()
        end
        if value.is_a?(::Java::Util::ArrayList)
            return (value).size()
        end
        if value.is_a?(::Org::Allbinary::Util::BasicArrayList)
            return (value).size()
        end
        if value.is_a?(Number) || value.is_a?(String) || value.is_a?(Object)
            return 0
        end
        count = 0
        (value.class.getDeclaredFields()).java_for_each do |field|
            if Modifier.isPublic(field.getModifiers()) && !(Modifier.isStatic(field.getModifiers())) && self.has(value, field.getName())
                count = ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return count
    end
    

    # throws Exception
    def removeAt(owner, path, index)
        if !(self.has(owner, path))
            return
        end
        current = self.get(owner, path)
        if !(current.class.isArray()) && !(current.is_a?(::Org::Allbinary::Util::BasicArrayList)) && !(current.is_a?(::Java::Util::ArrayList))
            return
        end
        size = self.count(owner, path)
        position = (index < 0 ? [0, ((((size + index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max : index)
        if position >= size
            return
        end
        if current.is_a?(::Java::Util::ArrayList)
            (current).remove(position)
            return
        end
        self.resize(owner, path, position, 0, false)
    end
    

    # throws Exception
    def resize(owner, name, index, number, push)
        number = number.to_f
        if !(self.has(owner, name))
            if push
                self.set(owner, name, [number])
            end
            return
        end
        array = self.get(owner, name)
        size = self.count(owner, name)
        if !(push) && (index < 0 || index >= size)
            return
        end
        if array.is_a?(::Org::Allbinary::Util::BasicArrayList)
            list = array
            if push
                list.add((number).java_text)
            else
                list.remove(index)
            end
            return
        end
        type = array.class.getComponentType()
        if type == nil
            raise ::Java::Lang::IllegalArgumentException.new("Expected array " + (name).java_text)
        end
        result = Array.newInstance(type, (push ? ((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : ((((size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if push
            ::Java::Lang::System.arraycopy(array, 0, result, 0, size)
            Array.set(result, size, GDInstructionVariables.convert(type, number))
        else
            ::Java::Lang::System.arraycopy(array, 0, result, 0, index)
            ::Java::Lang::System.arraycopy(array, ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), result, index, ((((size - index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
        self.set(owner, name, result)
    end
    

    # throws Exception
    def collect(owner, anyType, layers)
        list = (anyType).java_text + "GDGameLayerList"
        if self.has(owner, list)
            self.collectList(self.get(owner, list), layers)
        elsif self.has(owner, (list).java_text + "OfList")
            self.collectList(self.get(owner, (list).java_text + "OfList"), layers)
        elsif owner.is_a?(GDSceneGlobals)
            state = (owner).instructions
            if state.layerListMap.containsKey(anyType)
                self.collectList(state.layerListMap.get(anyType), layers)
            end
        end
    end
    

    def collectList(list, layers)
        index = 0
        while index < list.size()
            element = list.get(index)
            if element.is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
                layers.add(element)
            elsif element.is_a?(::Org::Allbinary::Util::BasicArrayList)
                self.collectList(element, layers)
            end
            index += 1
        end
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)
autoload :GDVariableNameUtil, "org/allbinary/game/canvas/GDVariableNameUtil" unless const_defined?(:GDVariableNameUtil, false)
autoload :GDVariableNames, "org/allbinary/game/canvas/GDVariableNames" unless const_defined?(:GDVariableNames, false)
require "java/lang/System"

end; end; end; end

