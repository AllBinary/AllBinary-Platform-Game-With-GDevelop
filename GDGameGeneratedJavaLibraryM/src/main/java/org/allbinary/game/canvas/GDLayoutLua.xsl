<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>--layoutName=Phase1
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation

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
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local RawKeyEventHandler = java_lazy("org.allbinary.game.input.event.RawKeyEventHandler")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDFormInputProcessor = java_lazy("org.allbinary.game.layer.form.GDFormInputProcessor")
local </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDNodeStats = java_lazy("org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDNodeStats")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDNodes = java_lazy("org.allbinary.game.layout.GDNodes")
local GDNodeUtil = java_lazy("org.allbinary.game.layout.GDNodeUtil")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local BasicColorSetUtil = java_lazy("org.allbinary.graphics.color.BasicColorSetUtil")
local MyCanvas = java_lazy("org.allbinary.graphics.displayable.MyCanvas")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local BasicMotionGesturesHandler = java_lazy("org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local MovedMotionGesturesHandler = java_lazy("org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler")
local ScrolledMotionGesturesHandler = java_lazy("org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local RectangleCollisionUtil = java_lazy("org.allbinary.math.RectangleCollisionUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GDSpecialAnimation = require("org.allbinary.game.canvas.GDSpecialAnimation")
local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local GDGlobalsSpecialAnimation = java_lazy("org.allbinary.game.canvas.GDGlobalsSpecialAnimation")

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

--Layout name=Phase1
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, {__index = GDSpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:_init_fields()
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = NullUtil.getInstance()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = ArrayUtil.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = PointFactory.getInstance()
    self.rectangleCollisionUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = RectangleCollisionUtil.getInstance()
    self.gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GameTickTimeDelayHelperFactory.getInstance()
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDNodeStatsFactory.getInstance()
    self.stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = StringMaker.new()
    self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDNodeUtil.getInstance():getOrCreateInstance(0)
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDUtil.getInstance()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDExtensionGDNodes.getInstance()
    self.gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDGlobalsSpecialAnimation.getInstance()
    if self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation == nil then self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = nil end
    if self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation == nil then self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = nil end
    self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = TouchMotionGestureFactory.getInstance()
    self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance_j2(abCanvas, allBinaryGameLayerManager)
        local abToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas = abCanvas
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.new()
        else
            local myInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f
            myInstance:reinitInstances()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance_j0()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f
end
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance(...)
    local count = select("#", ...)
    if count == 2 then return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance_j2(...) end
    if count == 0 then return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance_j0(...) end
    error("No method getInstance takes " .. count .. " arguments")
end
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance__jdispatcher = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation._jinit(self)
    java_super_init(GDSpecialAnimation, self)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation._init_fields(self)
        self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = 1.0
        self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:reset()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate()
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate()
        self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new()
        self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:log(self.stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, self)
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation._jinit(self, ...)
    return self
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:processMotionEvents()
        local motionEventList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.motionEventListOfList[self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex + 1]
        local motionEventSize = motionEventList:size()
        local motionGestureEvent = nil
        local motionGestureInput = nil
        local pressedAlready = false
        for index = 0, motionEventSize - 1 do
            motionGestureEvent = motionEventList:get(index)
            motionGestureInput = motionGestureEvent:getMotionGesture()
            if rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.PRESSED) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elseif rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED) then
                if pressedAlready then
                    motionEventSize = index
                    break
                end
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
            end
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastPointGDNode:processMotion(motionGestureEvent, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput)
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>:processMotion(motionGestureEvent, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput)
            if rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>:processReleased()
            end
        end
        for index = 0, motionEventSize - 1 do
            motionEventList:removeAt(0)
        end
        local scrollingMotionEventList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.scrollingMotionEventListOfList[self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex + 1]
        motionEventSize = scrollingMotionEventList:size()
        pressedAlready = false
        for index = 0, motionEventSize - 1 do
            motionGestureEvent = scrollingMotionEventList:get(index)
            motionGestureInput = motionGestureEvent:getMotionGesture()
            if rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.PRESSED) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elseif rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED) then
                if pressedAlready then
                    motionEventSize = index
                    break
                end
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastScrollingMotionGestureInput = motionGestureInput
            end
        end
        for index = 0, motionEventSize - 1 do
            scrollingMotionEventList:removeAt(0)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "processMotionEvents", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:process()
        local try_ok, try_error, try_value = pcall(function()
            self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper:loop()
            if rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex, 0) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex = 1
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseMotionEventListIndex = 0
            else
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex = 0
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseMotionEventListIndex = 1
            end
            if rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex, 0) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex = 1
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseScrollingMotionEventListIndex = 0
            else
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex = 0
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseScrollingMotionEventListIndex = 1
            end
            self:processMotionEvents()
            self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:process()
            self.gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[3]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[201]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[203]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[213]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[224]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[361]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[371]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[381]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[391]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[401]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[411]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[412]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[463]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[464]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[472]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[480]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[497]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[498]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[521]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[540]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[555]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[565]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[566]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[580]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[599]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[600]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[613]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[627]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[650]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[651]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[661]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[662]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[667]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[669]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[677]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[678]),2)) - 65536"/><xsl:text> + 1]:process()
            local size = 0
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                local removeList = BasicArrayListD.new()
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList:size()
                for index = 0, size - 1 do
                    if self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.destroyOutsideBehavior:process(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList, index, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics) then
                        removeList:add(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList:get(index))
                    end
                end
                local gdGameLayer = nil
                for index = 0, removeList:size() - 1 do
                    gdGameLayer = removeList:get(index)
                    gdGameLayer:setDestroyed(true)
                end
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                local removeList = BasicArrayListD.new()
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList:size()
                for index = 0, size - 1 do
                    if self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.destroyOutsideBehavior:process(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList, index, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics) then
                        removeList:add(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList:get(index))
                    end
                end
                local gdGameLayer = nil
                for index = 0, removeList:size() - 1 do
                    gdGameLayer = removeList:get(index)
                    gdGameLayer:setDestroyed(true)
                end
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.lastStartTime = self.gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.startTime
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "process", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:paint(graphics, x, y)
        local basicColorUtil = BasicColorSetUtil.getInstance()
        basicColorUtil:setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, require("allbinary_java").number_value(BasicColorFactory.getInstance().RED, "intValue"))
        self:textObjectText5(x, y)
        self:textObjectText6(x, y)
        self:textObjectText7(x, y)
        self:textObjectText8(x, y)
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "paint", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:textObjectText5(x, y)
        local </xsl:text><xsl:value-of select="$name14"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList:size()
        if not rawequal(</xsl:text><xsl:value-of select="$name14"/><xsl:text>Size, 0) then
            local </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList:get(0)
            local </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer.gdObject
            local </xsl:text><xsl:value-of select="$name14"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.xP
            local </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.yP
            local </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:createXY(</xsl:text><xsl:value-of select="$name14"/><xsl:text>X, </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject:Width(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject:Height(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList:add(</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "textObjectText5", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:textObjectText6(x, y)
        local </xsl:text><xsl:value-of select="$name11"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList:size()
        if not rawequal(</xsl:text><xsl:value-of select="$name11"/><xsl:text>Size, 0) then
            local </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList:get(0)
            local </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer.gdObject
            local </xsl:text><xsl:value-of select="$name11"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject.xP
            local </xsl:text><xsl:value-of select="$name11"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject.yP
            local </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:createXY(</xsl:text><xsl:value-of select="$name11"/><xsl:text>X, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject:Width(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject:Height(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList:add(</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "textObjectText6", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:textObjectText7(x, y)
        local </xsl:text><xsl:value-of select="$name10"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList:size()
        if not rawequal(</xsl:text><xsl:value-of select="$name10"/><xsl:text>Size, 0) then
            local </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList:get(0)
            local </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer.gdObject
            local </xsl:text><xsl:value-of select="$name10"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.xP
            local </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.yP
            local </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:createXY(</xsl:text><xsl:value-of select="$name10"/><xsl:text>X, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject:Width(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject:Height(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList:add(</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "textObjectText7", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:textObjectText8(x, y)
        local </xsl:text><xsl:value-of select="$name15"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList:size()
        if not rawequal(</xsl:text><xsl:value-of select="$name15"/><xsl:text>Size, 0) then
            local </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList:get(0)
            local </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayer.gdObject
            local </xsl:text><xsl:value-of select="$name15"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject.xP
            local </xsl:text><xsl:value-of select="$name15"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject.yP
            local </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:createXY(</xsl:text><xsl:value-of select="$name15"/><xsl:text>X, </xsl:text><xsl:value-of select="$name15"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject:Width(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject:Height(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList:add(</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "textObjectText8", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:open()
        BasicMotionGesturesHandler.getInstance():addListenerInterface(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler.getInstance():addListenerInterface(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance():addListenerInterface(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        GDFormInputProcessor.getInstance():open()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "open", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:close()
        GDFormInputProcessor.getInstance():close()
        MovedMotionGesturesHandler.getInstance():removeListener(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler.getInstance():removeListener(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance():removeListener(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        local motionEventListOfList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.motionEventListOfList
        local size = (motionEventListOfList.n or #motionEventListOfList)
        for index = 0, size - 1 do
            local motionEventList = motionEventListOfList[index + 1]
            motionEventList:clear()
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NO_MOTION
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "close", 0, nil, "")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:reinitInstances()
        if not (self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation) then
            return
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:reset()
        local abToGBUtil = ABToGBUtil.getInstance()
        local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        local size = 0
        local gameLayer = nil
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList)
        self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:build()
        self.logUtil:putF("This layout should not be the highscore layout", self, self.commonStrings.PROCESS)
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.highscoreSubmissionComplete = false
        self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "reinitInstances", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:reset()
        self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = true
        GDFormInputProcessor.getInstance():reset()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList:clear()
        self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:clear()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "reset", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:getGlobals()
        return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "getGlobals", 0, nil, "")

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>--layoutName=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation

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
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local RawKeyEventHandler = java_lazy("org.allbinary.game.input.event.RawKeyEventHandler")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDFormInputProcessor = java_lazy("org.allbinary.game.layer.form.GDFormInputProcessor")
local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDNodes = java_lazy("org.allbinary.game.layout.GDNodes")
local GDNodeUtil = java_lazy("org.allbinary.game.layout.GDNodeUtil")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local BasicColorSetUtil = java_lazy("org.allbinary.graphics.color.BasicColorSetUtil")
local MyCanvas = java_lazy("org.allbinary.graphics.displayable.MyCanvas")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local BasicMotionGesturesHandler = java_lazy("org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local MovedMotionGesturesHandler = java_lazy("org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler")
local ScrolledMotionGesturesHandler = java_lazy("org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local RectangleCollisionUtil = java_lazy("org.allbinary.math.RectangleCollisionUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GDSpecialAnimation = require("org.allbinary.game.canvas.GDSpecialAnimation")
local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local GDGlobalsSpecialAnimation = java_lazy("org.allbinary.game.canvas.GDGlobalsSpecialAnimation")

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

--Layout name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, {__index = GDSpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:_init_fields()
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = NullUtil.getInstance()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = ArrayUtil.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = PointFactory.getInstance()
    self.rectangleCollisionUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = RectangleCollisionUtil.getInstance()
    self.gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GameTickTimeDelayHelperFactory.getInstance()
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDNodeStatsFactory.getInstance()
    self.stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = StringMaker.new()
    self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDNodeUtil.getInstance():getOrCreateInstance(1)
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDUtil.getInstance()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDExtensionGDNodes.getInstance()
    self.gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDGlobalsSpecialAnimation.getInstance()
    if self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation == nil then self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = nil end
    if self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation == nil then self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = nil end
    self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = TouchMotionGestureFactory.getInstance()
    self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance_j2(abCanvas, allBinaryGameLayerManager)
        local abToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas = abCanvas
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.new()
        else
            local myInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f
            myInstance:reinitInstances()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance_j0()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f
end
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance(...)
    local count = select("#", ...)
    if count == 2 then return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance_j2(...) end
    if count == 0 then return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance_j0(...) end
    error("No method getInstance takes " .. count .. " arguments")
end
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance__jdispatcher = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.getInstance


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation._jinit(self)
    java_super_init(GDSpecialAnimation, self)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation._init_fields(self)
        self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
        self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:reset()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate()
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate()
        self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new()
        self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:log(self.stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, self)
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation._jinit(self, ...)
    return self
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:processMotionEvents()
        local motionEventList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.motionEventListOfList[self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex + 1]
        local motionEventSize = motionEventList:size()
        local motionGestureEvent = nil
        local motionGestureInput = nil
        local pressedAlready = false
        for index = 0, motionEventSize - 1 do
            motionGestureEvent = motionEventList:get(index)
            motionGestureInput = motionGestureEvent:getMotionGesture()
            if rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.PRESSED) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elseif rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED) then
                if pressedAlready then
                    motionEventSize = index
                    break
                end
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
            end
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastPointGDNode:processMotion(motionGestureEvent, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput)
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>:processMotion(motionGestureEvent, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput)
            if rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>:processReleased()
            end
        end
        for index = 0, motionEventSize - 1 do
            motionEventList:removeAt(0)
        end
        local scrollingMotionEventList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.scrollingMotionEventListOfList[self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex + 1]
        motionEventSize = scrollingMotionEventList:size()
        pressedAlready = false
        for index = 0, motionEventSize - 1 do
            motionGestureEvent = scrollingMotionEventList:get(index)
            motionGestureInput = motionGestureEvent:getMotionGesture()
            if rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.PRESSED) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elseif rawequal(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED) then
                if pressedAlready then
                    motionEventSize = index
                    break
                end
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastScrollingMotionGestureInput = motionGestureInput
            end
        end
        for index = 0, motionEventSize - 1 do
            scrollingMotionEventList:removeAt(0)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "processMotionEvents", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:process()
        local try_ok, try_error, try_value = pcall(function()
            self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper:loop()
            if rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex, 0) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex = 1
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseMotionEventListIndex = 0
            else
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex = 0
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseMotionEventListIndex = 1
            end
            if rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex, 0) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex = 1
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseScrollingMotionEventListIndex = 0
            else
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex = 0
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseScrollingMotionEventListIndex = 1
            end
            self:processMotionEvents()
            self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:process()
            self.gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[710]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[716]),2)) - 65536"/><xsl:text> + 1]:process()
            local size = 0
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            if not rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY) then
                size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList:size()
                local gameLayer = nil
                for index = 0, size - 1 do
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList:get(index))
                    gameLayer:process(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer:animate(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                end
            end
            self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.lastStartTime = self.gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.startTime
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "process", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:paint(graphics, x, y)
        local basicColorUtil = BasicColorSetUtil.getInstance()
        basicColorUtil:setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, require("allbinary_java").number_value(BasicColorFactory.getInstance().RED, "intValue"))
        self:textObjectText1(x, y)
        self:textObjectText2(x, y)
        self:textObjectText4(x, y)
        self:textObjectText5(x, y)
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "paint", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:textObjectText1(x, y)
        local </xsl:text><xsl:value-of select="$name2"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList:size()
        if not rawequal(</xsl:text><xsl:value-of select="$name2"/><xsl:text>Size, 0) then
            local </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList:get(0)
            local </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer.gdObject
            local </xsl:text><xsl:value-of select="$name2"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.xP
            local </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.yP
            local </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:createXY(</xsl:text><xsl:value-of select="$name2"/><xsl:text>X, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject:Width(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject:Height(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList:add(</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "textObjectText1", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:textObjectText2(x, y)
        local </xsl:text><xsl:value-of select="$name4"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList:size()
        if not rawequal(</xsl:text><xsl:value-of select="$name4"/><xsl:text>Size, 0) then
            local </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList:get(0)
            local </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer.gdObject
            local </xsl:text><xsl:value-of select="$name4"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.xP
            local </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.yP
            local </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:createXY(</xsl:text><xsl:value-of select="$name4"/><xsl:text>X, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject:Width(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject:Height(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList:add(</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "textObjectText2", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:textObjectText4(x, y)
        local </xsl:text><xsl:value-of select="$name3"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList:size()
        if not rawequal(</xsl:text><xsl:value-of select="$name3"/><xsl:text>Size, 0) then
            local </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList:get(0)
            local </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer.gdObject
            local </xsl:text><xsl:value-of select="$name3"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.xP
            local </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.yP
            local </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:createXY(</xsl:text><xsl:value-of select="$name3"/><xsl:text>X, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject:Width(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject:Height(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList:add(</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "textObjectText4", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:textObjectText5(x, y)
        local </xsl:text><xsl:value-of select="$name5"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList:size()
        if not rawequal(</xsl:text><xsl:value-of select="$name5"/><xsl:text>Size, 0) then
            local </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList:get(0)
            local </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayer.gdObject
            local </xsl:text><xsl:value-of select="$name5"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject.xP
            local </xsl:text><xsl:value-of select="$name5"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject.yP
            local </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:createXY(</xsl:text><xsl:value-of select="$name5"/><xsl:text>X, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject:Width(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject:Height(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList:add(</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "textObjectText5", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:open()
        BasicMotionGesturesHandler.getInstance():addListenerInterface(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler.getInstance():addListenerInterface(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance():addListenerInterface(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        GDFormInputProcessor.getInstance():open()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "open", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:close()
        GDFormInputProcessor.getInstance():close()
        MovedMotionGesturesHandler.getInstance():removeListener(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler.getInstance():removeListener(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance():removeListener(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
        local motionEventListOfList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.motionEventListOfList
        local size = (motionEventListOfList.n or #motionEventListOfList)
        for index = 0, size - 1 do
            local motionEventList = motionEventListOfList[index + 1]
            motionEventList:clear()
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NO_MOTION
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "close", 0, nil, "")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:reinitInstances()
        if not (self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation) then
            return
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:reset()
        local abToGBUtil = ABToGBUtil.getInstance()
        local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        local size = 0
        local gameLayer = nil
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList)
        size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList:size()
        for index = 0, size - 1 do
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList:get(index)
            gameLayer:getDimensionalBehavior():getAnimationBehavior():add(gameLayer)
            gameLayer.gdObject:reset()
            gameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager:insert(gameLayer)
        end
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList:addAllList(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList)
        self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:build()
        self.logUtil:putF("This layout should not be the highscore layout", self, self.commonStrings.PROCESS)
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.highscoreSubmissionComplete = false
        self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "reinitInstances", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:reset()
        self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = true
        GDFormInputProcessor.getInstance():reset()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList:clear()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList:clear()
        self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:clear()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "reset", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:getGlobals()
        return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, "getGlobals", 0, nil, "")

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[16]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
