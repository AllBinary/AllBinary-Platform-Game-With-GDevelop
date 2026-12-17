--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDEffect = {}
JR.loaded["org.allbinary.gdevelop.json.GDEffect"] = GDEffect

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Double = JR.java_lazy("java.lang.Double")
local Boolean = JR.java_lazy("java.lang.Boolean")
local ABHashMap = java_lazy("org.allbinary.util.ABHashMap")
local JSONObject = java_lazy("org.json.JSONObject")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")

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

-- class table GDEffect is declared before the requires
GDEffect.__index = GDEffect
GDEffect.className = "GDEffect"
GDEffect.javaClassName = "org.allbinary.gdevelop.json.GDEffect"

function GDEffect:_init_fields()
    if self.name_f == nil then self.name_f = nil end
    if self.effectType == nil then self.effectType = nil end
    self.doubleParameterMap = ABHashMap.new()
    self.stringParameterMap = ABHashMap.new()
    self.booleanParameterMap = ABHashMap.new()
end


function GDEffect._jinit(self, jsonObject)
    GDEffect._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.name_f = jsonObject:getString(gdProjectStrings.NAME)
        self.effectType = jsonObject:getString(gdProjectStrings.EFFECT_TYPE)
    return self
end

function GDEffect.new(...)
    local self = setmetatable({}, GDEffect)
    GDEffect._jinit(self, ...)
    return self
end

return GDEffect

