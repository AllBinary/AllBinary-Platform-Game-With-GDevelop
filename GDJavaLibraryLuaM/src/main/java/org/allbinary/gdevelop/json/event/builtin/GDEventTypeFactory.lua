-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin

local GDEventTypeFactory = {}
package.loaded["org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory"] = GDEventTypeFactory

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

local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")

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

-- class table GDEventTypeFactory is declared before the requires
GDEventTypeFactory.__index = GDEventTypeFactory
GDEventTypeFactory.className = "GDEventTypeFactory"
GDEventTypeFactory.javaClassName = "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory"

function GDEventTypeFactory:_init_fields()
    self.COMMENT = "BuiltinCommonInstructions::Comment"
    self.FOR_EACH = "BuiltinCommonInstructions::ForEach"
    self.FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild"
    self.GROUP = "BuiltinCommonInstructions::Group"
    self.LINK = "BuiltinCommonInstructions::Link"
    self.REPEAT = "BuiltinCommonInstructions::Repeat"
    self.STANDARD = "BuiltinCommonInstructions::Standard"
    self.WHILE = "BuiltinCommonInstructions::While"
end

function GDEventTypeFactory._jinit(self)
    GDEventTypeFactory._init_fields(self)
    return self
end

function GDEventTypeFactory.new()
    return GDEventTypeFactory._jinit(setmetatable({}, GDEventTypeFactory))
end


function GDEventTypeFactory.getInstance()
        return GDEventTypeFactory.instance_f
end


function GDEventTypeFactory:get(type)
        if rawequal(((type < self.COMMENT and -1) or (type > self.COMMENT and 1) or 0), 0) then
            return self.COMMENT
        elseif rawequal(((type < self.FOR_EACH and -1) or (type > self.FOR_EACH and 1) or 0), 0) then
            return self.FOR_EACH
        elseif (self.FOR_EACH_CHILD == type) or (("BuiltinCommonInstructions::ForEachChildVariable") == type) then
            return self.FOR_EACH_CHILD
        elseif rawequal(((type < self.GROUP and -1) or (type > self.GROUP and 1) or 0), 0) then
            return self.GROUP
        elseif rawequal(((type < self.LINK and -1) or (type > self.LINK and 1) or 0), 0) then
            return self.LINK
        elseif rawequal(((type < self.REPEAT and -1) or (type > self.REPEAT and 1) or 0), 0) then
            return self.REPEAT
        elseif rawequal(((type < self.STANDARD and -1) or (type > self.STANDARD and 1) or 0), 0) then
            return self.STANDARD
        elseif rawequal(((type < self.WHILE and -1) or (type > self.WHILE and 1) or 0), 0) then
            return self.WHILE
        end
        return StringUtil.getInstance().NULL_STRING
end

GDEventTypeFactory.instance_f = GDEventTypeFactory.new()

return GDEventTypeFactory

