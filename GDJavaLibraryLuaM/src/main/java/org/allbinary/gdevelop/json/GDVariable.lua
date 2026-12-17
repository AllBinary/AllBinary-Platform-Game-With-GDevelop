-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDVariable = {}
package.loaded["org.allbinary.gdevelop.json.GDVariable"] = GDVariable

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
            if rawequal(self.type, typeFactory.STRING) then
                string_ = jsonObject:getString(gdProjectStrings.VALUE)
                value = 0.0
                boolValue = false
            elseif rawequal(self.type, typeFactory.NUMBER) then
                string_ = StringUtil.getInstance().EMPTY_STRING
                value = jsonObject:getDouble(gdProjectStrings.VALUE)
                boolValue = false
            elseif rawequal(self.type, typeFactory.BOOLEAN) then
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
                    if rawequal(self.type, typeFactory.STRUCTURE) then
                        self.childVariableMap:put(childJSONObject:getString(gdProjectStrings.NAME), GDVariable.new(childJSONObject))
                    elseif rawequal(self.type, typeFactory.ARRAY) then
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

