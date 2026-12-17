--!nonstrict
local JR = require(("../../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin

local GDIncludeConfigFactory = {}
JR.loaded["org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory"] = GDIncludeConfigFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real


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

-- class table GDIncludeConfigFactory is declared before the requires
GDIncludeConfigFactory.__index = GDIncludeConfigFactory
GDIncludeConfigFactory.className = "GDIncludeConfigFactory"
GDIncludeConfigFactory.javaClassName = "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory"

function GDIncludeConfigFactory:_init_fields()
    self.INCLUDE_ALL = 0
    self.INCLUDE_EVENTS_GROUP = 1
end

function GDIncludeConfigFactory._jinit(self)
    GDIncludeConfigFactory._init_fields(self)
    return self
end

function GDIncludeConfigFactory.new()
    return GDIncludeConfigFactory._jinit(setmetatable({}, GDIncludeConfigFactory))
end


function GDIncludeConfigFactory.getInstance()
        return GDIncludeConfigFactory.instance_f
end

GDIncludeConfigFactory.instance_f = GDIncludeConfigFactory.new()

return GDIncludeConfigFactory

