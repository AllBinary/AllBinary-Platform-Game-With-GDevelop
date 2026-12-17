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
        elseif rawequal(((type < self.FOR_EACH_CHILD and -1) or (type > self.FOR_EACH_CHILD and 1) or 0), 0) then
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

