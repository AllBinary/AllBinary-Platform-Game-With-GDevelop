-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDObject = {}
package.loaded["org.allbinary.gdevelop.json.GDObject"] = GDObject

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
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
local JSONObject = java_lazy("org.json.JSONObject")
local GDBehavior = java_lazy("org.allbinary.gdevelop.json.GDBehavior")
local GDEffect = java_lazy("org.allbinary.gdevelop.json.GDEffect")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local GDVariable = java_lazy("org.allbinary.gdevelop.json.GDVariable")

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

-- class table GDObject is declared before the requires
GDObject.__index = GDObject
GDObject.className = "GDObject"
GDObject.javaClassName = "org.allbinary.gdevelop.json.GDObject"

function GDObject:_init_fields()
    if self.jsonObject == nil then self.jsonObject = nil end
    if self.type == nil then self.type = nil end
    if self.name_f == nil then self.name_f = nil end
    if self.tags == nil then self.tags = nil end
    self.variableList = BasicArrayListD.new()
    self.effectsList = BasicArrayListD.new()
    self.behaviorContentList = BasicArrayListD.new()
end


function GDObject._jinit(self, type, jsonObject)
    GDObject._init_fields(self)
        self.jsonObject = jsonObject
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.type = type
        self.name_f = jsonObject:getString(gdProjectStrings.NAME)
        if jsonObject:has(gdProjectStrings.TAGS) then
            self.tags = jsonObject:getString(gdProjectStrings.TAGS)
        else
            self.tags = StringUtil.getInstance().EMPTY_STRING
        end
        local variableJSONArray = jsonObject:getJSONArray(gdProjectStrings.VARIABLES)
        local size = variableJSONArray:length()
        for index = 0, size - 1 do
            self.variableList:add(GDVariable.new(variableJSONArray:getJSONObject(index)))
        end
        if jsonObject:has(gdProjectStrings.EFFECTS) then
            local effectsJSONArray = jsonObject:getJSONArray(gdProjectStrings.EFFECTS)
            size = effectsJSONArray:length()
            for index = 0, size - 1 do
                self.effectsList:add(GDEffect.new(effectsJSONArray:getJSONObject(index)))
            end
        end
        local behaviorsJSONArray = jsonObject:getJSONArray(gdProjectStrings.BEHAVIORS)
        size = behaviorsJSONArray:length()
        for index = 0, size - 1 do
            self.behaviorContentList:add(GDBehavior.new(behaviorsJSONArray:getJSONObject(index)))
        end
    return self
end

function GDObject.new(...)
    local self = setmetatable({}, GDObject)
    GDObject._jinit(self, ...)
    return self
end

return GDObject

