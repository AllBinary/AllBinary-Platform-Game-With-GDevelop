<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>--objectsGroupsAsString=,,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action

local GD0ExternalAction0GDNodes = {}
package.loaded["org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes"] = GD0ExternalAction0GDNodes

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local GD0LayoutUtil = java_lazy("org.allbinary.game.canvas.GD0LayoutUtil")
local GD0GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD0GDObjectsFactory")
local GD0SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationGDResources")
local GD0SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationGlobals")
local GD0SpecialAnimationImageResources = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationImageResources")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local GDGameSoftwareInfo = java_lazy("org.allbinary.game.canvas.GDGameSoftwareInfo")
local GDGlobalsGDObjectsFactory = java_lazy("org.allbinary.game.canvas.GDGlobalsGDObjectsFactory")
local GDGlobalsGDResources = java_lazy("org.allbinary.game.canvas.GDGlobalsGDResources")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRectOnlyPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing")
local GDPrimitiveDrawingLinesOnly = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local GDObjectFactory = java_lazy("org.allbinary.game.layout.GDObjectFactory")
local PathFindingBehavior = java_lazy("org.allbinary.game.layer.behavior.PathFindingBehavior")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local PlayerComposite = java_lazy("org.allbinary.media.audio.PlayerComposite")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local PathFindingThreadPool = java_lazy("org.allbinary.thread.PathFindingThreadPool")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local CommonPhoneStrings = java_lazy("org.allbinary.string.CommonPhoneStrings")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")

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

--LayoutExternalAction name=Phase1
-- class table GD0ExternalAction0GDNodes is declared before the requires
GD0ExternalAction0GDNodes.__index = GD0ExternalAction0GDNodes
GD0ExternalAction0GDNodes.className = "GD0ExternalAction0GDNodes"
GD0ExternalAction0GDNodes.javaClassName = "org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes"

function GD0ExternalAction0GDNodes:_init_fields()
    self.stringUtil_pGD0ExternalAction0GDNodes = StringUtil.getInstance()
    self.EMPTY_STRING_pGD0ExternalAction0GDNodes = self.stringUtil_pGD0ExternalAction0GDNodes.EMPTY_STRING
    self.nullUtil_pGD0ExternalAction0GDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD0ExternalAction0GDNodes = ArrayUtil.getInstance()
    self.basicColorUtil_pGD0ExternalAction0GDNodes = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD0ExternalAction0GDNodes = SmallBasicColorCacheFactory.getInstance()
    self.pointFactory_pGD0ExternalAction0GDNodes = PointFactory.getInstance()
    self.gameTickTimeDelayHelper_pGD0ExternalAction0GDNodes = GameTickTimeDelayHelperFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD0ExternalAction0GDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD0ExternalAction0GDNodes = SmallIntegerSingletonFactory.getInstance()
    self.gameGlobalsFactory_pGD0ExternalAction0GDNodes = GameGlobalsFactory.getInstance()
    self.gdBehaviorUtil_pGD0ExternalAction0GDNodes = GDBehaviorUtil.getInstance()
    self.gdUtil_pGD0ExternalAction0GDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD0ExternalAction0GDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD0ExternalAction0GDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD0ExternalAction0GDNodes = GD0SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD0ExternalAction0GDNodes = GD0GDObjectsFactory.getInstance()
    self.imageResources_pGD0ExternalAction0GDNodes = GD0SpecialAnimationImageResources.getInstance()
    self.resources_pGD0ExternalAction0GDNodes = GD0SpecialAnimationGDResources.getInstance()
    self.abeClientInformation_pGD0ExternalAction0GDNodes = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
    self.scale_pGD0ExternalAction0GDNodes = GD0LayoutUtil.getInstance().scale
    self.halfScale_pGD0ExternalAction0GDNodes = (self.scale_pGD0ExternalAction0GDNodes) / 2.0
    self.scaleTouchButtons_pGD0ExternalAction0GDNodes = 1.0
end

function GD0ExternalAction0GDNodes._jinit(self)
    GD0ExternalAction0GDNodes._init_fields(self)
    return self
end

function GD0ExternalAction0GDNodes.new()
    return GD0ExternalAction0GDNodes._jinit(setmetatable({}, GD0ExternalAction0GDNodes))
end


