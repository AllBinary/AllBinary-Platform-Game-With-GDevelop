-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDInitialInstance = {}
package.loaded["org.allbinary.gdevelop.json.GDInitialInstance"] = GDInitialInstance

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

local ABHashMap = java_lazy("org.allbinary.util.ABHashMap")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
local JSONObject = java_lazy("org.json.JSONObject")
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

-- class table GDInitialInstance is declared before the requires
GDInitialInstance.__index = GDInitialInstance
GDInitialInstance.className = "GDInitialInstance"
GDInitialInstance.javaClassName = "org.allbinary.gdevelop.json.GDInitialInstance"

function GDInitialInstance:_init_fields()
    self.numberPropertiesMap = ABHashMap.new()
    self.stringPropertiesMap = ABHashMap.new()
    if self.name_f == nil then self.name_f = nil end
    if self.x == nil then self.x = 0.0 end
    if self.y == nil then self.y = 0.0 end
    if self.angle == nil then self.angle = 0.0 end
    if self.zOrder == nil then self.zOrder = 0 end
    if self.layer == nil then self.layer = nil end
    if self.personalizedSize == nil then self.personalizedSize = false end
    if self.width == nil then self.width = 0.0 end
    if self.height == nil then self.height = 0.0 end
    self.initialVariableList = BasicArrayListD.new()
    if self.persistentUuid == nil then self.persistentUuid = nil end
end


function GDInitialInstance._jinit(self, jsonObject)
    GDInitialInstance._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.name_f = jsonObject:getString(gdProjectStrings.NAME)
        self.x = jsonObject:getDouble(gdProjectStrings.X)
        self.y = jsonObject:getDouble(gdProjectStrings.Y)
        self.angle = jsonObject:getDouble(gdProjectStrings.ANGLE)
        self.zOrder = jsonObject:getInt(gdProjectStrings.Z_ORDER)
        self.personalizedSize = jsonObject:getBoolean(gdProjectStrings.CUSTOM_SIZE)
        self.layer = jsonObject:getString(gdProjectStrings.LAYER)
        self.width = jsonObject:getDouble(gdProjectStrings.WIDTH)
        self.height = jsonObject:getDouble(gdProjectStrings.HEIGHT)
        self.persistentUuid = jsonObject:getString(gdProjectStrings.PERSISTED_UUID)
        local numberPropertiesJSONArray = jsonObject:getJSONArray(gdProjectStrings.NUMBER_PROPERTIES)
        local size = numberPropertiesJSONArray:length()
        local nextJSONObject = nil
        local name = nil
        local valueAsDouble = nil
        for index = 0, size - 1 do
            nextJSONObject = numberPropertiesJSONArray:getJSONObject(index)
            name = nextJSONObject:getString(gdProjectStrings.NAME)
            valueAsDouble = nextJSONObject:getDouble(gdProjectStrings.VALUE)
            self.numberPropertiesMap:put(name, valueAsDouble)
        end
        local stringPropertiesJSONArray = jsonObject:getJSONArray(gdProjectStrings.STRING_PROPERTIES)
        size = stringPropertiesJSONArray:length()
        local value = nil
        for index = 0, size - 1 do
            nextJSONObject = stringPropertiesJSONArray:getJSONObject(index)
            name = nextJSONObject:getString(gdProjectStrings.NAME)
            value = nextJSONObject:getString(gdProjectStrings.VALUE)
            self.stringPropertiesMap:put(name, value)
        end
        local variableJSONArray = jsonObject:getJSONArray(gdProjectStrings.INITIAL_VARIABLE)
        size = variableJSONArray:length()
        for index = 0, size - 1 do
            self.initialVariableList:add(GDVariable.new(variableJSONArray:getJSONObject(index)))
        end
    return self
end

function GDInitialInstance.new(...)
    local self = setmetatable({}, GDInitialInstance)
    GDInitialInstance._jinit(self, ...)
    return self
end

return GDInitialInstance

