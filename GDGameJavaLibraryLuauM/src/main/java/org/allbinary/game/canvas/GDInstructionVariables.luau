--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDInstructionVariables = {}
JR.loaded["org.allbinary.game.canvas.GDInstructionVariables"] = GDInstructionVariables

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Number = JR.java_lazy("java.lang.Number")
local Class = JR.java_lazy("java.lang.Class")
local Integer = JR.java_lazy("java.lang.Integer")
local Long = JR.java_lazy("java.lang.Long")
local Short = JR.java_lazy("java.lang.Short")
local Float = JR.java_lazy("java.lang.Float")
local Double = JR.java_lazy("java.lang.Double")
local Boolean = JR.java_lazy("java.lang.Boolean")
local Character = JR.java_lazy("java.lang.Character")
local Math = JR.java_lazy("java.lang.Math")
local System = JR.java_lazy("java.lang.System")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
local Array = java_lazy("java.lang.reflect.Array")
local Field = java_lazy("java.lang.reflect.Field")
local Modifier = java_lazy("java.lang.reflect.Modifier")
local ArrayList = java_lazy("java.util.ArrayList")
local Arrays = java_lazy("java.util.Arrays")
local HashMap = java_lazy("java.util.HashMap")
local Map = java_lazy("java.util.Map")
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local GDVariableNameUtil = java_lazy("org.allbinary.game.canvas.GDVariableNameUtil")
local GDVariableNames = java_lazy("org.allbinary.game.canvas.GDVariableNames")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

local function java_instanceof_interface(interface, wanted, depth)
    interface = java_real(interface)
    if interface == wanted then return true end
    if type(interface) ~= "table" or depth > 32 then return false end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_instanceof_interface(each, wanted, depth + 1) then return true end end
    end
    return false
