-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDInstructionVariables = {}
package.loaded["org.allbinary.game.canvas.GDInstructionVariables"] = GDInstructionVariables

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

local Array = java_lazy("java.lang.reflect.Array")
-- local Field = require("java.lang.reflect.Field")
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

local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_fmax(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / a < 0 then return b end return a end
    if a >= b then return a end
    return b
end

local function java_fmin(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / b < 0 then return b end return a end
    if a <= b then return a end
    return b
end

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
        local type = require("allbinary_java").get_class(owner)
        if not (self.fields_pGDInstructionVariables:containsKey(type)) then
            local names = HashMap.new()
            for java_i_N66252, field in require("allbinary_java").each(type:getFields()) do
                if not (Modifier.isStatic(field:getModifiers())) then
                    local previous = names:get(field:getName())
                    if rawequal(previous, nil) or previous:getDeclaringClass():isAssignableFrom(field:getDeclaringClass()) then
                        names:put(field:getName(), field)
                    end
                end
            end
            self.fields_pGDInstructionVariables:put(type, names)
        end
        if not ((#key == 0)) and (string.match(string.sub(key, (0) + 1, (0) + 1), "^%d$") ~= nil) then
            return self.fields_pGDInstructionVariables:get(type):get("_" .. require("allbinary_java").to_string(key))
        end
        return self.fields_pGDInstructionVariables:get(type):get(key)
end


-- throws Exception
function GDInstructionVariables:get(owner, path)
        if rawequal(owner, nil) or rawequal(owner, self.removed_pGDInstructionVariables) then
            return self.removed_pGDInstructionVariables
        end
        local dot = ((string.find(path, ".", 1, true) or 0) - 1)
        if dot > 0 then
            return self:get(self:get(owner, string.sub(path, (0) + 1, dot)), string.sub(path, ((((dot + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
        end
        if require("allbinary_java").get_class(owner):isArray() and not ((#path == 0)) and (string.match(string.sub(path, (0) + 1, (0) + 1), "^%d$") ~= nil) then
            local index = require("java.lang.Integer").parseInt(path)
            if index >= 0 and index < Array.getLength(owner) then
                return Array.get(owner, index)
            end
        end
        if (java_instanceof(owner, ArrayList) or java_instanceof(owner, BasicArrayList)) and not ((#path == 0)) and (string.match(string.sub(path, (0) + 1, (0) + 1), "^%d$") ~= nil) then
            local index = require("java.lang.Integer").parseInt(path)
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
        if rawequal(field, nil) then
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
            return self:has(owner, string.sub(path, (0) + 1, dot)) and self:has(self:get(owner, string.sub(path, (0) + 1, dot)), string.sub(path, ((((dot + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
        end
        local value = self:get(owner, path)
        return not rawequal(value, self.removed_pGDInstructionVariables) and not rawequal(value, nil)
end


function GDInstructionVariables.convert(type, value)
        if rawequal(type, require("java.lang.String")) then
            return require("allbinary_java").to_string(value)
        end
        if (type(value) == "number") then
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
            self:set(self:get(owner, name), string.sub(path, ((((dot + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), value)
            return
        end
        if require("allbinary_java").get_class(owner):isArray() and (string.match(string.sub(path, (0) + 1, (0) + 1), "^%d$") ~= nil) and not rawequal(value, self.removed_pGDInstructionVariables) then
            local index = require("java.lang.Integer").parseInt(path)
            if index >= 0 and index < Array.getLength(owner) then
                Array.set(owner, index, GDInstructionVariables.convert(require("allbinary_java").get_class(owner):getComponentType(), value))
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
        if rawequal(field, nil) and not rawequal(value, self.removed_pGDInstructionVariables) and java_instanceof(owner, GDVariableNames) and (owner):setVariableByName(path, value) then
            return
        end
        if not rawequal(field, nil) and not rawequal(value, self.removed_pGDInstructionVariables) and not (Modifier.isFinal(field:getModifiers())) and (not (field:getType():isPrimitive()) or not ((type(value) == "string"))) and (not (require("allbinary_java").get_class(value):isArray()) or field:getType():isAssignableFrom(require("allbinary_java").get_class(value))) then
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
            local joined = java_new_array(nil, ((((previous.n or #previous) + (rows.n or #rows)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            table.move(previous, (0) + 1, (0) + ((previous.n or #previous)), (0) + 1, joined)
            for index = 0, (rows.n or #rows) - 1 do
                joined[(previous.n or #previous) + index + 1] = Arrays.copyOf(rows[index + 1], (rows[index + 1].n or #rows[index + 1]))
            end
            self:set(owner, name, joined)
            return
        end
        local start = Array.getLength(target)
        local size = Array.getLength(array)
        local result = Array.newInstance(require("allbinary_java").get_class(target):getComponentType(), (((start + size) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        table.move(target, (0) + 1, (0) + (start), (0) + 1, result)
        for i = 0, size - 1 do
            local value = Array.get(array, i)
            if java_instanceof(value, table) then
                Array.set(result, (((start + i) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), Arrays.copyOf(value, ((value).n or #(value))))
            else
                Array.set(result, (((start + i) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), value)
            end
        end
        self:set(owner, name, result)
end


-- throws Exception
function GDInstructionVariables:reorder(owner, name, shuffle)
        local array = self:get(owner, name)
        for i = (((Array.getLength(array) - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0 + 1, -1 do
            if shuffle then
                local pick = java_int((math.random() * (((((i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0)))
                local value = Array.get(array, i)
                Array.set(array, i, Array.get(array, pick))
                Array.set(array, pick, value)
            else
                local minimum = i
                for j = 0, i - 1 do
                    if require("java.lang.Double").parseDouble(require("allbinary_java").to_string(Array.get(array, j))) < require("java.lang.Double").parseDouble(require("allbinary_java").to_string(Array.get(array, minimum))) then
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
        local size = (function() if not rawequal(current, nil) and require("allbinary_java").get_class(current):isArray() then return Array.getLength(current) else return 0 end end)()
        local result = java_new_array(nil, (((size + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        for index = 0, size - 1 do
            result[index + 1] = require("allbinary_java").to_string(Array.get(current, index))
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
            for java_i_N75153, key in require("allbinary_java").each((value):keySet()) do
                names:add(require("allbinary_java").to_string(key))
            end
            return names:toArray(java_new_array(nil, 0))
        end
        if require("allbinary_java").get_class(value):isArray() or java_instanceof(value, ArrayList) or java_instanceof(value, BasicArrayList) then
            local indices = java_new_array(nil, self:count(owner, path))
            for index = 0, (indices.n or #indices) - 1 do
                indices[index + 1] = require("java.lang.Integer").toString(index)
            end
            return indices
        end
        if (type(value) == "string") or (type(value) == "boolean") or (type(value) == "number") then
            return java_new_array(nil, 0)
        end
        local names = ArrayList.new()
        for java_i_N75824, field in require("allbinary_java").each(require("allbinary_java").get_class(value):getFields()) do
            if not (Modifier.isStatic(field:getModifiers())) then
                names:add(field:getName())
            end
        end
        return self:structureKeys(value, names:toArray(java_new_array(nil, 0)))
end


-- throws Exception
function GDInstructionVariables:structureKeys(structure, declared)
        local names = ArrayList.new()
        for java_i_N76196, name in require("allbinary_java").each(declared) do
            if self:has(structure, name) then
                names:add(name)
            end
        end
        if self.dynamic_pGDInstructionVariables:containsKey(structure) then
            for java_i_N76355, name in require("allbinary_java").each(self.dynamic_pGDInstructionVariables:get(structure):keySet()) do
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
        if require("allbinary_java").get_class(value):isArray() then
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
        if (type(value) == "number") or (type(value) == "string") or (type(value) == "boolean") then
            return 0
        end
        local count = 0
        for java_i_N77203, field in require("allbinary_java").each(require("allbinary_java").get_class(value):getDeclaredFields()) do
            if Modifier.isPublic(field:getModifiers()) and not (Modifier.isStatic(field:getModifiers())) and self:has(value, field:getName()) then
                count = (((count + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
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
        if not (require("allbinary_java").get_class(current):isArray()) and not (java_instanceof(current, BasicArrayList)) and not (java_instanceof(current, ArrayList)) then
            return
        end
        local size = self:count(owner, path)
        local position = (function() if index < 0 then return math.max(0, (((size + index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) else return index end end)()
        if position >= size then
            return
        end
        if java_instanceof(current, ArrayList) then
            ;(current):remove(position)
            return
        end
        self:resize(owner, path, position, 0, false)
end


-- throws Exception
function GDInstructionVariables:resize(owner, name, index, number, push)
        number = number + 0.0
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
                list:add(require("java.lang.Double").valueOf(number))
            else
                list:remove(index)
            end
            return
        end
        local type = require("allbinary_java").get_class(array):getComponentType()
        if rawequal(type, nil) then
            error(require("java.lang.IllegalArgumentException").new("Expected array " .. require("allbinary_java").to_string(name)), 0)
        end
        local result = Array.newInstance(type, (function() if push then return (((size + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return (((size - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)())
        if push then
            table.move(array, (0) + 1, (0) + (size), (0) + 1, result)
            Array.set(result, size, GDInstructionVariables.convert(type, number))
        else
            table.move(array, (0) + 1, (0) + (index), (0) + 1, result)
            table.move(array, ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + ((((size - index - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), (index) + 1, result)
        end
        self:set(owner, name, result)
end


-- throws Exception
function GDInstructionVariables:collect(owner, anyType, layers)
        local list = require("allbinary_java").to_string(anyType) .. "GDGameLayerList"
        if self:has(owner, list) then
            self:collectList(self:get(owner, list), layers)
        elseif self:has(owner, require("allbinary_java").to_string(list) .. "OfList") then
            self:collectList(self:get(owner, require("allbinary_java").to_string(list) .. "OfList"), layers)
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
            index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
end

return GDInstructionVariables

