-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite

local GDAnimation = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation"] = GDAnimation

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
local GDDirection = java_lazy("org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection")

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

-- class table GDAnimation is declared before the requires
GDAnimation.__index = GDAnimation
GDAnimation.className = "GDAnimation"
GDAnimation.javaClassName = "org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation"

function GDAnimation:_init_fields()
    if self.name_f == nil then self.name_f = nil end
    if self.useMultipleDirections == nil then self.useMultipleDirections = false end
    self.directionList = BasicArrayListD.new()
end


function GDAnimation._jinit(self, jsonObject)
    GDAnimation._init_fields(self)
        local projectStrings = GDProjectStrings.getInstance()
        self.name_f = jsonObject:getString(projectStrings.NAME)
        self.useMultipleDirections = jsonObject:getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS)
        local jsonArray = jsonObject:getJSONArray(projectStrings.DIRECTIONS)
        local size = jsonArray:length()
        for index = 0, size - 1 do
            self.directionList:add(GDDirection.new(jsonArray:getJSONObject(index)))
        end
    return self
end

function GDAnimation.new(...)
    local self = setmetatable({}, GDAnimation)
    GDAnimation._jinit(self, ...)
    return self
end

return GDAnimation

