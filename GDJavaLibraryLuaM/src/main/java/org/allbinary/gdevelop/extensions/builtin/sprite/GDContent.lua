-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite

local GDContent = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.sprite.GDContent"] = GDContent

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
local JSONObject = java_lazy("org.json.JSONObject")

local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

-- class table GDContent is declared before the requires
GDContent.__index = GDContent
GDContent.className = "GDContent"
GDContent.javaClassName = "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent"

function GDContent:_init_fields()
    if self.tilemapJsonFile == nil then self.tilemapJsonFile = nil end
    if self.tilesetJsonFile == nil then self.tilesetJsonFile = nil end
    if self.tilemapAtlasImage == nil then self.tilemapAtlasImage = nil end
    if self.displayMode == nil then self.displayMode = nil end
    if self.layerIndex == nil then self.layerIndex = 0 end
    if self.levelIndex == nil then self.levelIndex = 0 end
    if self.animationSpeedScale == nil then self.animationSpeedScale = nil end
    if self.animationFps == nil then self.animationFps = nil end
    self.directionList = BasicArrayListD.new()
end


function GDContent._jinit(self, jsonObject)
    GDContent._init_fields(self)
        local projectStrings = GDProjectStrings.getInstance()
        self.tilemapJsonFile = jsonObject:getString(projectStrings.TILEMAP_JSON_FILE)
        self.tilesetJsonFile = jsonObject:getString(projectStrings.TILESET_JSON_FILE)
        self.tilemapAtlasImage = jsonObject:getString(projectStrings.TILEMAP_ATLAS_IMAGE)
        self.displayMode = jsonObject:getString(projectStrings.DISPLAY_MODE)
        self.layerIndex = jsonObject:getInt(projectStrings.LAYER_INDEX)
        local levelIndex = 0
        if jsonObject:has(projectStrings.LEVEL_INDEX) then
            levelIndex = jsonObject:getInt(projectStrings.LEVEL_INDEX)
        end
        self.levelIndex = levelIndex
        self.animationSpeedScale = require("java.lang.Double").valueOf(jsonObject:getDouble(projectStrings.ANIMATION_SPEED_SCALE))
        self.animationFps = require("java.lang.Double").valueOf(jsonObject:getDouble(projectStrings.ANIMATION_FPS))
    return self
end

function GDContent.new(...)
    local self = setmetatable({}, GDContent)
    GDContent._jinit(self, ...)
    return self
end

return GDContent

