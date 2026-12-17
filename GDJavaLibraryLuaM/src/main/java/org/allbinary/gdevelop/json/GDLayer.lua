-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDLayer = {}
package.loaded["org.allbinary.gdevelop.json.GDLayer"] = GDLayer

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

local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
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

-- class table GDLayer is declared before the requires
GDLayer.__index = GDLayer
GDLayer.className = "GDLayer"
GDLayer.javaClassName = "org.allbinary.gdevelop.json.GDLayer"

function GDLayer:_init_fields()
    if self.name_f == nil then self.name_f = nil end
    if self.isVisible_f == nil then self.isVisible_f = false end
    if self.isLightingLayer == nil then self.isLightingLayer = false end
    if self.followBaseLayerCamera == nil then self.followBaseLayerCamera = false end
    if self.ambientLightBasicColor == nil then self.ambientLightBasicColor = nil end
    self.cameraList = BasicArrayListD.new()
    self.effectsList = BasicArrayListD.new()
end


function GDLayer._jinit(self, jsonObject)
    GDLayer._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        local name = nil
        if jsonObject:has(gdProjectStrings.NAME) then
            name = jsonObject:getString(gdProjectStrings.NAME)
        else
            name = string.format("%x", require("allbinary_java").hash_code(self))
        end
        self.name_f = name
        local isVisible = false
        if jsonObject:has(gdProjectStrings.VISIBILITY) then
            isVisible = jsonObject:getBoolean(gdProjectStrings.VISIBILITY)
        else
            isVisible = false
        end
        self.isVisible_f = isVisible
        local isLightingLayer = false
        if jsonObject:has(gdProjectStrings.VISIBILITY) then
            isLightingLayer = jsonObject:getBoolean(gdProjectStrings.IS_LIGHTING_LAYER)
        else
            isLightingLayer = false
        end
        self.isLightingLayer = isLightingLayer
        local followBaseLayerCamera = false
        if jsonObject:has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA) then
            followBaseLayerCamera = jsonObject:getBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        else
            followBaseLayerCamera = false
        end
        self.followBaseLayerCamera = followBaseLayerCamera
        local ambientLightBasicColor = nil
        if jsonObject:has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R) then
            ambientLightBasicColor = BasicColorFactory.getInstance():createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject:getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject:getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject:getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), self.name_f)
        else
            ambientLightBasicColor = BasicColorFactory.getInstance().BLACK
        end
        self.ambientLightBasicColor = ambientLightBasicColor
        if jsonObject:has(gdProjectStrings.CAMERAS) then
            local camerasJSONArray = jsonObject:getJSONArray(gdProjectStrings.CAMERAS)
            local size = camerasJSONArray:length()
            local nextJSONObject = nil
            for index = 0, size - 1 do
                nextJSONObject = camerasJSONArray:getJSONObject(index)
                self.cameraList:add(GDLayer.new(nextJSONObject))
            end
        end
    return self
end

function GDLayer.new(...)
    local self = setmetatable({}, GDLayer)
    GDLayer._jinit(self, ...)
    return self
end

return GDLayer

