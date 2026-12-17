-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.map

local GDTiledLayerFactory = {}
package.loaded["org.allbinary.game.map.GDTiledLayerFactory"] = GDTiledLayerFactory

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

local Image = java_lazy("javax.microedition.lcdui.Image")
local TiledLayer = java_lazy("javax.microedition.lcdui.game.TiledLayer")
local AllBinaryTiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryTiledLayer")
local PlacementAllBinaryJ2METiledLayer = java_lazy("org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local AllBinaryTiledLayerFactoryInterface = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface")
local RaceTrackData = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData")
local RaceTrackInfo = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo")
local TileLayer = java_lazy("org.mapeditor.core.TileLayer")
local TiledMap = java_lazy("org.mapeditor.core.TiledMap")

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

-- class table GDTiledLayerFactory is declared before the requires
GDTiledLayerFactory.__index = GDTiledLayerFactory
GDTiledLayerFactory.className = "GDTiledLayerFactory"
GDTiledLayerFactory.javaClassName = "org.allbinary.game.map.GDTiledLayerFactory"
GDTiledLayerFactory.java_implements = " AllBinaryTiledLayerFactoryInterface "
GDTiledLayerFactory.java_interfaces = function() return {AllBinaryTiledLayerFactoryInterface} end

function GDTiledLayerFactory:_init_fields()
    if self.tileLayer_pGDTiledLayerFactory == nil then self.tileLayer_pGDTiledLayerFactory = nil end
    if self.map_pGDTiledLayerFactory == nil then self.map_pGDTiledLayerFactory = nil end
    if self.tileSetImage_pGDTiledLayerFactory == nil then self.tileSetImage_pGDTiledLayerFactory = nil end
    if self.debugColor_pGDTiledLayerFactory == nil then self.debugColor_pGDTiledLayerFactory = nil end
    if self.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory == nil then self.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory = nil end
end


function GDTiledLayerFactory._jinit(self, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor)
    GDTiledLayerFactory._init_fields(self)
        self.tileLayer_pGDTiledLayerFactory = tileLayer
        self.map_pGDTiledLayerFactory = map
        self.tileSetImage_pGDTiledLayerFactory = tileSetImage
        self.debugColor_pGDTiledLayerFactory = debugColor
    return self
end

function GDTiledLayerFactory.new(...)
    local self = setmetatable({}, GDTiledLayerFactory)
    GDTiledLayerFactory._jinit(self, ...)
    return self
end


-- throws Exception
function GDTiledLayerFactory:getInstance(raceTrackInfo, raceTrackData)
        self.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory = PlacementAllBinaryJ2METiledLayer.new(SmallIntegerSingletonFactory.getInstance():getAt(-(1)), TiledLayer.new(self.map_pGDTiledLayerFactory:getWidth(), self.map_pGDTiledLayerFactory:getHeight(), self.tileSetImage_pGDTiledLayerFactory, java_int((self.map_pGDTiledLayerFactory:getTileWidth())), java_int((self.map_pGDTiledLayerFactory:getTileHeight()))), self.tileLayer_pGDTiledLayerFactory:getMapArray(), require("allbinary_java").number_value(self.debugColor_pGDTiledLayerFactory, "intValue"))
        return self.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory
end


-- throws Exception
function GDTiledLayerFactory:getMiniInstance(raceTrackData)
        return self.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory
end

return GDTiledLayerFactory

