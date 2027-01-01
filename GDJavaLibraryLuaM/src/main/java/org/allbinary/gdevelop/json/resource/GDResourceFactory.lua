-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.resource

local GDResourceFactory = {}
package.loaded["org.allbinary.gdevelop.json.resource.GDResourceFactory"] = GDResourceFactory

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
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local JSONObject = java_lazy("org.json.JSONObject")
local GDAudioResource = java_lazy("org.allbinary.gdevelop.json.resource.GDAudioResource")
local GDBitmapFontResource = java_lazy("org.allbinary.gdevelop.json.resource.GDBitmapFontResource")
local GDFontResource = java_lazy("org.allbinary.gdevelop.json.resource.GDFontResource")
local GDImageResource = java_lazy("org.allbinary.gdevelop.json.resource.GDImageResource")
local GDJsonResource = java_lazy("org.allbinary.gdevelop.json.resource.GDJsonResource")
local GDResource = java_lazy("org.allbinary.gdevelop.json.resource.GDResource")
local GDVideoResource = java_lazy("org.allbinary.gdevelop.json.resource.GDVideoResource")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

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

-- class table GDResourceFactory is declared before the requires
GDResourceFactory.__index = GDResourceFactory
GDResourceFactory.className = "GDResourceFactory"
GDResourceFactory.javaClassName = "org.allbinary.gdevelop.json.resource.GDResourceFactory"

function GDResourceFactory:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.KIND = "kind"
    self.IMAGE = "image"
    self.AUDIO = "audio"
    self.ATLAS = "atlas"
    self.SPINE = "spine"
    self.MODEL_3D = "model3D"
    self.FONT = "font"
    self.VIDEO = "video"
    self.JSON = "json"
    self.BITMAP_FONT = "bitmapFont"
    self.TILE_MAP = "tilemap"
    self.TILE_SET = "tileset"
end

function GDResourceFactory._jinit(self)
    GDResourceFactory._init_fields(self)
    return self
end

function GDResourceFactory.new()
    return GDResourceFactory._jinit(setmetatable({}, GDResourceFactory))
end


function GDResourceFactory.getInstance()
        return GDResourceFactory.instance_f
end


function GDResourceFactory:get(kind)
        if (self.ATLAS == kind) then
            return self.ATLAS
        end
        if (self.SPINE == kind) then
            return self.SPINE
        end
        if (self.MODEL_3D == kind) then
            return self.MODEL_3D
        end
        if rawequal(((kind < self.IMAGE and -1) or (kind > self.IMAGE and 1) or 0), 0) then
            return self.IMAGE
        elseif rawequal(((kind < self.AUDIO and -1) or (kind > self.AUDIO and 1) or 0), 0) then
            return self.AUDIO
        elseif rawequal(((kind < self.FONT and -1) or (kind > self.FONT and 1) or 0), 0) then
            return self.FONT
        elseif rawequal(((kind < self.VIDEO and -1) or (kind > self.VIDEO and 1) or 0), 0) then
            return self.VIDEO
        elseif rawequal(((kind < self.JSON and -1) or (kind > self.JSON and 1) or 0), 0) then
            return self.JSON
        elseif rawequal(((kind < self.TILE_MAP and -1) or (kind > self.TILE_MAP and 1) or 0), 0) then
            return self.TILE_MAP
        elseif rawequal(((kind < self.TILE_SET and -1) or (kind > self.TILE_SET and 1) or 0), 0) then
            return self.TILE_SET
        elseif rawequal(((kind < self.BITMAP_FONT and -1) or (kind > self.BITMAP_FONT and 1) or 0), 0) then
            return self.BITMAP_FONT
        else
            local commonStrings = CommonStrings.getInstance()
            self.logUtil:putF(kind, self, commonStrings.CONSTRUCTOR)
            error(require("java.lang.RuntimeException").new(kind), 0)
        end
end


function GDResourceFactory:create(jsonObject)
        local kind = self:get(jsonObject:getString(self.KIND))
        if rawequal(kind, self.ATLAS) or rawequal(kind, self.SPINE) or rawequal(kind, self.MODEL_3D) then
            return GDResource.new(kind, jsonObject)
        end
        if rawequal(kind, self.IMAGE) then
            return GDImageResource.new(kind, jsonObject)
        elseif rawequal(kind, self.AUDIO) then
            return GDAudioResource.new(kind, jsonObject)
        elseif rawequal(kind, self.FONT) then
            return GDFontResource.new(kind, jsonObject)
        elseif rawequal(kind, self.VIDEO) then
            return GDVideoResource.new(kind, jsonObject)
        elseif rawequal(kind, self.JSON) then
            return GDJsonResource.new(kind, jsonObject)
        elseif rawequal(kind, self.TILE_MAP) then
            return GDJsonResource.new(kind, jsonObject)
        elseif rawequal(kind, self.TILE_SET) then
            return GDJsonResource.new(kind, jsonObject)
        elseif rawequal(kind, self.BITMAP_FONT) then
            return GDBitmapFontResource.new(kind, jsonObject)
        else
            error(require("java.lang.RuntimeException").new(kind), 0)
        end
end

GDResourceFactory.instance_f = GDResourceFactory.new()

return GDResourceFactory

