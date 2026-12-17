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

-- class table GDResourceFactory is declared before the requires
GDResourceFactory.__index = GDResourceFactory
GDResourceFactory.className = "GDResourceFactory"
GDResourceFactory.javaClassName = "org.allbinary.gdevelop.json.resource.GDResourceFactory"

function GDResourceFactory:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.KIND = "kind"
    self.IMAGE = "image"
    self.AUDIO = "audio"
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

