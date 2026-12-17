-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite

local GDPolygon2d = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d"] = GDPolygon2d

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
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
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

-- class table GDPolygon2d is declared before the requires
GDPolygon2d.__index = GDPolygon2d
GDPolygon2d.className = "GDPolygon2d"
GDPolygon2d.javaClassName = "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d"

function GDPolygon2d:_init_fields()
    self.pointList = BasicArrayListD.new()
end


function GDPolygon2d._jinit(self, jsonArray)
    GDPolygon2d._init_fields(self)
        local pointFactory = PointFactory.getInstance()
        local projectStrings = GDProjectStrings.getInstance()
        local size = jsonArray:length()
        local jsonObject = nil
        for index = 0, size - 1 do
            jsonObject = jsonArray:getJSONObject(index)
            self.pointList:add(pointFactory:createXY(jsonObject:getInt(projectStrings.X), jsonObject:getInt(projectStrings.Y)))
        end
    return self
end

function GDPolygon2d.new(...)
    local self = setmetatable({}, GDPolygon2d)
    GDPolygon2d._jinit(self, ...)
    return self
end

return GDPolygon2d

