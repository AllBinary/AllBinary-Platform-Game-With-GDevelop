<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>--game
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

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

local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local CustomTextAnimation = java_lazy("org.allbinary.animation.text.CustomTextAnimation")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GroupFactory = java_lazy("org.allbinary.game.identification.GroupFactory")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local DestroyOutsideBehavior = java_lazy("org.allbinary.game.layer.behavior.DestroyOutsideBehavior")
local GDBehavior = java_lazy("org.allbinary.game.layer.behavior.GDBehavior")
local SWTUtil = java_lazy("org.allbinary.game.layer.SWTUtil")
local GDGameLayerStrings = java_lazy("org.allbinary.game.layer.GDGameLayerStrings")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDNodes = java_lazy("org.allbinary.game.layout.GDNodes")
local GDNodeUtil = java_lazy("org.allbinary.game.layout.GDNodeUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local </xsl:text><xsl:value-of select="$name0"/><xsl:text>MotionGestureEventListener = java_lazy("org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name0"/><xsl:text>MotionGestureEventListener")
local GDMotionGestureEventListener = java_lazy("org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local LayerManagerEvent = java_lazy("org.allbinary.layer.event.LayerManagerEvent")
local LayerManagerEventHandler = java_lazy("org.allbinary.layer.event.LayerManagerEventHandler")
local LayerManagerEventListener = require("org.allbinary.layer.event.LayerManagerEventListener")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local EventListenerInterface = java_lazy("org.allbinary.logic.util.event.EventListenerInterface")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GDSceneGlobals = require("org.allbinary.game.canvas.GDSceneGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")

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

--LayoutGlobals name=Phase1
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, {__index = GDSceneGlobals})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = CommonStrings.getInstance()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = StringUtil.getInstance()
    self.EMPTY_STRING_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.EMPTY_STRING
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = NullUtil.getInstance()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = ArrayUtil.getInstance()
    self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GroupFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = SmallIntegerSingletonFactory.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = PointFactory.getInstance()
    self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDNodeUtil.getInstance()
    self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = TouchMotionGestureFactory.getInstance()
    self.PROCESS_RELEASE = "processReleased"
    self.highscoreSubmissionComplete = false
    self.LandscapeBasesGDNode = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.PortraitBasesGDNode = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.graphics = Graphics.new()
    self.ENEMY_OBJECT_GROUPS_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.ENEMY_OBJECT_GROUPS_NAME)
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.INVADER = "Invader"
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.SHIP = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.destroyOutsideBehavior = DestroyOutsideBehavior.new()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.INVADER1_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
    self.INVADER2_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
    self.INVADER3_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
    self.SHIP_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
    self.BACKGROUND_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>"
    self.BULLET_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>"
    self.LEFT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>"
    self.RIGHT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>"
    self.FIRE_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>"
    self.SCORETEXT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>"
    self.SCORENUM_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>"
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>"
    self.BOMB_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>"
    self.COUNT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>"
    self.BOMBTEXTNUM_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name16"/><xsl:text>"
    self.BASE_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>"
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDUtil.getInstance()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDExtensionGDNodes.getInstance()
    self.SPRITE = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.SPRITE
    self.TEXTOBJECT__TEXT = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.TEXTOBJECT__TEXT
    self.</xsl:text><xsl:value-of select="$name17"/><xsl:text> = </xsl:text><xsl:value-of select="$name18"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name19"/><xsl:text> = </xsl:text><xsl:value-of select="$name20"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name21"/><xsl:text> = </xsl:text><xsl:value-of select="$name22"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name23"/><xsl:text> = </xsl:text><xsl:value-of select="$name24"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name25"/><xsl:text> = </xsl:text><xsl:value-of select="$name26"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name27"/><xsl:text> = </xsl:text><xsl:value-of select="$name28"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name29"/><xsl:text> = </xsl:text><xsl:value-of select="$name30"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name31"/><xsl:text> = </xsl:text><xsl:value-of select="$name32"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name33"/><xsl:text> = </xsl:text><xsl:value-of select="$name34"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name35"/><xsl:text> = </xsl:text><xsl:value-of select="$name36"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name37"/><xsl:text> = </xsl:text><xsl:value-of select="$name38"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name39"/><xsl:text> = </xsl:text><xsl:value-of select="$name40"/><xsl:text>
    self.InvaderTimerTimeDelayHelper = TimeDelayHelper.new(java_int((java_div(1000 * self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:Variable(self.</xsl:text><xsl:value-of select="$name21"/><xsl:text>), self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:GlobalVariable(self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.defaultDenominator)))))
    self.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper = TimeDelayHelper.new((1000 * 15))
    self.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
    self.lastPointGDNode = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.inUseMotionEventListIndex = 0
    self.processingMotionEventListIndex = 0
    self.motionEventListOfList = {BasicArrayListD.new(), BasicArrayListD.new()}
    self.inUseScrollingMotionEventListIndex = 0
    self.processingScrollingMotionEventListIndex = 0
    self.scrollingMotionEventListOfList = {BasicArrayListD.new(), BasicArrayListD.new()}
    self.lastMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NO_MOTION
    self.lastScrollingMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NO_MOTION
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface = nil end
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    if self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals == nil then self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = nil end
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate()
        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.new()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:reset()
        self.</xsl:text><xsl:value-of select="$name17"/><xsl:text> = </xsl:text><xsl:value-of select="$name18"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name19"/><xsl:text> = </xsl:text><xsl:value-of select="$name20"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name21"/><xsl:text> = </xsl:text><xsl:value-of select="$name22"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name23"/><xsl:text> = </xsl:text><xsl:value-of select="$name24"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name25"/><xsl:text> = </xsl:text><xsl:value-of select="$name26"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name27"/><xsl:text> = </xsl:text><xsl:value-of select="$name28"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name29"/><xsl:text> = </xsl:text><xsl:value-of select="$name30"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name31"/><xsl:text> = </xsl:text><xsl:value-of select="$name32"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name33"/><xsl:text> = </xsl:text><xsl:value-of select="$name34"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name35"/><xsl:text> = </xsl:text><xsl:value-of select="$name36"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name37"/><xsl:text> = </xsl:text><xsl:value-of select="$name38"/><xsl:text>
        self.</xsl:text><xsl:value-of select="$name39"/><xsl:text> = </xsl:text><xsl:value-of select="$name40"/><xsl:text>
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, "reset", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals._jinit(self)
    java_super_init(GDSceneGlobals, self)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals._init_fields(self)
        local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = 1.0
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.INVADER1_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.INVADER2_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.INVADER3_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.SHIP_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.BACKGROUND_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.BULLET_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.LEFT_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.RIGHT_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.FIRE_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.SCORETEXT_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.SCORENUM_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.BOMB_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.COUNT_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.BOMBTEXTNUM_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.BASE_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList:add(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList:add(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList:add(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList:add(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList:add(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList:add(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList:add(self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList:add(self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList:add(self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList)
        local layerManagerEventHandler = LayerManagerEventHandler.getInstance()
        local LayoutSceneLayerManagerEventListener = {}
        LayoutSceneLayerManagerEventListener.__index = LayoutSceneLayerManagerEventListener
        LayoutSceneLayerManagerEventListener.className = "LayoutSceneLayerManagerEventListener"
        LayoutSceneLayerManagerEventListener.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals$LayoutSceneLayerManagerEventListener"
        setmetatable(LayoutSceneLayerManagerEventListener, {__index = LayerManagerEventListener})

        function LayoutSceneLayerManagerEventListener:_init_fields()
            if self.gdGameGlobals_pLayoutSceneLayerManagerEventListener == nil then self.gdGameGlobals_pLayoutSceneLayerManagerEventListener = nil end
        end
        

        function LayoutSceneLayerManagerEventListener._jinit(self, gdGameGlobals)
            java_super_init(LayerManagerEventListener, self)
            LayoutSceneLayerManagerEventListener._init_fields(self)
                self.gdGameGlobals_pLayoutSceneLayerManagerEventListener = gdGameGlobals
            return self
        end

        function LayoutSceneLayerManagerEventListener.new(...)
            local self = setmetatable({}, LayoutSceneLayerManagerEventListener)
            LayoutSceneLayerManagerEventListener._jinit(self, ...)
            return self
        end
            function LayoutSceneLayerManagerEventListener.newEnclosed(outer, ...)
                local self = setmetatable({__javaOuter = outer}, LayoutSceneLayerManagerEventListener)
                LayoutSceneLayerManagerEventListener._jinit(self, ...)
                return self
            end
        

        -- throws Exception
        function LayoutSceneLayerManagerEventListener:onDeleteLayerManagerEvent(layerManagerEvent)
                local layerInterface = layerManagerEvent:getLayerInterface()
                self.gdGameGlobals_pLayoutSceneLayerManagerEventListener:layerManagerEventListenerRemove(layerInterface)
        end
        java_overload(LayoutSceneLayerManagerEventListener, "onDeleteLayerManagerEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "LayerManagerEvent")) end, "ClassOrInterfaceType:LayerManagerEvent")

        self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = LayoutSceneLayerManagerEventListener.newEnclosed(self, self)
        layerManagerEventHandler:addListener(self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals._jinit(self, ...)
    return self
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:layerManagerEventListenerRemove(layerInterface)
        if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
        if self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, "layerManagerEventListenerRemove", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayer")) end, "ClassOrInterfaceType:AllBinaryLayer")

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>--game
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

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

local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local CustomTextAnimation = java_lazy("org.allbinary.animation.text.CustomTextAnimation")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GroupFactory = java_lazy("org.allbinary.game.identification.GroupFactory")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local DestroyOutsideBehavior = java_lazy("org.allbinary.game.layer.behavior.DestroyOutsideBehavior")
local GDBehavior = java_lazy("org.allbinary.game.layer.behavior.GDBehavior")
local SWTUtil = java_lazy("org.allbinary.game.layer.SWTUtil")
local GDGameLayerStrings = java_lazy("org.allbinary.game.layer.GDGameLayerStrings")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDNodes = java_lazy("org.allbinary.game.layout.GDNodes")
local GDNodeUtil = java_lazy("org.allbinary.game.layout.GDNodeUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local BaseMotionGestureEventListener = java_lazy("org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener")
local GDMotionGestureEventListener = java_lazy("org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local LayerManagerEvent = java_lazy("org.allbinary.layer.event.LayerManagerEvent")
local LayerManagerEventHandler = java_lazy("org.allbinary.layer.event.LayerManagerEventHandler")
local LayerManagerEventListener = require("org.allbinary.layer.event.LayerManagerEventListener")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local EventListenerInterface = java_lazy("org.allbinary.logic.util.event.EventListenerInterface")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GDSceneGlobals = require("org.allbinary.game.canvas.GDSceneGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")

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

--LayoutGlobals name=</xsl:text><xsl:value-of select="$name3"/><xsl:text>
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, {__index = GDSceneGlobals})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = CommonStrings.getInstance()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = StringUtil.getInstance()
    self.EMPTY_STRING_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.EMPTY_STRING
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = NullUtil.getInstance()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = ArrayUtil.getInstance()
    self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GroupFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = SmallIntegerSingletonFactory.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = PointFactory.getInstance()
    self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDNodeUtil.getInstance()
    self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = TouchMotionGestureFactory.getInstance()
    self.PROCESS_RELEASE = "processReleased"
    self.highscoreSubmissionComplete = false
    self.graphics = Graphics.new()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList = BasicArrayListD.new()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.BACKGROUND_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
    self.TITLE_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
    self.INSTRUCTION1_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
    self.INSTRUCTION2_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
    self.INSTRUCTION1B_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>"
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDUtil.getInstance()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDExtensionGDNodes.getInstance()
    self.SPRITE = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.SPRITE
    self.TEXTOBJECT__TEXT = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.TEXTOBJECT__TEXT
    self.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
    self.lastPointGDNode = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.inUseMotionEventListIndex = 0
    self.processingMotionEventListIndex = 0
    self.motionEventListOfList = {BasicArrayListD.new(), BasicArrayListD.new()}
    self.inUseScrollingMotionEventListIndex = 0
    self.processingScrollingMotionEventListIndex = 0
    self.scrollingMotionEventListOfList = {BasicArrayListD.new(), BasicArrayListD.new()}
    self.lastMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NO_MOTION
    self.lastScrollingMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NO_MOTION
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface = nil end
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    if self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals == nil then self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = nil end
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate()
        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.new()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:reset()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, "reset", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals._jinit(self)
    java_super_init(GDSceneGlobals, self)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals._init_fields(self)
        local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.BACKGROUND_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.TITLE_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.INSTRUCTION1_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.INSTRUCTION2_OBJECT_NAME)
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:getNextGroupByName(self.INSTRUCTION1B_OBJECT_NAME)
        local layerManagerEventHandler = LayerManagerEventHandler.getInstance()
        local LayoutSceneLayerManagerEventListener = {}
        LayoutSceneLayerManagerEventListener.__index = LayoutSceneLayerManagerEventListener
        LayoutSceneLayerManagerEventListener.className = "LayoutSceneLayerManagerEventListener"
        LayoutSceneLayerManagerEventListener.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals$LayoutSceneLayerManagerEventListener"
        setmetatable(LayoutSceneLayerManagerEventListener, {__index = LayerManagerEventListener})

        function LayoutSceneLayerManagerEventListener:_init_fields()
            if self.gdGameGlobals_pLayoutSceneLayerManagerEventListener == nil then self.gdGameGlobals_pLayoutSceneLayerManagerEventListener = nil end
        end
        

        function LayoutSceneLayerManagerEventListener._jinit(self, gdGameGlobals)
            java_super_init(LayerManagerEventListener, self)
            LayoutSceneLayerManagerEventListener._init_fields(self)
                self.gdGameGlobals_pLayoutSceneLayerManagerEventListener = gdGameGlobals
            return self
        end

        function LayoutSceneLayerManagerEventListener.new(...)
            local self = setmetatable({}, LayoutSceneLayerManagerEventListener)
            LayoutSceneLayerManagerEventListener._jinit(self, ...)
            return self
        end
            function LayoutSceneLayerManagerEventListener.newEnclosed(outer, ...)
                local self = setmetatable({__javaOuter = outer}, LayoutSceneLayerManagerEventListener)
                LayoutSceneLayerManagerEventListener._jinit(self, ...)
                return self
            end
        

        -- throws Exception
        function LayoutSceneLayerManagerEventListener:onDeleteLayerManagerEvent(layerManagerEvent)
                local layerInterface = layerManagerEvent:getLayerInterface()
                self.gdGameGlobals_pLayoutSceneLayerManagerEventListener:layerManagerEventListenerRemove(layerInterface)
        end
        java_overload(LayoutSceneLayerManagerEventListener, "onDeleteLayerManagerEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "LayerManagerEvent")) end, "ClassOrInterfaceType:LayerManagerEvent")

        self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = LayoutSceneLayerManagerEventListener.newEnclosed(self, self)
        layerManagerEventHandler:addListener(self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals._jinit(self, ...)
    return self
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:layerManagerEventListenerRemove(layerInterface)
        if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList:contains(layerInterface) then
            self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList:remove(layerInterface)
            if not (self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList:contains(layerInterface)) then
                self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList:add(layerInterface)
            else
            end
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, "layerManagerEventListenerRemove", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayer")) end, "ClassOrInterfaceType:AllBinaryLayer")

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[16]/name"/>
<xsl:variable name="name1" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[1]/name"/>
<xsl:variable name="name3" select="$scene/objects[2]/name"/>
<xsl:variable name="name4" select="$scene/objects[3]/name"/>
<xsl:variable name="name5" select="$scene/objects[4]/name"/>
<xsl:variable name="name6" select="$scene/objects[5]/name"/>
<xsl:variable name="name7" select="$scene/objects[6]/name"/>
<xsl:variable name="name8" select="$scene/objects[7]/name"/>
<xsl:variable name="name9" select="$scene/objects[8]/name"/>
<xsl:variable name="name10" select="$scene/objects[9]/name"/>
<xsl:variable name="name11" select="$scene/objects[10]/name"/>
<xsl:variable name="name12" select="$scene/objects[11]/name"/>
<xsl:variable name="name13" select="$scene/objects[12]/name"/>
<xsl:variable name="name14" select="$scene/objects[13]/name"/>
<xsl:variable name="name15" select="$scene/objects[14]/name"/>
<xsl:variable name="name16" select="$scene/objects[15]/name"/>
<xsl:variable name="name17" select="$scene/variables[1]/name"/>
<xsl:variable name="name18" select="$scene/variables[1]/value"/>
<xsl:variable name="name19" select="$scene/variables[2]/name"/>
<xsl:variable name="name20" select="$scene/variables[2]/value"/>
<xsl:variable name="name21" select="$scene/variables[3]/name"/>
<xsl:variable name="name22" select="$scene/variables[3]/value"/>
<xsl:variable name="name23" select="$scene/variables[4]/name"/>
<xsl:variable name="name24" select="$scene/variables[4]/value"/>
<xsl:variable name="name25" select="$scene/variables[5]/name"/>
<xsl:variable name="name26" select="$scene/variables[5]/value"/>
<xsl:variable name="name27" select="$scene/variables[6]/name"/>
<xsl:variable name="name28" select="$scene/variables[6]/value"/>
<xsl:variable name="name29" select="$scene/variables[7]/name"/>
<xsl:variable name="name30" select="$scene/variables[7]/value"/>
<xsl:variable name="name31" select="$scene/variables[8]/name"/>
<xsl:variable name="name32" select="$scene/variables[8]/value"/>
<xsl:variable name="name33" select="$scene/variables[9]/name"/>
<xsl:variable name="name34" select="$scene/variables[9]/value"/>
<xsl:variable name="name35" select="$scene/variables[10]/name"/>
<xsl:variable name="name36" select="$scene/variables[10]/value"/>
<xsl:variable name="name37" select="$scene/variables[11]/name"/>
<xsl:variable name="name38" select="$scene/variables[11]/value"/>
<xsl:variable name="name39" select="$scene/variables[12]/name"/>
<xsl:variable name="name40" select="$scene/variables[12]/value"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
