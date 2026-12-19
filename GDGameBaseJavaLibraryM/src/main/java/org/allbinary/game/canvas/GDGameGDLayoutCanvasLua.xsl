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
-- package org.allbinary.game.canvas

local GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = {}
package.loaded["org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas"] = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas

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

local CommandListener = java_lazy("javax.microedition.lcdui.CommandListener")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDGameStaticInitializerFactory = java_lazy("org.allbinary.game.init.GDGameStaticInitializerFactory")
local GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = java_lazy("org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder")
local AccelerometerSensorFactory = java_lazy("org.allbinary.input.accelerometer.AccelerometerSensorFactory")
local AllBinaryOrientationSensor = java_lazy("org.allbinary.input.gyro.AllBinaryOrientationSensor")
local GyroSensorFactory = java_lazy("org.allbinary.input.gyro.GyroSensorFactory")
local GDGameSoundsFactory = java_lazy("org.allbinary.media.audio.GDGameSoundsFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = java_lazy("org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GameInfo = java_lazy("org.allbinary.game.GameInfo")
local GameTypeFactory = java_lazy("org.allbinary.game.GameTypeFactory")
local IntermissionFactory = java_lazy("org.allbinary.game.IntermissionFactory")
local FullScreenUtil = java_lazy("org.allbinary.canvas.FullScreenUtil")
local DebugFactory = java_lazy("org.allbinary.debug.DebugFactory")
local NoDebug = java_lazy("org.allbinary.debug.NoDebug")
local GDGameCommandFactory = java_lazy("org.allbinary.game.GDGameCommandFactory")
local OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer = java_lazy("org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer")
local GameSpeed = java_lazy("org.allbinary.game.configuration.GameSpeed")
local ChangedGameFeatureListener = java_lazy("org.allbinary.game.configuration.event.ChangedGameFeatureListener")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GameFeature = java_lazy("org.allbinary.game.configuration.feature.GameFeature")
local GameFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GameFeatureFactory")
local AllBinaryGameCanvas = java_lazy("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local CombatGameCanvas = require("org.allbinary.game.combat.canvas.CombatGameCanvas")
local GameCommandsFactory = java_lazy("org.allbinary.game.commands.GameCommandsFactory")
local BaseMenuBehavior = java_lazy("org.allbinary.game.displayable.canvas.BaseMenuBehavior")
local GamePerformanceInitUpdatePaintable = java_lazy("org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable")
local StartIntermissionPaintable = java_lazy("org.allbinary.game.displayable.canvas.StartIntermissionPaintable")
local GroupFactory = java_lazy("org.allbinary.game.identification.GroupFactory")
local PlayerGameInput = java_lazy("org.allbinary.game.input.PlayerGameInput")
local DownKeyEventHandler = java_lazy("org.allbinary.game.input.event.DownKeyEventHandler")
local UpKeyEventHandler = java_lazy("org.allbinary.game.input.event.UpKeyEventHandler")
local OptimizedGameInputLayerProcessorForCollidableLayer = java_lazy("org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local PaintableLayerComposite = java_lazy("org.allbinary.game.layer.PaintableLayerComposite")
local PlayerGameInputGameLayer = java_lazy("org.allbinary.game.layer.PlayerGameInputGameLayer")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDGeographicMap = java_lazy("org.allbinary.game.map.GDGeographicMap")
local GDResources = java_lazy("org.allbinary.game.gd.resource.GDResources")
local GDLazyResources = java_lazy("org.allbinary.game.gd.resource.GDLazyResources")
local BasicHighScoresFactory = java_lazy("org.allbinary.game.score.BasicHighScoresFactory")
local NoHighScoresFactory = java_lazy("org.allbinary.game.score.NoHighScoresFactory")
local GameState = java_lazy("org.allbinary.game.state.GameState")
local OptimizedTickableLayerProcessor = java_lazy("org.allbinary.game.tick.OptimizedTickableLayerProcessor")
local ProgressCanvas = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvas")
local ProgressCanvasFactory = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MyCommandsFactory = java_lazy("org.allbinary.graphics.displayable.command.MyCommandsFactory")
local MusicManagerFactory = java_lazy("org.allbinary.media.audio.music.MusicManagerFactory")
local GameNotificationEventHandler = java_lazy("org.allbinary.game.layer.hud.event.GameNotificationEventHandler")
local CurrentDisplayableFactory = java_lazy("org.allbinary.graphics.opengles.CurrentDisplayableFactory")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local NullPaintable = java_lazy("org.allbinary.graphics.paint.NullPaintable")
local InitUpdatePaintable = java_lazy("org.allbinary.graphics.paint.InitUpdatePaintable")
local NullInitUpdatePaintable = java_lazy("org.allbinary.graphics.paint.NullInitUpdatePaintable")
local Paintable = java_lazy("org.allbinary.graphics.paint.Paintable")
local PaintableInterface = java_lazy("org.allbinary.graphics.paint.PaintableInterface")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local LayerManagerEventHandler = java_lazy("org.allbinary.layer.event.LayerManagerEventHandler")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local AllBinaryVibration = java_lazy("org.allbinary.media.AllBinaryVibration")
local AllBinaryMediaManager = java_lazy("org.allbinary.media.audio.AllBinaryMediaManager")
local GameProcessor = java_lazy("org.allbinary.game.displayable.canvas.GameProcessor")
local InitGameProcessor = java_lazy("org.allbinary.game.displayable.canvas.InitGameProcessor")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory = java_lazy("org.allbinary.media.audio.</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory")
local PlayerQueue = java_lazy("org.allbinary.media.audio.PlayerQueue")
local PrimaryPlayerQueueFactory = java_lazy("org.allbinary.media.audio.PrimaryPlayerQueueFactory")
local SecondaryPlayerQueueFactory = java_lazy("org.allbinary.media.audio.SecondaryPlayerQueueFactory")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local MusicManager = java_lazy("org.allbinary.media.audio.music.MusicManager")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local BasicGeographicMapUtil = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil")
local GeographicMapCompositeInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth &gt; 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
end

local java_super_found = setmetatable({}, {__mode = "k"})
local function java_super(class, name, count)
    local byName = java_super_found[class]
    local byCount = byName and byName[name]
    local found = byCount and byCount[count]
    if found ~= nil then return found end
    local mangled = name .. "_j" .. count
    local current = class
    while type(current) == "table" do
        local method = rawget(current, mangled)
        if method == nil then
            method = rawget(current, name)
            if method ~= nil and method == rawget(current, name .. "__jdispatcher") then method = nil end
        end
        if method ~= nil then found = method break end
        local parent = getmetatable(current)
        local index = parent and parent.__index
        if index == current then index = nil end
        current = index
    end
    if found == nil then return class[name] end
    if byName == nil then byName = {} java_super_found[class] = byName end
    if byCount == nil then byCount = {} byName[name] = byCount end
    byCount[count] = found
    return found
end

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

-- class table GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas is declared before the requires
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.__index = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.className = "GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas"
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.javaClassName = "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas"
setmetatable(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, {__index = CombatGameCanvas})

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:_init_fields()
    self.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = SmallBasicColorCacheFactory.getInstance()
    self.imageCache_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = ImageCacheFactory.getInstance()
    self.GD_LAYOUT_COLOR_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = "GDLayout</xsl:text><xsl:value-of select="$index+1"/><xsl:text>Color"
    self.WAIT_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GameSpeed.getInstance():getDelay()
    self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = 4
    self.gdResources_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GDResources.getInstance()
    self.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GDNodeStatsFactory.getInstance()
    self.stringBuilder_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = StringMaker.new()
    self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = SpecialAnimation.getInstance()
    self.tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = NullPaintable.getInstance()
    self.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GDGameInputProcessor.new()
    self.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = DownKeyEventHandler.getInstance()
    self.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = UpKeyEventHandler.getInstance()
    self.smallIntegerSingletonFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = SmallIntegerSingletonFactory.getInstance()
    if self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas == nil then self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = nil end
    if self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas == nil then self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = nil end
    self.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = InitGameProcessor.new(self)
    self.gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GamePerformanceInitUpdatePaintable.new()
    self.gyroOrientationSensor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GyroSensorFactory.getInstance()
    self.accelerometerOrientationSensor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = AccelerometerSensorFactory.getInstance()
    self.playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = TimeDelayHelper.new(2000)
    self.primaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = PrimaryPlayerQueueFactory.getInstance()
    self.secondaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = SecondaryPlayerQueueFactory.getInstance()
    self.features_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = Features.getInstance()
    self.soundGameFeature_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GameFeatureFactory.getInstance().SOUND
end


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas._jinit(self, abeClientInformation, commandListener, allBinaryGameLayerManager)
    java_super_init(CombatGameCanvas, self, commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), GDGameStaticInitializerFactory.new(), false)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas._init_fields(self)
        -- super(...) made self above
        self.gdResources_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.currentLayoutRequiredTotal = 0
        self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = abeClientInformation
        self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = MusicManagerFactory.createMusicManager(</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.getInstance().soundList)
        self:cleanupGame()
        LayerManagerEventHandler.getInstance():addListener(GroupLayerManagerListener.getInstance())
        local backgroundBasicColor = self.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getAndOrCreate(self.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getARGB(255, </xsl:text><xsl:value-of select="r"/><xsl:text>, </xsl:text><xsl:value-of select="v"/><xsl:text>, </xsl:text><xsl:value-of select="b"/><xsl:text>))
        local foregroundBasicColor = self.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getAndOrCreate(self.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue))
        self.gameLayerManager:setBackgroundBasicColor(backgroundBasicColor)
        self.gameLayerManager:setForegroundBasicColor(foregroundBasicColor)
    return self
end

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.new(...)
    local self = setmetatable({}, GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas._jinit(self, ...)
    return self
end


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getInGameMenuBehavior()
        return BaseMenuBehavior.getInstance()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "getInGameMenuBehavior", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:setProcessGameProcessorInit()
        if ProgressCanvasFactory.getInstance():isInGame() then
            self:setProcessGameProcessor(GameProcessor.new(self))
            if rawequal(self:getMainStateProcessor(), self.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas) then
                if rawequal(self:getGameState(), self.gameStateFactory.PLAYING_GAME_STATE) then
                    self:setMainStateProcessor(self:getProcessGameProcessor())
                end
            end
        else
            self:setProcessGameProcessor(self.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
        end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "setProcessGameProcessorInit", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:setPlayingGameState()
        self:setWait(self.WAIT_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
        self:setGameSpecificPaintableP((function()
            local o = Paintable.new and Paintable.new() or setmetatable({}, {__index = Paintable})
            self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = </xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimation.getInstance()
            

            function o:paint(graphics)
                self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:paintXY(graphics, 0, 0)
            end
            java_overload(o, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")
            

            function o:paintThreed(graphics)
                self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:paintThreedXYZ(graphics, 0, 0, 0)
            end
            java_overload(o, "paintThreed", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")
            return o
        end)())
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "setPlayingGameState", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:open()
        java_super(CombatGameCanvas, "open", 0)(self)
        self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:open()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "open", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:close()
        java_super(CombatGameCanvas, "close", 0)(self)
        self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:close()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "close", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:initSpecialPaint()
        java_super(CombatGameCanvas, "initSpecialPaint", 0)(self)
        GameNotificationEventHandler.getInstance().enabled = false
        self:setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance())
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "initSpecialPaint", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:mediaInit()
        self.logUtil:putF(self.commonStrings.START, self, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "mediaInit", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:updateTouch()
        local gameInfo = self.gameLayerManager:getGameInfo()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "updateTouch", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:initConfigurable(abeClientInformation)
        local try_ok, try_error, try_value = pcall(function()
            local progressCanvas = ProgressCanvasFactory.getInstance()
            if ChangedGameFeatureListener.getInstance():isChanged() then
                java_super(CombatGameCanvas, "initConfigurable", 1)(self, abeClientInformation)
                AllBinaryVibration.init()
                java_super(CombatGameCanvas, "initConfigurablePortion", 1)(self, self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
                ChangedGameFeatureListener.getInstance():setChanged(false)
                if not (self:isRunning()) then
                    do return "__jreturn" end
                end
            else
                progressCanvas:addNormalPortion(4, "Skipping Configurable")
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "initConfigurable", e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "initConfigurable", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AbeClientInformationInterface")) end, "ClassOrInterfaceType:AbeClientInformationInterface")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:threadInit()
        local try_ok, try_error, try_value = pcall(function()
            local portion = 60
            java_super(CombatGameCanvas, "initApp", 1)(self, self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
            if not (self:isRunning()) then
                do return "__jreturn" end
            end
            if not (self:isInitialized()) then
                if not (self:isRunning()) then
                    do return "__jreturn" end
                end
                local progressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Main Processors")
                self:setWait(self.WAIT_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
                self:loadState()
                local list = BasicArrayListD.new()
                local features = Features.getInstance()
                local gameFeatureFactory = GameFeatureFactory.getInstance()
                if features:isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR) then
                    list:add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new())
                end
                if features:isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR) then
                    list:add(OptimizedGameInputLayerProcessorForCollidableLayer.new())
                end
                if features:isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR) then
                    list:add(OptimizedTickableLayerProcessor.new())
                end
                self.gameLayerManager:setLayerProcessorList(list)
                progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Initializing Game")
            end
            self:addPlayerGameInput(self.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getPlayerGameInput())
            self:buildGame(false)
            FullScreenUtil.getInstance():initOnRun(self, self:getCustomCommandListener())
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "_init", e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "threadInit", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:buildGame(isProgress)
        self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = </xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimation.getInstance(self, self.gameLayerManager)
        self:setPlayingGameState()
        self:loadResources(self.gameLayerManager:getGameInfo():getCurrentLevel())
        local progressCanvas = ProgressCanvasFactory.getInstance()
        local portion = 30
        if isProgress and self:isMainCanvas() then
            progressCanvas:start()
            self:getCustomCommandListener():commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        end
        PrimaryPlayerQueueFactory.getInstance():clear()
        SecondaryPlayerQueueFactory.getInstance():clear()
        if not (self:isRunning()) then
            return
        end
        progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Building Game Level")
        local layerManager = self:getLayerManager()
        GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.new(layerManager):build()
        progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Set Background")
        if not (self:isRunning()) then
            return
        end
        progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Ending Custom Build")
        if not rawequal(self.gameLayerManager:getGameInfo():getGameType(), GameTypeFactory.getInstance().BOT) then
        end
        java_super(CombatGameCanvas, "buildGame", 1)(self, self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
        self:getStartIntermissionInterface():setEnabled(true)
        self:getEndLevelIntermissionInterface():setEnabled(false)
        self:setGameState(self.gameStateFactory.PLAYING_GAME_STATE)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "buildGame", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:setGameState(gameState)
        java_super(CombatGameCanvas, "setGameState", 1)(self, gameState)
        local intermissionFactory = IntermissionFactory.getInstance()
        if rawequal(self:getGameState(), self.gameStateFactory.PLAYING_GAME_STATE) then
            self:setMainStateProcessor(self:getProcessGameProcessor())
        elseif rawequal(self:getGameState(), intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) or rawequal(self:getGameState(), intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE) or rawequal(self:getGameState(), intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) then
        else
            self:setMainStateProcessor(self:getProcessGameProcessor())
        end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "setGameState", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GameState")) end, "ClassOrInterfaceType:GameState")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:draw(graphics)
        self:clear(graphics)
        self.basicSetColorUtil:setBasicColorP(graphics, self.gameLayerManager:getForegroundBasicColor())
        self.tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:paint(graphics)
        self.gameLayerManager:paint(graphics, 0, 0)
        self.nonBotPaintable:paint(graphics)
        self.gameSpecificPaintable:paint(graphics)
        self.touchPaintable:paint(graphics)
        self.screenCapture:saveFrame()
        self:getTouchPaintableP():paint(graphics)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "draw", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:processGame()
        if self.playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:isTimeTNT() then
            if self.features_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:isFeature(self.soundGameFeature_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas) then
            end
        end
        java_super(CombatGameCanvas, "processGame", 0)(self)
        self.gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:update()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "processGame", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:processPlayingGame()
        self.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:reset()
        self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:process()
        self.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:process(self.gameLayerManager, self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
        java_super(CombatGameCanvas, "processPlayingGame", 0)(self)
        self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:process()
        self.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:log(self.stringBuilder_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, self)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "processPlayingGame", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:nextSong(nextSongSound, leftVolume, rightVolume)
        self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:nextSong(nextSongSound, leftVolume, rightVolume)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "nextSong", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Sound")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Sound,INT:,INT:")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:endGameThread()
        java_super(CombatGameCanvas, "endGameThread", 0)(self)
        self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:stop()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "endGameThread", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:addCommands()
        local gdGameCommandFactory = GDGameCommandFactory.getInstance()
        local gameCommandsFactory = GameCommandsFactory.getInstance()
        local myCommandsFactory = MyCommandsFactory.getInstance()
        if not rawequal(DebugFactory.getInstance(), NoDebug.getInstance()) then
            self:addCommand(gameCommandsFactory.START_TRACE)
        end
        self:addCommand(gameCommandsFactory.RESTART_COMMAND)
        self:addCommand(myCommandsFactory.PAUSE_COMMAND)
        self:addCommand(gameCommandsFactory.QUIT_COMMAND)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "addCommands", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:handleRawKey(keyCode, deviceId, repeated)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "handleRawKey", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "boolean" end, "INT:,INT:,BOOLEAN:")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:addKeyInputListener(playerGameInput)
        java_super(CombatGameCanvas, "addKeyInputListener", 1)(self, playerGameInput)
        self.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getInstanceForPlayer(playerGameInput:getPlayerInputId()):addListenerSingleThreaded(playerGameInput)
        self.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getInstanceForPlayer(playerGameInput:getPlayerInputId()):addListenerSingleThreaded(playerGameInput)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "addKeyInputListener", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PlayerGameInput")) end, "ClassOrInterfaceType:PlayerGameInput")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:removeAllGameKeyInputListenersOnBuild()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "removeAllGameKeyInputListenersOnBuild", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:removeKeyInputListener(playerGameInput)
        java_super(CombatGameCanvas, "removeKeyInputListener", 1)(self, playerGameInput)
        self.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:removeListener(playerGameInput)
        self.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:removeListener(playerGameInput)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "removeKeyInputListener", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PlayerGameInput")) end, "ClassOrInterfaceType:PlayerGameInput")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:setRunning(running)
        java_super(CombatGameCanvas, "setRunning", 1)(self, running)
        local try_ok, try_error, try_value = pcall(function()
            local features = Features.getInstance()
            if (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL) or J2MEUtil.isHTML()) and not (running) then
                local currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory:clearRunnable()
                self:end_()
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
        end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "setRunning", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:end2()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "end2", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:end_()
        local try_ok, try_error, try_value = pcall(function()
            java_super(CombatGameCanvas, "end_", 0)(self)
            self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:stop()
            self:cleanupManager()
            self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:reset()
            GDGameGlobals.getInstance():reset()
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.END)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.END, e)
        end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "end_", 0, nil, "")

return GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas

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
-- package org.allbinary.game.canvas

local GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = {}
package.loaded["org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas"] = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas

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

local CommandListener = java_lazy("javax.microedition.lcdui.CommandListener")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDGameStaticInitializerFactory = java_lazy("org.allbinary.game.init.GDGameStaticInitializerFactory")
local GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder = java_lazy("org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder")
local AccelerometerSensorFactory = java_lazy("org.allbinary.input.accelerometer.AccelerometerSensorFactory")
local AllBinaryOrientationSensor = java_lazy("org.allbinary.input.gyro.AllBinaryOrientationSensor")
local GyroSensorFactory = java_lazy("org.allbinary.input.gyro.GyroSensorFactory")
local GDGameSoundsFactory = java_lazy("org.allbinary.media.audio.GDGameSoundsFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = java_lazy("org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GameInfo = java_lazy("org.allbinary.game.GameInfo")
local GameTypeFactory = java_lazy("org.allbinary.game.GameTypeFactory")
local IntermissionFactory = java_lazy("org.allbinary.game.IntermissionFactory")
local FullScreenUtil = java_lazy("org.allbinary.canvas.FullScreenUtil")
local DebugFactory = java_lazy("org.allbinary.debug.DebugFactory")
local NoDebug = java_lazy("org.allbinary.debug.NoDebug")
local GDGameCommandFactory = java_lazy("org.allbinary.game.GDGameCommandFactory")
local OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer = java_lazy("org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer")
local GameSpeed = java_lazy("org.allbinary.game.configuration.GameSpeed")
local ChangedGameFeatureListener = java_lazy("org.allbinary.game.configuration.event.ChangedGameFeatureListener")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GameFeature = java_lazy("org.allbinary.game.configuration.feature.GameFeature")
local GameFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GameFeatureFactory")
local AllBinaryGameCanvas = java_lazy("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local CombatGameCanvas = require("org.allbinary.game.combat.canvas.CombatGameCanvas")
local GameCommandsFactory = java_lazy("org.allbinary.game.commands.GameCommandsFactory")
local BaseMenuBehavior = java_lazy("org.allbinary.game.displayable.canvas.BaseMenuBehavior")
local GamePerformanceInitUpdatePaintable = java_lazy("org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable")
local StartIntermissionPaintable = java_lazy("org.allbinary.game.displayable.canvas.StartIntermissionPaintable")
local GroupFactory = java_lazy("org.allbinary.game.identification.GroupFactory")
local PlayerGameInput = java_lazy("org.allbinary.game.input.PlayerGameInput")
local DownKeyEventHandler = java_lazy("org.allbinary.game.input.event.DownKeyEventHandler")
local UpKeyEventHandler = java_lazy("org.allbinary.game.input.event.UpKeyEventHandler")
local OptimizedGameInputLayerProcessorForCollidableLayer = java_lazy("org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local PaintableLayerComposite = java_lazy("org.allbinary.game.layer.PaintableLayerComposite")
local PlayerGameInputGameLayer = java_lazy("org.allbinary.game.layer.PlayerGameInputGameLayer")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDGeographicMap = java_lazy("org.allbinary.game.map.GDGeographicMap")
local GDResources = java_lazy("org.allbinary.game.gd.resource.GDResources")
local GDLazyResources = java_lazy("org.allbinary.game.gd.resource.GDLazyResources")
local BasicHighScoresFactory = java_lazy("org.allbinary.game.score.BasicHighScoresFactory")
local NoHighScoresFactory = java_lazy("org.allbinary.game.score.NoHighScoresFactory")
local GameState = java_lazy("org.allbinary.game.state.GameState")
local OptimizedTickableLayerProcessor = java_lazy("org.allbinary.game.tick.OptimizedTickableLayerProcessor")
local ProgressCanvas = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvas")
local ProgressCanvasFactory = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MyCommandsFactory = java_lazy("org.allbinary.graphics.displayable.command.MyCommandsFactory")
local MusicManagerFactory = java_lazy("org.allbinary.media.audio.music.MusicManagerFactory")
local GameNotificationEventHandler = java_lazy("org.allbinary.game.layer.hud.event.GameNotificationEventHandler")
local CurrentDisplayableFactory = java_lazy("org.allbinary.graphics.opengles.CurrentDisplayableFactory")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local NullPaintable = java_lazy("org.allbinary.graphics.paint.NullPaintable")
local InitUpdatePaintable = java_lazy("org.allbinary.graphics.paint.InitUpdatePaintable")
local NullInitUpdatePaintable = java_lazy("org.allbinary.graphics.paint.NullInitUpdatePaintable")
local Paintable = java_lazy("org.allbinary.graphics.paint.Paintable")
local PaintableInterface = java_lazy("org.allbinary.graphics.paint.PaintableInterface")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local LayerManagerEventHandler = java_lazy("org.allbinary.layer.event.LayerManagerEventHandler")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local AllBinaryVibration = java_lazy("org.allbinary.media.AllBinaryVibration")
local AllBinaryMediaManager = java_lazy("org.allbinary.media.audio.AllBinaryMediaManager")
local GameProcessor = java_lazy("org.allbinary.game.displayable.canvas.GameProcessor")
local InitGameProcessor = java_lazy("org.allbinary.game.displayable.canvas.InitGameProcessor")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil = java_lazy("org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil")
local </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory = java_lazy("org.allbinary.media.audio.</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory")
local PlayerQueue = java_lazy("org.allbinary.media.audio.PlayerQueue")
local PrimaryPlayerQueueFactory = java_lazy("org.allbinary.media.audio.PrimaryPlayerQueueFactory")
local SecondaryPlayerQueueFactory = java_lazy("org.allbinary.media.audio.SecondaryPlayerQueueFactory")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local MusicManager = java_lazy("org.allbinary.media.audio.music.MusicManager")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local BasicGeographicMapUtil = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil")
local GeographicMapCompositeInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth &gt; 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
end

local java_super_found = setmetatable({}, {__mode = "k"})
local function java_super(class, name, count)
    local byName = java_super_found[class]
    local byCount = byName and byName[name]
    local found = byCount and byCount[count]
    if found ~= nil then return found end
    local mangled = name .. "_j" .. count
    local current = class
    while type(current) == "table" do
        local method = rawget(current, mangled)
        if method == nil then
            method = rawget(current, name)
            if method ~= nil and method == rawget(current, name .. "__jdispatcher") then method = nil end
        end
        if method ~= nil then found = method break end
        local parent = getmetatable(current)
        local index = parent and parent.__index
        if index == current then index = nil end
        current = index
    end
    if found == nil then return class[name] end
    if byName == nil then byName = {} java_super_found[class] = byName end
    if byCount == nil then byCount = {} byName[name] = byCount end
    byCount[count] = found
    return found
end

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

-- class table GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas is declared before the requires
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.__index = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.className = "GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas"
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.javaClassName = "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas"
setmetatable(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, {__index = CombatGameCanvas})

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:_init_fields()
    self.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = SmallBasicColorCacheFactory.getInstance()
    self.imageCache_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = ImageCacheFactory.getInstance()
    self.GD_LAYOUT_COLOR_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = "GDLayout</xsl:text><xsl:value-of select="$index+1"/><xsl:text>Color"
    self.WAIT_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GameSpeed.getInstance():getDelay()
    self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = 4
    self.gdResources_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GDResources.getInstance()
    self.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GDNodeStatsFactory.getInstance()
    self.stringBuilder_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = StringMaker.new()
    self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = SpecialAnimation.getInstance()
    self.tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = NullPaintable.getInstance()
    self.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GDGameInputProcessor.new()
    self.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = DownKeyEventHandler.getInstance()
    self.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = UpKeyEventHandler.getInstance()
    self.smallIntegerSingletonFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = SmallIntegerSingletonFactory.getInstance()
    if self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas == nil then self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = nil end
    if self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas == nil then self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = nil end
    self.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = InitGameProcessor.new(self)
    self.gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GamePerformanceInitUpdatePaintable.new()
    self.gyroOrientationSensor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GyroSensorFactory.getInstance()
    self.accelerometerOrientationSensor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = AccelerometerSensorFactory.getInstance()
    self.playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = TimeDelayHelper.new(2000)
    self.primaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = PrimaryPlayerQueueFactory.getInstance()
    self.secondaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = SecondaryPlayerQueueFactory.getInstance()
    self.features_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = Features.getInstance()
    self.soundGameFeature_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = GameFeatureFactory.getInstance().SOUND
end


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas._jinit(self, abeClientInformation, commandListener, allBinaryGameLayerManager)
    java_super_init(CombatGameCanvas, self, commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), GDGameStaticInitializerFactory.new(), false)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas._init_fields(self)
        -- super(...) made self above
        self.imageCache_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:initProgress()
        local resourceStringArray = self.gdResources_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.resourceStringArray
        self.gdResources_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.currentLayoutRequiredTotal = (resourceStringArray.n or #resourceStringArray)
        self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = abeClientInformation
        self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = MusicManagerFactory.createMusicManager(</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.getInstance().soundList)
        self:cleanupGame()
        LayerManagerEventHandler.getInstance():addListener(GroupLayerManagerListener.getInstance())
        local backgroundBasicColor = self.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getAndOrCreate(self.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getARGB(255, </xsl:text><xsl:value-of select="r"/><xsl:text>, </xsl:text><xsl:value-of select="v"/><xsl:text>, </xsl:text><xsl:value-of select="b"/><xsl:text>))
        local foregroundBasicColor = self.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getAndOrCreate(self.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue))
        self.gameLayerManager:setBackgroundBasicColor(backgroundBasicColor)
        self.gameLayerManager:setForegroundBasicColor(foregroundBasicColor)
    return self
end

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.new(...)
    local self = setmetatable({}, GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas._jinit(self, ...)
    return self
end


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getInGameMenuBehavior()
        return BaseMenuBehavior.getInstance()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "getInGameMenuBehavior", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:setProcessGameProcessorInit()
        if ProgressCanvasFactory.getInstance():isInGame() then
            self:setProcessGameProcessor(GameProcessor.new(self))
            if rawequal(self:getMainStateProcessor(), self.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas) then
                if rawequal(self:getGameState(), self.gameStateFactory.PLAYING_GAME_STATE) then
                    self:setMainStateProcessor(self:getProcessGameProcessor())
                end
            end
        else
            self:setProcessGameProcessor(self.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
        end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "setProcessGameProcessorInit", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:setPlayingGameState()
        self:setWait(self.WAIT_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
        self:setGameSpecificPaintableP((function()
            local o = Paintable.new and Paintable.new() or setmetatable({}, {__index = Paintable})
            self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = </xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimation.getInstance()
            

            function o:paint(graphics)
                self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:paintXY(graphics, 0, 0)
            end
            java_overload(o, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")
            

            function o:paintThreed(graphics)
                self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:paintThreedXYZ(graphics, 0, 0, 0)
            end
            java_overload(o, "paintThreed", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")
            return o
        end)())
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "setPlayingGameState", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:open()
        java_super(CombatGameCanvas, "open", 0)(self)
        self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:open()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "open", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:close()
        java_super(CombatGameCanvas, "close", 0)(self)
        self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:close()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "close", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:initSpecialPaint()
        java_super(CombatGameCanvas, "initSpecialPaint", 0)(self)
        GameNotificationEventHandler.getInstance().enabled = false
        self:setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance())
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "initSpecialPaint", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:mediaInit()
        self.logUtil:putF(self.commonStrings.START, self, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "mediaInit", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:updateTouch()
        local gameInfo = self.gameLayerManager:getGameInfo()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "updateTouch", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:initConfigurable(abeClientInformation)
        local try_ok, try_error, try_value = pcall(function()
            local progressCanvas = ProgressCanvasFactory.getInstance()
            if ChangedGameFeatureListener.getInstance():isChanged() then
                java_super(CombatGameCanvas, "initConfigurable", 1)(self, abeClientInformation)
                AllBinaryVibration.init()
                java_super(CombatGameCanvas, "initConfigurablePortion", 1)(self, self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
                ChangedGameFeatureListener.getInstance():setChanged(false)
                if not (self:isRunning()) then
                    do return "__jreturn" end
                end
            else
                progressCanvas:addNormalPortion(4, "Skipping Configurable")
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "initConfigurable", e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "initConfigurable", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AbeClientInformationInterface")) end, "ClassOrInterfaceType:AbeClientInformationInterface")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:threadInit()
        local try_ok, try_error, try_value = pcall(function()
            local portion = 60
            java_super(CombatGameCanvas, "initApp", 1)(self, self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
            if not (self:isRunning()) then
                do return "__jreturn" end
            end
            if not (self:isInitialized()) then
                if not (self:isRunning()) then
                    do return "__jreturn" end
                end
                local progressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Main Processors")
                self:setWait(self.WAIT_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
                self:loadState()
                local list = BasicArrayListD.new()
                local features = Features.getInstance()
                local gameFeatureFactory = GameFeatureFactory.getInstance()
                if features:isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR) then
                    list:add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new())
                end
                if features:isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR) then
                    list:add(OptimizedGameInputLayerProcessorForCollidableLayer.new())
                end
                if features:isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR) then
                    list:add(OptimizedTickableLayerProcessor.new())
                end
                self.gameLayerManager:setLayerProcessorList(list)
                progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Initializing Game")
            end
            self:addPlayerGameInput(self.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getPlayerGameInput())
            self:buildGame(false)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "_init", e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "threadInit", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:buildGame(isProgress)
        self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = </xsl:text><xsl:value-of select="$gd"/><xsl:text>SpecialAnimation.getInstance(self, self.gameLayerManager)
        self:setPlayingGameState()
        self:loadResources(self.gameLayerManager:getGameInfo():getCurrentLevel())
        local progressCanvas = ProgressCanvasFactory.getInstance()
        local portion = 30
        if isProgress and self:isMainCanvas() then
            progressCanvas:start()
            self:getCustomCommandListener():commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        end
        PrimaryPlayerQueueFactory.getInstance():clear()
        SecondaryPlayerQueueFactory.getInstance():clear()
        if not (self:isRunning()) then
            return
        end
        progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Building Game Level")
        local layerManager = self:getLayerManager()
        GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>LevelBuilder.new(layerManager):build()
        progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Set Background")
        if not (self:isRunning()) then
            return
        end
        progressCanvas:addNormalPortion(self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "Ending Custom Build")
        if not rawequal(self.gameLayerManager:getGameInfo():getGameType(), GameTypeFactory.getInstance().BOT) then
        end
        java_super(CombatGameCanvas, "buildGame", 1)(self, self.portion_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
        self:getStartIntermissionInterface():setEnabled(true)
        self:getEndLevelIntermissionInterface():setEnabled(false)
        self:setGameState(self.gameStateFactory.PLAYING_GAME_STATE)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "buildGame", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:setGameState(gameState)
        java_super(CombatGameCanvas, "setGameState", 1)(self, gameState)
        local intermissionFactory = IntermissionFactory.getInstance()
        if rawequal(self:getGameState(), self.gameStateFactory.PLAYING_GAME_STATE) then
            self:setMainStateProcessor(self:getProcessGameProcessor())
        elseif rawequal(self:getGameState(), intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) or rawequal(self:getGameState(), intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE) or rawequal(self:getGameState(), intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) then
        else
            self:setMainStateProcessor(self:getProcessGameProcessor())
        end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "setGameState", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GameState")) end, "ClassOrInterfaceType:GameState")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:draw(graphics)
        self:clear(graphics)
        self.basicSetColorUtil:setBasicColorP(graphics, self.gameLayerManager:getForegroundBasicColor())
        self.tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:paint(graphics)
        self.gameLayerManager:paint(graphics, 0, 0)
        self.nonBotPaintable:paint(graphics)
        self.gameSpecificPaintable:paint(graphics)
        self.touchPaintable:paint(graphics)
        self.screenCapture:saveFrame()
        self:getTouchPaintableP():paint(graphics)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "draw", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:processGame()
        if self.playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:isTimeTNT() then
            if self.features_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:isFeature(self.soundGameFeature_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas) then
            end
        end
        java_super(CombatGameCanvas, "processGame", 0)(self)
        self.gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:update()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "processGame", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:processPlayingGame()
        self.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:reset()
        self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:process()
        self.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:process(self.gameLayerManager, self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas)
        java_super(CombatGameCanvas, "processPlayingGame", 0)(self)
        self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:process()
        self.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:log(self.stringBuilder_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, self)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "processPlayingGame", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:nextSong(nextSongSound, leftVolume, rightVolume)
        self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:nextSong(nextSongSound, leftVolume, rightVolume)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "nextSong", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Sound")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Sound,INT:,INT:")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:endGameThread()
        java_super(CombatGameCanvas, "endGameThread", 0)(self)
        self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:stop()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "endGameThread", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:addCommands()
        local gdGameCommandFactory = GDGameCommandFactory.getInstance()
        local gameCommandsFactory = GameCommandsFactory.getInstance()
        local myCommandsFactory = MyCommandsFactory.getInstance()
        if not rawequal(DebugFactory.getInstance(), NoDebug.getInstance()) then
            self:addCommand(gameCommandsFactory.START_TRACE)
        end
        self:addCommand(gameCommandsFactory.RESTART_COMMAND)
        self:addCommand(myCommandsFactory.PAUSE_COMMAND)
        self:addCommand(gameCommandsFactory.QUIT_COMMAND)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "addCommands", 0, nil, "")


-- throws Exception
function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:handleRawKey(keyCode, deviceId, repeated)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "handleRawKey", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "boolean" end, "INT:,INT:,BOOLEAN:")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:addKeyInputListener(playerGameInput)
        java_super(CombatGameCanvas, "addKeyInputListener", 1)(self, playerGameInput)
        self.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getInstanceForPlayer(playerGameInput:getPlayerInputId()):addListenerSingleThreaded(playerGameInput)
        self.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:getInstanceForPlayer(playerGameInput:getPlayerInputId()):addListenerSingleThreaded(playerGameInput)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "addKeyInputListener", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PlayerGameInput")) end, "ClassOrInterfaceType:PlayerGameInput")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:removeKeyInputListener(playerGameInput)
        java_super(CombatGameCanvas, "removeKeyInputListener", 1)(self, playerGameInput)
        self.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:removeListener(playerGameInput)
        self.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:removeListener(playerGameInput)
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "removeKeyInputListener", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PlayerGameInput")) end, "ClassOrInterfaceType:PlayerGameInput")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:setRunning(running)
        java_super(CombatGameCanvas, "setRunning", 1)(self, running)
        local try_ok, try_error, try_value = pcall(function()
            local features = Features.getInstance()
            if (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL) or J2MEUtil.isHTML()) and not (running) then
                local currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory:clearRunnable()
                self:end_()
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
        end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "setRunning", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:end2()
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "end2", 0, nil, "")


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:end_()
        local try_ok, try_error, try_value = pcall(function()
            java_super(CombatGameCanvas, "end_", 0)(self)
            self.musicManager_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:stop()
            self:cleanupManager()
            self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas:reset()
            GDGameGlobals.getInstance():reset()
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.END)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.END, e)
        end
end
java_overload(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas, "end_", 0, nil, "")

return GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas

</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>
</xsl:stylesheet>
