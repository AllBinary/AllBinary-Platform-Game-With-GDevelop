--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event

local GDEvent = {}
JR.loaded["org.allbinary.gdevelop.json.event.GDEvent"] = GDEvent

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local JSONObject = java_lazy("org.json.JSONObject")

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

-- class table GDEvent is declared before the requires
GDEvent.__index = GDEvent
GDEvent.className = "GDEvent"
GDEvent.javaClassName = "org.allbinary.gdevelop.json.event.GDEvent"

function GDEvent:_init_fields()
    if self.type == nil then self.type = nil end
end


function GDEvent._jinit(self, type, jsonObject)
    GDEvent._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.type = type
    return self
end

function GDEvent.new(...)
    local self = setmetatable({}, GDEvent)
    GDEvent._jinit(self, ...)
    return self
end

GDEvent.NULL_GDEVENT = GDEvent.new(StringUtil.getInstance().NULL_STRING, JSONObject.NULL_JSONOBJECT)

return GDEvent

