-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDVariableNameUtil = {}
package.loaded["org.allbinary.game.canvas.GDVariableNameUtil"] = GDVariableNameUtil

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

local NullUtil = java_lazy("org.allbinary.logic.NullUtil")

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

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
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

-- class table GDVariableNameUtil is declared before the requires
GDVariableNameUtil.__index = GDVariableNameUtil
GDVariableNameUtil.className = "GDVariableNameUtil"
GDVariableNameUtil.javaClassName = "org.allbinary.game.canvas.GDVariableNameUtil"

function GDVariableNameUtil:_init_fields()
    self.NOT_FOUND = NullUtil.getInstance().NULL_OBJECT
end


function GDVariableNameUtil.getInstance()
        return GDVariableNameUtil.instance_f
end


function GDVariableNameUtil._jinit(self)
    GDVariableNameUtil._init_fields(self)
    return self
end

function GDVariableNameUtil.new(...)
    local self = setmetatable({}, GDVariableNameUtil)
    GDVariableNameUtil._jinit(self, ...)
    return self
end


function GDVariableNameUtil:convert_j2_1(old, value)
        return (function() if (type(value) == "number") then return require("allbinary_java").number_value((value), "intValue") else return old end end)()
end


function GDVariableNameUtil:convert_j2_2(old, value)
        return (function() if (type(value) == "number") then return require("allbinary_java").number_value((value), "longValue") else return old end end)()
end


function GDVariableNameUtil:convert_j2_3(old, value)
        old = old + 0.0
        return (function() if (type(value) == "number") then return ((value) + 0.0) else return old end end)()
end


function GDVariableNameUtil:convert_j2_4(old, value)
        old = old + 0.0
        return (function() if (type(value) == "number") then return ((value) + 0.0) else return old end end)()
end


function GDVariableNameUtil:convert_j2_5(old, value)
        return (function() if (type(value) == "boolean") then return (value) else return old end end)()
end


function GDVariableNameUtil:arrayValue(current, value)
        if not rawequal(value, nil) and rawequal(require("allbinary_java").get_class(current), require("allbinary_java").get_class(value)) then
            return value
        end
        return current
end


function GDVariableNameUtil:convert_j2_6(old, value)
        return require("allbinary_java").to_string(value)
end
function GDVariableNameUtil:convert(...)
    local count = select("#", ...)
    if count == 2 then return self:convert_j2(...) end
    error("No method convert takes " .. count .. " arguments")
end
GDVariableNameUtil.convert__jdispatcher = GDVariableNameUtil.convert
function GDVariableNameUtil:convert_j2(...)
    local java_a1, java_a2 = ...
    if true and math.type(java_a1) == "integer" then return GDVariableNameUtil.convert_j2_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDVariableNameUtil.convert_j2_2(self, ...) end
    if true and type(java_a1) == "number" then return GDVariableNameUtil.convert_j2_3(self, ...) end
    if true and type(java_a1) == "number" then return GDVariableNameUtil.convert_j2_4(self, ...) end
    if true and type(java_a1) == "boolean" then return GDVariableNameUtil.convert_j2_5(self, ...) end
    return GDVariableNameUtil.convert_j2_6(self, ...)
end

GDVariableNameUtil.instance_f = GDVariableNameUtil.new()

return GDVariableNameUtil

