-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite

local GDSprite = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite"] = GDSprite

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

local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
local JSONObject = java_lazy("org.json.JSONObject")
local GDPoint = java_lazy("org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint")
local GDPolygon2d = java_lazy("org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d")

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

-- class table GDSprite is declared before the requires
GDSprite.__index = GDSprite
GDSprite.className = "GDSprite"
GDSprite.javaClassName = "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite"

function GDSprite:_init_fields()
    if self.hasCustomCollisionMask == nil then self.hasCustomCollisionMask = false end
    if self.imageAsString == nil then self.imageAsString = nil end
    self.pointList = BasicArrayListD.new()
    if self.originPoint == nil then self.originPoint = nil end
    if self.centerPoint == nil then self.centerPoint = nil end
    self.polygon2dList = BasicArrayListD.new()
end


function GDSprite._jinit(self, jsonObject)
    GDSprite._init_fields(self)
        local projectStrings = GDProjectStrings.getInstance()
        self.hasCustomCollisionMask = jsonObject:getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK)
        self.imageAsString = jsonObject:getString(projectStrings.IMAGE)
        local jsonArray = jsonObject:getJSONArray(projectStrings.POINTS)
        local size = jsonArray:length()
        for index = 0, size - 1 do
            self.pointList:add(GDPoint.new(jsonArray:getJSONObject(index)))
        end
        self.originPoint = GDPoint.new(jsonObject:getJSONObject(projectStrings.ORIGIN_POINTS))
        self.centerPoint = GDPoint.new(jsonObject:getJSONObject(projectStrings.CENTER_POINTS))
        local polygon2dJSONArray = jsonObject:getJSONArray(projectStrings.CUSTOM_COLLISION_MASK)
        local size2 = polygon2dJSONArray:length()
        for index = 0, size2 - 1 do
            self.polygon2dList:add(GDPolygon2d.new(polygon2dJSONArray:getJSONArray(index)))
        end
    return self
end

function GDSprite.new(...)
    local self = setmetatable({}, GDSprite)
    GDSprite._jinit(self, ...)
    return self
end

return GDSprite

