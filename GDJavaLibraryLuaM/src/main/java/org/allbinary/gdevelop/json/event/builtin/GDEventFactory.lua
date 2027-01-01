-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin

local GDEventFactory = {}
package.loaded["org.allbinary.gdevelop.json.event.builtin.GDEventFactory"] = GDEventFactory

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

local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local GDEvent = java_lazy("org.allbinary.gdevelop.json.event.GDEvent")
local JSONObject = java_lazy("org.json.JSONObject")
local GDCommentEvent = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDCommentEvent")
local GDEventTypeFactory = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory")
local GDForEachChildVariableEvent = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent")
local GDForEachEvent = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDForEachEvent")
local GDGroupEvent = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDGroupEvent")
local GDLinkEvent = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDLinkEvent")
local GDRepeatEvent = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent")
local GDStandardEvent = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDStandardEvent")
local GDWhileEvent = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDWhileEvent")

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

-- class table GDEventFactory is declared before the requires
GDEventFactory.__index = GDEventFactory
GDEventFactory.className = "GDEventFactory"
GDEventFactory.javaClassName = "org.allbinary.gdevelop.json.event.builtin.GDEventFactory"

function GDEventFactory._jinit(self)
    return self
end

function GDEventFactory.new()
    return GDEventFactory._jinit(setmetatable({}, GDEventFactory))
end


function GDEventFactory.getInstance()
        return GDEventFactory.instance_f
end


function GDEventFactory:create(jsonObject)
        local gdProjectStrings = GDProjectStrings.getInstance()
        local eventTypeFactory = GDEventTypeFactory.getInstance()
        local type = jsonObject:getString(gdProjectStrings.TYPE)
        if (("BuiltinCommonInstructions::JsCode") == type) then
            return GDEvent.new(type, jsonObject)
        end
        type = eventTypeFactory:get(type)
        if rawequal(type, eventTypeFactory.COMMENT) then
            return GDCommentEvent.new(type, jsonObject)
        elseif rawequal(type, eventTypeFactory.FOR_EACH) then
            return GDForEachEvent.new(type, jsonObject)
        elseif rawequal(type, eventTypeFactory.FOR_EACH_CHILD) then
            return GDForEachChildVariableEvent.new(type, jsonObject)
        elseif rawequal(type, eventTypeFactory.GROUP) then
            return GDGroupEvent.new(type, jsonObject)
        elseif rawequal(type, eventTypeFactory.LINK) then
            return GDLinkEvent.new(type, jsonObject)
        elseif rawequal(type, eventTypeFactory.REPEAT) then
            return GDRepeatEvent.new(type, jsonObject)
        elseif rawequal(type, eventTypeFactory.STANDARD) then
            return GDStandardEvent.new(type, jsonObject)
        elseif rawequal(type, eventTypeFactory.WHILE) then
            return GDWhileEvent.new(type, jsonObject)
        end
        return GDEvent.NULL_GDEVENT
end

GDEventFactory.instance_f = GDEventFactory.new()

return GDEventFactory

