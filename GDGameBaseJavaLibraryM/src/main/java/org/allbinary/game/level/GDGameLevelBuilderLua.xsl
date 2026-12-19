<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index + 1]"/>
<xsl:variable name="gd" select="concat('GD',$index)"/>
<xsl:variable name="prefix" select="concat($gd,'SpecialAnimation')"/>
<xsl:variable name="externals" select="/game/externalLayouts[associatedLayout=$scene/name]"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
<xsl:template match="/game">

<xsl:text></xsl:text>
<xsl:for-each select="$scene"><xsl:text></xsl:text><xsl:choose><xsl:when test="$index=0"><xsl:text>--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.game.level

local GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = {}
package.loaded["org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder"] = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder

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

local ByteArrayInputStream = java_lazy("java.io.ByteArrayInputStream")
local InputStream = java_lazy("java.io.InputStream")
-- local Arrays = require("java.util.Arrays")
local Image = java_lazy("javax.microedition.lcdui.Image")
local TiledLayer = java_lazy("javax.microedition.lcdui.game.TiledLayer")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local ArtificialIntelligenceInterfaceFactoryInterfaceFactory = java_lazy("org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>GDObjectsFactory = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>GDObjectsFactory")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimationResources = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimationResources")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimationGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local AllBinaryJ2METiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryJ2METiledLayer")
local AllBinaryTiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryTiledLayer")
local GDCustomGameLayer = java_lazy("org.allbinary.game.layer.GDCustomGameLayer")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local TempMapMovementBehavior = java_lazy("org.allbinary.game.layer.special.TempMapMovementBehavior")
local TempNoMapMovementBehavior = java_lazy("org.allbinary.game.layer.special.TempNoMapMovementBehavior")
local TempMovementBehaviorFactory = java_lazy("org.allbinary.game.layer.special.TempMovementBehaviorFactory")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDGeographicMap = java_lazy("org.allbinary.game.map.GDGeographicMap")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GDResources = java_lazy("org.allbinary.game.gd.resource.GDResources")
local GDLazyResources = java_lazy("org.allbinary.game.gd.resource.GDLazyResources")
local StaticTileLayerIntoPositionViewPosition = java_lazy("org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local DisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.DisplayInfoSingleton")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local DisplayChangeEvent = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEvent")
local DisplayChangeEventHandler = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEventHandler")
local DisplayChangeEventListener = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEventListener")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local LayerInterfaceFactory = java_lazy("org.allbinary.layer.LayerInterfaceFactory")
local LayerInterfaceVisitor = java_lazy("org.allbinary.layer.LayerInterfaceVisitor")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local PlatformAssetManager = java_lazy("org.allbinary.logic.system.PlatformAssetManager")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local BasicGeographicMapUtil = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil")
local BasicGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCompositeInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")
local GeographicMapInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapInterface")
local TileSetToGeographicMapUtil = java_lazy("org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TiledMapLoaderFromJSONFactory = java_lazy("org.mapeditor.loader.TiledMapLoaderFromJSONFactory")
local TileLayer = java_lazy("org.mapeditor.core.TileLayer")
local TileSet = java_lazy("org.mapeditor.core.TileSet")
local TiledMap = java_lazy("org.mapeditor.core.TiledMap")
local GDJSONMapReader = java_lazy("org.mapeditor.io.GDJSONMapReader")
local TiledJSONUtil = java_lazy("org.mapeditor.io.TiledJSONUtil")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")

local function java_idiv(a, b)
    local q = a / b
    if q &lt; 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q &lt; 0 and q * b ~= a then q = q + 1 end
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
    if value &lt; 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder is declared before the requires
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.__index = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.className = "GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder"
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.javaClassName = "org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder"
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.java_implements = " LayerInterfaceVisitor "
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.java_interfaces = function() return {LayerInterfaceVisitor} end

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = CommonStrings.getInstance()
    self.commonSeps_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = CommonSeps.getInstance()
    self.COLORS_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = {BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN}
    self.gdResources_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = GDResources.getInstance()
    if self.layerManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder == nil then self.layerManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = nil end
    if self.generatedWidth_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder == nil then self.generatedWidth_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = 0 end
    if self.generatedHeight_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder == nil then self.generatedHeight_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = 0 end
end


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder._jinit(self, layerManager)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder._init_fields(self)
        self.layerManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = layerManager
    return self
end

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.new(...)
    local self = setmetatable({}, GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder._jinit(self, ...)
    return self
end


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:init()
        local scale = </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = 1.0
        local layerInterfaceFactory = LayerInterfaceFactory.getInstance()
        layerInterfaceFactory:init()
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance()
        local artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance()
        artificialIntelligenceInterfaceFactoryInterfaceFactory:clear()
end


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:build()
        self:init()
end


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:visit(layerInterface)
        layerInterface:setVisible(true)
        self.layerManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:append(layerInterface)
end

return GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder

</xsl:text></xsl:when><xsl:otherwise><xsl:text>--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.game.level

local GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = {}
package.loaded["org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder"] = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder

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

local ByteArrayInputStream = java_lazy("java.io.ByteArrayInputStream")
local InputStream = java_lazy("java.io.InputStream")
-- local Arrays = require("java.util.Arrays")
local Image = java_lazy("javax.microedition.lcdui.Image")
local TiledLayer = java_lazy("javax.microedition.lcdui.game.TiledLayer")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local ArtificialIntelligenceInterfaceFactoryInterfaceFactory = java_lazy("org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>GDObjectsFactory = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>GDObjectsFactory")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimationResources = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimationResources")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimationGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local AllBinaryJ2METiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryJ2METiledLayer")
local AllBinaryTiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryTiledLayer")
local GDCustomGameLayer = java_lazy("org.allbinary.game.layer.GDCustomGameLayer")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local TempMapMovementBehavior = java_lazy("org.allbinary.game.layer.special.TempMapMovementBehavior")
local TempNoMapMovementBehavior = java_lazy("org.allbinary.game.layer.special.TempNoMapMovementBehavior")
local TempMovementBehaviorFactory = java_lazy("org.allbinary.game.layer.special.TempMovementBehaviorFactory")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDGeographicMap = java_lazy("org.allbinary.game.map.GDGeographicMap")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GDResources = java_lazy("org.allbinary.game.gd.resource.GDResources")
local GDLazyResources = java_lazy("org.allbinary.game.gd.resource.GDLazyResources")
local StaticTileLayerIntoPositionViewPosition = java_lazy("org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local DisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.DisplayInfoSingleton")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local DisplayChangeEvent = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEvent")
local DisplayChangeEventHandler = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEventHandler")
local DisplayChangeEventListener = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEventListener")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local LayerInterfaceFactory = java_lazy("org.allbinary.layer.LayerInterfaceFactory")
local LayerInterfaceVisitor = java_lazy("org.allbinary.layer.LayerInterfaceVisitor")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local PlatformAssetManager = java_lazy("org.allbinary.logic.system.PlatformAssetManager")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local BasicGeographicMapUtil = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil")
local BasicGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCompositeInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")
local GeographicMapInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapInterface")
local TileSetToGeographicMapUtil = java_lazy("org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TiledMapLoaderFromJSONFactory = java_lazy("org.mapeditor.loader.TiledMapLoaderFromJSONFactory")
local TileLayer = java_lazy("org.mapeditor.core.TileLayer")
local TileSet = java_lazy("org.mapeditor.core.TileSet")
local TiledMap = java_lazy("org.mapeditor.core.TiledMap")
local GDJSONMapReader = java_lazy("org.mapeditor.io.GDJSONMapReader")
local TiledJSONUtil = java_lazy("org.mapeditor.io.TiledJSONUtil")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")

local function java_idiv(a, b)
    local q = a / b
    if q &lt; 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q &lt; 0 and q * b ~= a then q = q + 1 end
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
    if value &lt; 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder is declared before the requires
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.__index = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.className = "GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder"
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.javaClassName = "org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder"
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.java_implements = " LayerInterfaceVisitor "
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.java_interfaces = function() return {LayerInterfaceVisitor} end

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = CommonStrings.getInstance()
    self.commonSeps_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = CommonSeps.getInstance()
    self.COLORS_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = {BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN}
    self.gdResources_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = GDResources.getInstance()
    if self.layerManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder == nil then self.layerManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = nil end
    if self.generatedWidth_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder == nil then self.generatedWidth_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = 0 end
    if self.generatedHeight_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder == nil then self.generatedHeight_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = 0 end
end


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder._jinit(self, layerManager)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder._init_fields(self)
        self.layerManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = layerManager
    return self
end

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.new(...)
    local self = setmetatable({}, GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder._jinit(self, ...)
    return self
end


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:init()
        local scale = </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = GDConfig.getInstance():getGameScale(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)
        local layerInterfaceFactory = LayerInterfaceFactory.getInstance()
        layerInterfaceFactory:init()
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance()
        local artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance()
        artificialIntelligenceInterfaceFactoryInterfaceFactory:clear()
end


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:build()
        self:init()
end


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:visit(layerInterface)
        layerInterface:setVisible(true)
        self.layerManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder:append(layerInterface)
end

return GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder

</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>
</xsl:stylesheet>
