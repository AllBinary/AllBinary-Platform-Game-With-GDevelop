-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite

local GDDirection = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection"] = GDDirection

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
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
local JSONObject = java_lazy("org.json.JSONObject")
local GDSprite = java_lazy("org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite")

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

-- class table GDDirection is declared before the requires
GDDirection.__index = GDDirection
GDDirection.className = "GDDirection"
GDDirection.javaClassName = "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection"

function GDDirection:_init_fields()
    self.logUtil = LogUtil.getInstance()
    if self.looping == nil then self.looping = false end
    if self.timeBetweenFrames == nil then self.timeBetweenFrames = 0 end
    self.spriteList = BasicArrayListD.new()
end


function GDDirection._jinit(self, jsonObject)
    GDDirection._init_fields(self)
        local projectStrings = GDProjectStrings.getInstance()
        self.looping = jsonObject:getBoolean(projectStrings.LOOPING)
        self.timeBetweenFrames = jsonObject:getInt(projectStrings.TIME_BETWEEN_FRAMES)
        local jsonArray = jsonObject:getJSONArray(projectStrings.SPRITES)
        local size = jsonArray:length()
        for index = 0, size - 1 do
            self.spriteList:add(GDSprite.new(jsonArray:getJSONObject(index)))
        end
    return self
end

function GDDirection.new(...)
    local self = setmetatable({}, GDDirection)
    GDDirection._jinit(self, ...)
    return self
end

return GDDirection