end

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local interfaces = rawget(metatable, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_instanceof_interface(each, class, 0) then return true end end
        end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
end

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

-- class table GDInstructionVariables is declared before the requires
GDInstructionVariables.__index = GDInstructionVariables
GDInstructionVariables.className = "GDInstructionVariables"
GDInstructionVariables.javaClassName = "org.allbinary.game.canvas.GDInstructionVariables"

function GDInstructionVariables:_init_fields()
    self.dynamic_pGDInstructionVariables = WeakHashMap.new()
    self.fields_pGDInstructionVariables = HashMap.new()
    self.removed_pGDInstructionVariables = {}
end

function GDInstructionVariables._jinit(self)
    GDInstructionVariables._init_fields(self)
    return self
end

function GDInstructionVariables.new()
    return GDInstructionVariables._jinit(setmetatable({}, GDInstructionVariables))
end


function GDInstructionVariables:reset()
        self.dynamic_pGDInstructionVariables:clear()
end


function GDInstructionVariables:field(owner, key)
        local type = getmetatable(owner)
        if not (self.fields_pGDInstructionVariables:containsKey(type)) then
            local names = HashMap.new()
            for java_i_N66252, field in JR.each(type:getFields()) do
                if not (Modifier.isStatic(field:getModifiers())) then
                    local previous = names:get(field:getName())
                    if previous == nil or previous:getDeclaringClass():isAssignableFrom(field:getDeclaringClass()) then
                        names:put(field:getName(), field)
                    end
                end
            end
            self.fields_pGDInstructionVariables:put(type, names)
        end
        if not ((#key == 0)) and (string.match(string.sub(key, (0) + 1, (0) + 1), "^%d$") ~= nil) then
            return self.fields_pGDInstructionVariables:get(type):get("_" .. JR.to_string(key))
        end
        return self.fields_pGDInstructionVariables:get(type):get(key)
end


-- throws Exception
function GDInstructionVariables:get(owner, path)
        if owner == nil or rawequal(owner, self.removed_pGDInstructionVariables) then
            return self.removed_pGDInstructionVariables
        end
        local dot = ((string.find(path, ".", 1, true) or 0) - 1)
        if dot > 0 then
            return self:get(self:get(owner, string.sub(path, (0) + 1, dot)), string.sub(path, ((((dot + 1) + 2147483648) % 4294967296 - 2147483648)) + 1))
        end
        if getmetatable(owner):isArray() and not ((#path == 0)) and (string.match(string.sub(path, (0) + 1, (0) + 1), "^%d$") ~= nil) then
            local index = JR.parse_int(JR.parse_args(path))
            if index >= 0 and index < Array.getLength(owner) then
                return Array.get(owner, index)
            end
        end
        if (java_instanceof(owner, ArrayList) or java_instanceof(owner, BasicArrayList)) and not ((#path == 0)) and (string.match(string.sub(path, (0) + 1, (0) + 1), "^%d$") ~= nil) then
            local index = JR.parse_int(JR.parse_args(path))
            if java_instanceof(owner, ArrayList) then
                local list = owner
                return (function() if index < list:size() then return list:get(index) else return self.removed_pGDInstructionVariables end end)()
            end
            local list = owner
            return (function() if index < list:size() then return list:get(index) else return self.removed_pGDInstructionVariables end end)()
        end
        if java_instanceof(owner, Map) then
            return (owner):get(path)
        end
        if self.dynamic_pGDInstructionVariables:containsKey(owner) and self.dynamic_pGDInstructionVariables:get(owner):containsKey(path) then
            return self.dynamic_pGDInstructionVariables:get(owner):get(path)
        end
        local field = self:field(owner, path)
        if field == nil then
            if java_instanceof(owner, GDVariableNames) then
                local value = (owner):getVariableByName(path)
                if not rawequal(value, GDVariableNameUtil.getInstance().NOT_FOUND) then
                    return value
                end
            end
            return self.removed_pGDInstructionVariables
        end
        return field:get(owner)
end


-- throws Exception
function GDInstructionVariables:has(owner, path)
        if ((string.find(path, ".", 1, true) or 0) - 1) > 0 then
            local dot = ((string.find(path, ".", 1, true) or 0) - 1)
            return self:has(owner, string.sub(path, (0) + 1, dot)) and self:has(self:get(owner, string.sub(path, (0) + 1, dot)), string.sub(path, ((((dot + 1) + 2147483648) % 4294967296 - 2147483648)) + 1))
        end
        local value = self:get(owner, path)
        return not rawequal(value, self.removed_pGDInstructionVariables) and value ~= nil
end


function GDInstructionVariables.convert(type, value)
        if rawequal(type, String) then
            return tostring(value)
        end
        if JR.instanceof_lang(value, "Number") then
            local number = value
            if rawequal(type, require("java.lang.Integer").TYPE) then
                return require("allbinary_java").number_value(number, "intValue")
            end
            if rawequal(type, require("java.lang.Long").TYPE) then
                return require("allbinary_java").number_value(number, "longValue")
            end
            if rawequal(type, require("java.lang.Float").TYPE) then
                return (number + 0.0)
            end
            if rawequal(type, require("java.lang.Double").TYPE) then
                return (number + 0.0)
            end
            if rawequal(type, require("java.lang.Short").TYPE) then
                return require("allbinary_java").number_value(number, "shortValue")
            end
        end
        return value
end


-- throws Exception
function GDInstructionVariables:set(owner, path, value)
        if (#path == 0) then
            return
        end
        local dot = ((string.find(path, ".", 1, true) or 0) - 1)
        if dot > 0 then
            local name = string.sub(path, (0) + 1, dot)
            if not (self:has(owner, name)) then
                self:set(owner, name, HashMap.new())
            end
            self:set(self:get(owner, name), string.sub(path, ((((dot + 1) + 2147483648) % 4294967296 - 2147483648)) + 1), value)
            return
        end
        if getmetatable(owner):isArray() and (string.match(string.sub(path, (0) + 1, (0) + 1), "^%d$") ~= nil) and not rawequal(value, self.removed_pGDInstructionVariables) then
            local index = JR.parse_int(JR.parse_args(path))
            if index >= 0 and index < Array.getLength(owner) then
                Array.set(owner, index, GDInstructionVariables.convert(getmetatable(owner):getComponentType(), value))
                return
            end
        end
        if java_instanceof(owner, Map) then
            local values = owner
            if rawequal(value, self.removed_pGDInstructionVariables) then
                values:remove(path)
            else
                values:put(path, value)
            end
            return
        end
        local field = self:field(owner, path)
        if field == nil and not rawequal(value, self.removed_pGDInstructionVariables) and java_instanceof(owner, GDVariableNames) and (owner):setVariableByName(path, value) then
            return
        end
        if field ~= nil and not rawequal(value, self.removed_pGDInstructionVariables) and not (Modifier.isFinal(field:getModifiers())) and (not (field:getType():isPrimitive()) or not (JR.instanceof_lang(value, "String"))) and (not (getmetatable(value):isArray()) or field:getType():isAssignableFrom(getmetatable(value))) then
            field:set(owner, GDInstructionVariables.convert(field:getType(), value))
            if self.dynamic_pGDInstructionVariables:containsKey(owner) then
                self.dynamic_pGDInstructionVariables:get(owner):remove(path)
            end
        else
            self:putDynamic(owner, path, value)
        end
end


function GDInstructionVariables:putDynamic(owner, path, value)
        if not (self.dynamic_pGDInstructionVariables:containsKey(owner)) then
            self.dynamic_pGDInstructionVariables:put(owner, HashMap.new())
        end
        self.dynamic_pGDInstructionVariables:get(owner):put(path, value)
end


-- throws Exception
function GDInstructionVariables:appendAll(owner, source, name)
        local array = self:get(owner, source)
        local target = self:get(owner, name)
        if java_instanceof(array, table) and java_instanceof(target, table) then
            local rows = array
            local previous = target
            local joined = java_new_array(nil, ((((previous.n or #previous) + (rows.n or #rows)) + 2147483648) % 4294967296 - 2147483648))
            table.move(previous, (0) + 1, (0) + ((previous.n or #previous)), (0) + 1, joined)
            do
                local index = 0
                while index < (rows.n or #rows) do
                joined[(previous.n or #previous) + index + 1] = Arrays.copyOf(rows[index + 1], (rows[index + 1].n or #rows[index + 1]))
                index = index + (1)
                end
            end
            self:set(owner, name, joined)
            return
        end
        local start = Array.getLength(target)
        local size = Array.getLength(array)
        local result = Array.newInstance(getmetatable(target):getComponentType(), (((start + size) + 2147483648) % 4294967296 - 2147483648))
        table.move(target, (0) + 1, (0) + (start), (0) + 1, result)
        for i = 0, size - 1 do
            local value = Array.get(array, i)
            if java_instanceof(value, table) then
                Array.set(result, (((start + i) + 2147483648) % 4294967296 - 2147483648), Arrays.copyOf(value, ((value).n or #(value))))
            else
                Array.set(result, (((start + i) + 2147483648) % 4294967296 - 2147483648), value)
            end
        end
        self:set(owner, name, result)
end


-- throws Exception
function GDInstructionVariables:reorder(owner, name, shuffle)
        local array = self:get(owner, name)
        for i = (((Array.getLength(array) - 1) + 2147483648) % 4294967296 - 2147483648), 0 + 1, -1 do
            if shuffle then
                local pick = JR.d2i((math.random() * (((((i + 1) + 2147483648) % 4294967296 - 2147483648)) + 0.0)))
                local value = Array.get(array, i)
                Array.set(array, i, Array.get(array, pick))
                Array.set(array, pick, value)
            else
                local minimum = i
                for j = 0, i - 1 do
                    if tonumber(tostring(Array.get(array, j))) < tonumber(tostring(Array.get(array, minimum))) then
                        minimum = j
                    end
                end
                local value = Array.get(array, i)
                Array.set(array, i, Array.get(array, minimum))
                Array.set(array, minimum, value)
            end
        end
end


-- throws Exception
function GDInstructionVariables:pushString(owner, path, value)
        local current = self:get(owner, path)
        local size = (function() if current ~= nil and getmetatable(current):isArray() then return Array.getLength(current) else return 0 end end)()
        local result = java_new_array(nil, (((size + 1) + 2147483648) % 4294967296 - 2147483648))
        for index = 0, size - 1 do
            result[index + 1] = tostring(Array.get(current, index))
        end
        result[size + 1] = value
        self:set(owner, path, result)
end


-- throws Exception
function GDInstructionVariables:removeChild(owner, path, child)
        if self:has(owner, path) then
            self:set(self:get(owner, path), child, self.removed_pGDInstructionVariables)
        end
end


-- throws Exception
function GDInstructionVariables:childKeys(owner, path)
        if not (self:has(owner, path)) then
            return java_new_array(nil, 0)
        end
        local value = self:get(owner, path)
        if java_instanceof(value, Map) then
            local names = ArrayList.new()
            for java_i_N75153, key in JR.each((value):keySet()) do
                names:add(tostring(key))
            end
            return names:toArray(java_new_array(nil, 0))
        end
        if getmetatable(value):isArray() or java_instanceof(value, ArrayList) or java_instanceof(value, BasicArrayList) then
            local indices = java_new_array(nil, self:count(owner, path))
            for index = 0, (indices.n or #indices) - 1 do
                indices[index + 1] = tostring(index)
            end
            return indices
        end
        if JR.instanceof_lang(value, "String") or JR.instanceof_lang(value, "Boolean") or JR.instanceof_lang(value, "Number") then
            return java_new_array(nil, 0)
        end
        local names = ArrayList.new()
        for java_i_N75824, field in JR.each(getmetatable(value):getFields()) do
            if not (Modifier.isStatic(field:getModifiers())) then
                names:add(field:getName())
            end
        end
        return self:structureKeys(value, names:toArray(java_new_array(nil, 0)))
end


-- throws Exception
function GDInstructionVariables:structureKeys(structure, declared)
        local names = ArrayList.new()
        for java_i_N76196, name in JR.each(declared) do
            if self:has(structure, name) then
                names:add(name)
            end
        end
        if self.dynamic_pGDInstructionVariables:containsKey(structure) then
            for java_i_N76355, name in JR.each(self.dynamic_pGDInstructionVariables:get(structure):keySet()) do
                if not (names:contains(name)) and self:has(structure, name) then
                    names:add(name)
                end
            end
        end
        return names:toArray(java_new_array(nil, 0))
end


-- throws Exception
function GDInstructionVariables:count(owner, name)
        if not (self:has(owner, name)) then
            return 0
        end
        local value = self:get(owner, name)
        if getmetatable(value):isArray() then
            return Array.getLength(value)
        end
        if java_instanceof(value, Map) then
            return (value):size()
        end
        if java_instanceof(value, ArrayList) then
            return (value):size()
        end
        if java_instanceof(value, BasicArrayList) then
            return (value):size()
        end
        if JR.instanceof_lang(value, "Number") or JR.instanceof_lang(value, "String") or JR.instanceof_lang(value, "Boolean") then
            return 0
        end
        local count = 0
        for java_i_N77203, field in JR.each(getmetatable(value):getDeclaredFields()) do
            if Modifier.isPublic(field:getModifiers()) and not (Modifier.isStatic(field:getModifiers())) and self:has(value, field:getName()) then
                count = (((count + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
        return count
end


-- throws Exception
function GDInstructionVariables:removeAt(owner, path, index)
        if not (self:has(owner, path)) then
            return
        end
        local current = self:get(owner, path)
        if not (getmetatable(current):isArray()) and not (java_instanceof(current, BasicArrayList)) and not (java_instanceof(current, ArrayList)) then
            return
        end
        local size = self:count(owner, path)
        local position = (function() if index < 0 then return math.max(0, (((size + index) + 2147483648) % 4294967296 - 2147483648)) else return index end end)()
        if position >= size then
            return
        end
        if java_instanceof(current, ArrayList) then
            local _ = (current):remove(position)
            return
        end
        self:resize(owner, path, position, 0, false)
end


-- throws Exception
function GDInstructionVariables:resize(owner, name, index, number, push)
        if not (self:has(owner, name)) then
            if push then
                self:set(owner, name, {jt = "D", number})
            end
            return
        end
        local array = self:get(owner, name)
        local size = self:count(owner, name)
        if not (push) and (index < 0 or index >= size) then
            return
        end
        if java_instanceof(array, BasicArrayList) then
            local list = array
            if push then
                list:add(tostring(number))
            else
                list:remove(index)
            end
            return
        end
        local type = getmetatable(array):getComponentType()
        if type == nil then
            error(require("java.lang.IllegalArgumentException").new("Expected array " .. JR.to_string(name)), 0)
        end
        local result = Array.newInstance(type, (function() if push then return (((size + 1) + 2147483648) % 4294967296 - 2147483648) else return (((size - 1) + 2147483648) % 4294967296 - 2147483648) end end)())
        if push then
            table.move(array, (0) + 1, (0) + (size), (0) + 1, result)
            Array.set(result, size, GDInstructionVariables.convert(type, number))
        else
            table.move(array, (0) + 1, (0) + (index), (0) + 1, result)
            table.move(array, ((((index + 1) + 2147483648) % 4294967296 - 2147483648)) + 1, ((((index + 1) + 2147483648) % 4294967296 - 2147483648)) + ((((size - index - 1) + 2147483648) % 4294967296 - 2147483648)), (index) + 1, result)
        end
        self:set(owner, name, result)
end


-- throws Exception
function GDInstructionVariables:collect(owner, anyType, layers)
        local list = JR.to_string(anyType) .. "GDGameLayerList"
        if self:has(owner, list) then
            self:collectList(self:get(owner, list), layers)
        elseif self:has(owner, JR.to_string(list) .. "OfList") then
            self:collectList(self:get(owner, JR.to_string(list) .. "OfList"), layers)
        elseif java_instanceof(owner, GDSceneGlobals) then
            local state = (owner).instructions
            if state.layerListMap:containsKey(anyType) then
                self:collectList(state.layerListMap:get(anyType), layers)
            end
        end
end


function GDInstructionVariables:collectList(list, layers)
        do
            local index = 0
            while index < list:size() do
            local element = list:get(index)
            if java_instanceof(element, GDGameLayer) then
                layers:add(element)
            elseif java_instanceof(element, BasicArrayList) then
                self:collectList(element, layers)
            end
            index = index + (1)
            end
        end
end

return GDInstructionVariables

