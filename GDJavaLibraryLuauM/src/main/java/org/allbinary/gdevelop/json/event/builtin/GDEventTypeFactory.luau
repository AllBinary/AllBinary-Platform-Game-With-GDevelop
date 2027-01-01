--!nonstrict
local JR = require(("../../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin

local GDEventTypeFactory = {}
JR.loaded["org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory"] = GDEventTypeFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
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
        if ((type < self.COMMENT and -1) or (type > self.COMMENT and 1) or 0) == 0 then
            return self.COMMENT
        elseif ((type < self.FOR_EACH and -1) or (type > self.FOR_EACH and 1) or 0) == 0 then
            return self.FOR_EACH
        elseif (self.FOR_EACH_CHILD == type) or (("BuiltinCommonInstructions::ForEachChildVariable") == type) then
            return self.FOR_EACH_CHILD
        elseif ((type < self.GROUP and -1) or (type > self.GROUP and 1) or 0) == 0 then
            return self.GROUP
        elseif ((type < self.LINK and -1) or (type > self.LINK and 1) or 0) == 0 then
            return self.LINK
        elseif ((type < self.REPEAT and -1) or (type > self.REPEAT and 1) or 0) == 0 then
            return self.REPEAT
        elseif ((type < self.STANDARD and -1) or (type > self.STANDARD and 1) or 0) == 0 then
            return self.STANDARD
        elseif ((type < self.WHILE and -1) or (type > self.WHILE and 1) or 0) == 0 then
            return self.WHILE
        end
        return StringUtil.getInstance().NULL_STRING
end

GDEventTypeFactory.instance_f = GDEventTypeFactory.new()

return GDEventTypeFactory