function GD0ExternalAction0GDNodes.getInstance()
        if rawequal(GD0ExternalAction0GDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD0ExternalAction0GDNodes.instance_f = GD0ExternalAction0GDNodes.new()
        end
        return GD0ExternalAction0GDNodes.instance_f
end

GD0ExternalAction0GDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD0ExternalAction0GDNodes

</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:text>--objectsGroupsAsString=,,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action

local GD0ExternalAction1GDNodes = {}
package.loaded["org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes"] = GD0ExternalAction1GDNodes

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local GD0LayoutUtil = java_lazy("org.allbinary.game.canvas.GD0LayoutUtil")
local GD0GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD0GDObjectsFactory")
local GD0SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationGDResources")
local GD0SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationGlobals")
local GD0SpecialAnimationImageResources = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationImageResources")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local GDGameSoftwareInfo = java_lazy("org.allbinary.game.canvas.GDGameSoftwareInfo")
local GDGlobalsGDObjectsFactory = java_lazy("org.allbinary.game.canvas.GDGlobalsGDObjectsFactory")
local GDGlobalsGDResources = java_lazy("org.allbinary.game.canvas.GDGlobalsGDResources")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRectOnlyPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing")
local GDPrimitiveDrawingLinesOnly = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local GDObjectFactory = java_lazy("org.allbinary.game.layout.GDObjectFactory")
local PathFindingBehavior = java_lazy("org.allbinary.game.layer.behavior.PathFindingBehavior")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local PlayerComposite = java_lazy("org.allbinary.media.audio.PlayerComposite")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local PathFindingThreadPool = java_lazy("org.allbinary.thread.PathFindingThreadPool")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local CommonPhoneStrings = java_lazy("org.allbinary.string.CommonPhoneStrings")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")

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

--LayoutExternalAction name=Phase1
-- class table GD0ExternalAction1GDNodes is declared before the requires
GD0ExternalAction1GDNodes.__index = GD0ExternalAction1GDNodes
GD0ExternalAction1GDNodes.className = "GD0ExternalAction1GDNodes"
GD0ExternalAction1GDNodes.javaClassName = "org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes"

function GD0ExternalAction1GDNodes:_init_fields()
    self.stringUtil_pGD0ExternalAction1GDNodes = StringUtil.getInstance()
    self.EMPTY_STRING_pGD0ExternalAction1GDNodes = self.stringUtil_pGD0ExternalAction1GDNodes.EMPTY_STRING
    self.nullUtil_pGD0ExternalAction1GDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD0ExternalAction1GDNodes = ArrayUtil.getInstance()
    self.basicColorUtil_pGD0ExternalAction1GDNodes = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD0ExternalAction1GDNodes = SmallBasicColorCacheFactory.getInstance()
    self.pointFactory_pGD0ExternalAction1GDNodes = PointFactory.getInstance()
    self.gameTickTimeDelayHelper_pGD0ExternalAction1GDNodes = GameTickTimeDelayHelperFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD0ExternalAction1GDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD0ExternalAction1GDNodes = SmallIntegerSingletonFactory.getInstance()
    self.gameGlobalsFactory_pGD0ExternalAction1GDNodes = GameGlobalsFactory.getInstance()
    self.gdBehaviorUtil_pGD0ExternalAction1GDNodes = GDBehaviorUtil.getInstance()
    self.gdUtil_pGD0ExternalAction1GDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD0ExternalAction1GDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD0ExternalAction1GDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD0ExternalAction1GDNodes = GD0SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD0ExternalAction1GDNodes = GD0GDObjectsFactory.getInstance()
    self.imageResources_pGD0ExternalAction1GDNodes = GD0SpecialAnimationImageResources.getInstance()
    self.resources_pGD0ExternalAction1GDNodes = GD0SpecialAnimationGDResources.getInstance()
    self.abeClientInformation_pGD0ExternalAction1GDNodes = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
    self.scale_pGD0ExternalAction1GDNodes = GD0LayoutUtil.getInstance().scale
    self.halfScale_pGD0ExternalAction1GDNodes = (self.scale_pGD0ExternalAction1GDNodes) / 2.0
    self.scaleTouchButtons_pGD0ExternalAction1GDNodes = 1.0
end

function GD0ExternalAction1GDNodes._jinit(self)
    GD0ExternalAction1GDNodes._init_fields(self)
    return self
end

function GD0ExternalAction1GDNodes.new()
    return GD0ExternalAction1GDNodes._jinit(setmetatable({}, GD0ExternalAction1GDNodes))
end


function GD0ExternalAction1GDNodes.getInstance()
        if rawequal(GD0ExternalAction1GDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD0ExternalAction1GDNodes.instance_f = GD0ExternalAction1GDNodes.new()
        end
        return GD0ExternalAction1GDNodes.instance_f
end

GD0ExternalAction1GDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD0ExternalAction1GDNodes

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>--objectsGroupsAsString=,,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action

local GD1ExternalAction0GDNodes = {}
package.loaded["org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes"] = GD1ExternalAction0GDNodes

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local GD1LayoutUtil = java_lazy("org.allbinary.game.canvas.GD1LayoutUtil")
local GD1GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD1GDObjectsFactory")
local GD1SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationGDResources")
local GD1SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationGlobals")
local GD1SpecialAnimationImageResources = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationImageResources")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local GDGameSoftwareInfo = java_lazy("org.allbinary.game.canvas.GDGameSoftwareInfo")
local GDGlobalsGDObjectsFactory = java_lazy("org.allbinary.game.canvas.GDGlobalsGDObjectsFactory")
local GDGlobalsGDResources = java_lazy("org.allbinary.game.canvas.GDGlobalsGDResources")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRectOnlyPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing")
local GDPrimitiveDrawingLinesOnly = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local GDObjectFactory = java_lazy("org.allbinary.game.layout.GDObjectFactory")
local PathFindingBehavior = java_lazy("org.allbinary.game.layer.behavior.PathFindingBehavior")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local PlayerComposite = java_lazy("org.allbinary.media.audio.PlayerComposite")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local PathFindingThreadPool = java_lazy("org.allbinary.thread.PathFindingThreadPool")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local CommonPhoneStrings = java_lazy("org.allbinary.string.CommonPhoneStrings")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")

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

--LayoutExternalAction name=Title
-- class table GD1ExternalAction0GDNodes is declared before the requires
GD1ExternalAction0GDNodes.__index = GD1ExternalAction0GDNodes
GD1ExternalAction0GDNodes.className = "GD1ExternalAction0GDNodes"
GD1ExternalAction0GDNodes.javaClassName = "org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes"

function GD1ExternalAction0GDNodes:_init_fields()
    self.stringUtil_pGD1ExternalAction0GDNodes = StringUtil.getInstance()
    self.EMPTY_STRING_pGD1ExternalAction0GDNodes = self.stringUtil_pGD1ExternalAction0GDNodes.EMPTY_STRING
    self.nullUtil_pGD1ExternalAction0GDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD1ExternalAction0GDNodes = ArrayUtil.getInstance()
    self.basicColorUtil_pGD1ExternalAction0GDNodes = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD1ExternalAction0GDNodes = SmallBasicColorCacheFactory.getInstance()
    self.pointFactory_pGD1ExternalAction0GDNodes = PointFactory.getInstance()
    self.gameTickTimeDelayHelper_pGD1ExternalAction0GDNodes = GameTickTimeDelayHelperFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD1ExternalAction0GDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD1ExternalAction0GDNodes = SmallIntegerSingletonFactory.getInstance()
    self.gameGlobalsFactory_pGD1ExternalAction0GDNodes = GameGlobalsFactory.getInstance()
    self.gdBehaviorUtil_pGD1ExternalAction0GDNodes = GDBehaviorUtil.getInstance()
    self.gdUtil_pGD1ExternalAction0GDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD1ExternalAction0GDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD1ExternalAction0GDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD1ExternalAction0GDNodes = GD1SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD1ExternalAction0GDNodes = GD1GDObjectsFactory.getInstance()
    self.imageResources_pGD1ExternalAction0GDNodes = GD1SpecialAnimationImageResources.getInstance()
    self.resources_pGD1ExternalAction0GDNodes = GD1SpecialAnimationGDResources.getInstance()
    self.abeClientInformation_pGD1ExternalAction0GDNodes = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
    self.scale_pGD1ExternalAction0GDNodes = GD1LayoutUtil.getInstance().scale
    self.halfScale_pGD1ExternalAction0GDNodes = (self.scale_pGD1ExternalAction0GDNodes) / 2.0
    self.scaleTouchButtons_pGD1ExternalAction0GDNodes = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
end

function GD1ExternalAction0GDNodes._jinit(self)
    GD1ExternalAction0GDNodes._init_fields(self)
    return self
end

function GD1ExternalAction0GDNodes.new()
    return GD1ExternalAction0GDNodes._jinit(setmetatable({}, GD1ExternalAction0GDNodes))
end


function GD1ExternalAction0GDNodes.getInstance()
        if rawequal(GD1ExternalAction0GDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD1ExternalAction0GDNodes.instance_f = GD1ExternalAction0GDNodes.new()
        end
        return GD1ExternalAction0GDNodes.instance_f
end

GD1ExternalAction0GDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD1ExternalAction0GDNodes

</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:text>--objectsGroupsAsString=,,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action

local GD1ExternalAction1GDNodes = {}
package.loaded["org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes"] = GD1ExternalAction1GDNodes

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local GD1LayoutUtil = java_lazy("org.allbinary.game.canvas.GD1LayoutUtil")
local GD1GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD1GDObjectsFactory")
local GD1SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationGDResources")
local GD1SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationGlobals")
local GD1SpecialAnimationImageResources = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationImageResources")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local GDGameSoftwareInfo = java_lazy("org.allbinary.game.canvas.GDGameSoftwareInfo")
local GDGlobalsGDObjectsFactory = java_lazy("org.allbinary.game.canvas.GDGlobalsGDObjectsFactory")
local GDGlobalsGDResources = java_lazy("org.allbinary.game.canvas.GDGlobalsGDResources")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRectOnlyPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing")
local GDPrimitiveDrawingLinesOnly = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local GDObjectFactory = java_lazy("org.allbinary.game.layout.GDObjectFactory")
local PathFindingBehavior = java_lazy("org.allbinary.game.layer.behavior.PathFindingBehavior")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local PlayerComposite = java_lazy("org.allbinary.media.audio.PlayerComposite")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local PathFindingThreadPool = java_lazy("org.allbinary.thread.PathFindingThreadPool")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local CommonPhoneStrings = java_lazy("org.allbinary.string.CommonPhoneStrings")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")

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

--LayoutExternalAction name=Title
-- class table GD1ExternalAction1GDNodes is declared before the requires
GD1ExternalAction1GDNodes.__index = GD1ExternalAction1GDNodes
GD1ExternalAction1GDNodes.className = "GD1ExternalAction1GDNodes"
GD1ExternalAction1GDNodes.javaClassName = "org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes"

function GD1ExternalAction1GDNodes:_init_fields()
    self.stringUtil_pGD1ExternalAction1GDNodes = StringUtil.getInstance()
    self.EMPTY_STRING_pGD1ExternalAction1GDNodes = self.stringUtil_pGD1ExternalAction1GDNodes.EMPTY_STRING
    self.nullUtil_pGD1ExternalAction1GDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD1ExternalAction1GDNodes = ArrayUtil.getInstance()
    self.basicColorUtil_pGD1ExternalAction1GDNodes = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD1ExternalAction1GDNodes = SmallBasicColorCacheFactory.getInstance()
    self.pointFactory_pGD1ExternalAction1GDNodes = PointFactory.getInstance()
    self.gameTickTimeDelayHelper_pGD1ExternalAction1GDNodes = GameTickTimeDelayHelperFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD1ExternalAction1GDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD1ExternalAction1GDNodes = SmallIntegerSingletonFactory.getInstance()
    self.gameGlobalsFactory_pGD1ExternalAction1GDNodes = GameGlobalsFactory.getInstance()
    self.gdBehaviorUtil_pGD1ExternalAction1GDNodes = GDBehaviorUtil.getInstance()
    self.gdUtil_pGD1ExternalAction1GDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD1ExternalAction1GDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD1ExternalAction1GDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD1ExternalAction1GDNodes = GD1SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD1ExternalAction1GDNodes = GD1GDObjectsFactory.getInstance()
    self.imageResources_pGD1ExternalAction1GDNodes = GD1SpecialAnimationImageResources.getInstance()
    self.resources_pGD1ExternalAction1GDNodes = GD1SpecialAnimationGDResources.getInstance()
    self.abeClientInformation_pGD1ExternalAction1GDNodes = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
    self.scale_pGD1ExternalAction1GDNodes = GD1LayoutUtil.getInstance().scale
    self.halfScale_pGD1ExternalAction1GDNodes = (self.scale_pGD1ExternalAction1GDNodes) / 2.0
    self.scaleTouchButtons_pGD1ExternalAction1GDNodes = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
end

function GD1ExternalAction1GDNodes._jinit(self)
    GD1ExternalAction1GDNodes._init_fields(self)
    return self
end

function GD1ExternalAction1GDNodes.new()
    return GD1ExternalAction1GDNodes._jinit(setmetatable({}, GD1ExternalAction1GDNodes))
end


function GD1ExternalAction1GDNodes.getInstance()
        if rawequal(GD1ExternalAction1GDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD1ExternalAction1GDNodes.instance_f = GD1ExternalAction1GDNodes.new()
        end
        return GD1ExternalAction1GDNodes.instance_f
end

GD1ExternalAction1GDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD1ExternalAction1GDNodes

</xsl:text>
</xsl:template>
</xsl:stylesheet>
