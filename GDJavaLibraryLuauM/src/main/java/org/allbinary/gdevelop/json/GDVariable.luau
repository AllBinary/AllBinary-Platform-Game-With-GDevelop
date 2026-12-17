--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDVariable = {}
JR.loaded["org.allbinary.gdevelop.json.GDVariable"] = GDVariable

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local ABHashMap = java_lazy("org.allbinary.util.ABHashMap")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
local JSONObject = java_lazy("org.json.JSONObject")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local GDTypeFactory = java_lazy("org.allbinary.gdevelop.json.GDTypeFactory")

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

-- class table GDVariable is declared before the requires
GDVariable.__index = GDVariable
GDVariable.className = "GDVariable"
GDVariable.javaClassName = "org.allbinary.gdevelop.json.GDVariable"

function GDVariable:_init_fields()
    if self.type == nil then self.type = nil end
    if self.string_ == nil then self.string_ = nil end
    if self.value == nil then self.value = 0.0 end
    if self.boolValue == nil then self.boolValue = false end
    self.childVariableMap = ABHashMap.new()
    self.childVariableList = BasicArrayListD.new()
end


function GDVariable._jinit(self, jsonObject)
    GDVariable._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        local typeFactory = GDTypeFactory.getInstance()
        self.type = typeFactory:get(jsonObject:getString(gdProjectStrings.TYPE))
        local string_ = nil
        local value = 0.0
        local boolValue = false
        if typeFactory:isPrimitive(self.type) then
            if self.type == typeFactory.STRING then
                string_ = jsonObject:getString(gdProjectStrings.VALUE)
                value = 0.0
                boolValue = false
            elseif self.type == typeFactory.NUMBER then
                string_ = StringUtil.getInstance().EMPTY_STRING
                value = jsonObject:getDouble(gdProjectStrings.VALUE)
                boolValue = false
            elseif self.type == typeFactory.BOOLEAN then
                string_ = StringUtil.getInstance().EMPTY_STRING
                value = 0.0
                boolValue = jsonObject:getBoolean(gdProjectStrings.VALUE)
            else
                string_ = StringUtil.getInstance().EMPTY_STRING
                value = 0.0
                boolValue = false
            end
        else
            string_ = StringUtil.getInstance().EMPTY_STRING
            value = 0.0
            boolValue = false
            if jsonObject:has(gdProjectStrings.CHILDREN) then
                local variableJSONArray = jsonObject:getJSONArray(gdProjectStrings.CHILDREN)
                local size = variableJSONArray:length()
                local childJSONObject = nil
                for index = 0, size - 1 do
                    childJSONObject = variableJSONArray:getJSONObject(index)
                    if self.type == typeFactory.STRUCTURE then
                        self.childVariableMap:put(childJSONObject:getString(gdProjectStrings.NAME), GDVariable.new(childJSONObject))
                    elseif self.type == typeFactory.ARRAY then
                        self.childVariableList:add(GDVariable.new(childJSONObject))
                    end
                end
            end
        end
        self.string_ = string_
        self.value = value
        self.boolValue = boolValue
    return self
end

function GDVariable.new(...)
    local self = setmetatable({}, GDVariable)
    GDVariable._jinit(self, ...)
    return self
end

return GDVariable

