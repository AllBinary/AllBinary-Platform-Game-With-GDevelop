<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder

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
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GameInputProcessorUtil = java_lazy("org.allbinary.game.input.GameInputProcessorUtil")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local AllBinaryGameCanvas = java_lazy("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local DisplayChangeEvent = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEvent")
local DisplayChangeEventHandler = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEventHandler")
local DisplayChangeEventListener = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEventListener")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDNodeStats = java_lazy("org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDNodeStats")
local GDInitialVariables = java_lazy("org.allbinary.game.layout.GDInitialVariables")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDObjectStrings = java_lazy("org.allbinary.game.layout.GDObjectStrings")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local MyCanvas = java_lazy("org.allbinary.graphics.displayable.MyCanvas")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local </xsl:text><xsl:value-of select="$name1"/><xsl:text>MotionGestureEventListener = java_lazy("org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name1"/><xsl:text>MotionGestureEventListener")
local GDMotionGestureEventListener = require("org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local NullRunnable = java_lazy("org.allbinary.thread.NullRunnable")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local GDGlobalsGDObjectsFactory = java_lazy("org.allbinary.game.canvas.GDGlobalsGDObjectsFactory")
local GDGlobalsGDResources = java_lazy("org.allbinary.game.canvas.GDGlobalsGDResources")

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

--LayoutBuilder name=Phase1
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, {__index = SpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:_init_fields()
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = NullUtil.getInstance()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = ArrayUtil.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = PointFactory.getInstance()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = SmallBasicColorCacheFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = SmallIntegerSingletonFactory.getInstance()
    self.gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GameGlobalsFactory.getInstance()
    self.objectStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDObjectStrings.getInstance()
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDNodeStatsFactory.getInstance()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDUtil.getInstance()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDExtensionGDNodes.getInstance()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
    self.gdGlobalsObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGlobalsGDObjectsFactory.getInstance()
    self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createSpecialAnimationImageResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"), self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createSpecialAnimationImageResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createSpecialAnimationTouchImageResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources"), self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createSpecialAnimationTouchImageResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createSpecialAnimationGDResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createSpecialAnimationGDResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createGlobalSpecialAnimationImageResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GDGlobalSpecialAnimationImageResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string("GDGlobalSpecialAnimationImageResources"), self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createGlobalSpecialAnimationImageResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createGlobalsSpecialAnimationGDResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GDGlobalsGDResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createGlobalsSpecialAnimationGDResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder._init_fields(self)
        -- super(...) made self above
        local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = 1.0
        self.logUtil:putF(tostring(StringMaker.new():append(self.commonStrings.START):append(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: "):appendfloat(scale)), self, self.commonStrings.CONSTRUCTOR)
        local MouseBaseMotionGestureEventListener = {}
        MouseBaseMotionGestureEventListener.__index = MouseBaseMotionGestureEventListener
        MouseBaseMotionGestureEventListener.className = "MouseBaseMotionGestureEventListener"
        MouseBaseMotionGestureEventListener.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder$MouseBaseMotionGestureEventListener"
        setmetatable(MouseBaseMotionGestureEventListener, {__index = GDMotionGestureEventListener})

        function MouseBaseMotionGestureEventListener:_init_fields()
            self.gameGlobalsFactory_pMouseBaseMotionGestureEventListener = GameGlobalsFactory.getInstance()
            self.globals_pMouseBaseMotionGestureEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        end

        function MouseBaseMotionGestureEventListener._jinit(self)
            java_super_init(GDMotionGestureEventListener, self)
            MouseBaseMotionGestureEventListener._init_fields(self)
            return self
        end

        function MouseBaseMotionGestureEventListener.new()
            return MouseBaseMotionGestureEventListener._jinit(setmetatable({}, MouseBaseMotionGestureEventListener))
        end
        

        function MouseBaseMotionGestureEventListener:onMotionGestureEvent(motionGestureEvent)
                local try_ok, try_error, try_value = pcall(function()
                    if not (self.initialized) then
                        do return "__jreturn" end
                    end
                    self.gameGlobalsFactory_pMouseBaseMotionGestureEventListener.point = motionGestureEvent:getCurrentPoint()
                    self.globals_pMouseBaseMotionGestureEventListener.motionEventListOfList[self.globals_pMouseBaseMotionGestureEventListener.inUseMotionEventListIndex + 1]:add(motionGestureEvent)
                end)
                if not try_ok then
                    local e = try_error
                    if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                    local logUtil = LogUtil.getInstance()
                    local commonStrings = CommonStrings.getInstance()
                    logUtil:put(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
                end
                if try_ok and try_error == "__jreturn" then return try_value end
        end
        java_overload(MouseBaseMotionGestureEventListener, "onMotionGestureEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) end, "ClassOrInterfaceType:MotionGestureEvent")
        

        function MouseBaseMotionGestureEventListener:onScrolledMotionGestureEvent(motionGestureEvent)
                self.globals_pMouseBaseMotionGestureEventListener.scrollingMotionEventListOfList[self.globals_pMouseBaseMotionGestureEventListener.inUseScrollingMotionEventListIndex + 1]:add(motionGestureEvent)
        end
        java_overload(MouseBaseMotionGestureEventListener, "onScrolledMotionGestureEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) end, "ClassOrInterfaceType:MotionGestureEvent")

        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.eventListenerInterfaceLastPoint = MouseBaseMotionGestureEventListener.newEnclosed(self)
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.lastPointGDNode = (function()
            local o = GDNode.new and GDNode.new(-(14489)) or setmetatable({}, {__index = GDNode})
            self.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
            self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDUtil.getInstance()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGameGlobals.getInstance()
            

            -- throws Exception
        function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                return true
            end
            java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
            return o
        end)()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> = (function()
            local o = GDNode.new and GDNode.new(-(19564)) or setmetatable({}, {__index = GDNode})
            self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDUtil.getInstance()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGameGlobals.getInstance()
            

            -- throws Exception
        function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                return self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
            

            -- throws Exception
        function o:processReleased()
                return self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> + 1]:processReleased()
            end
            java_overload(o, "processReleased", 0, nil, "")
            return o
        end)()
        local externalEventNodes = nil
        local externalLayoutNodes = nil
        local externalActionNodes = nil
        local externalConditionNodes = nil
        local externalOtherEventNodes = nil
        local externalObjectEventNodes = nil
        local actionNodes = nil
        local conditionNodes = nil
        local otherEventNodes = nil
        local objectEventNodes = nil
        local nodeArray = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray
        local size = (nodeArray.n or #nodeArray)
        local globalImageResources = self:createGlobalSpecialAnimationImageResources()
        local imageResources = self:createSpecialAnimationImageResources()
        local touchImageResources = self:createSpecialAnimationTouchImageResources()
        local globalResources = self:createGlobalsSpecialAnimationGDResources()
        local resources = self:createSpecialAnimationGDResources()
        externalEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance()
        conditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance()
        objectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance()
        local try_ok, try_error, try_value = pcall(function()
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance.getInstance():init(imageResources, resources)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        self:build()
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder._jinit(self, ...)
    return self
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:build()
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.PROCESS)
            local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = 1.0
            local tempGameLayerUtil = TempGameLayerUtil.getInstance()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text> + 1]:process()
            local nodeList19171 = BasicArrayListD.new()
            local nodeList20149 = BasicArrayListD.new()
            local nodeList20263 = BasicArrayListD.new()
            local nodeList20359 = BasicArrayListD.new()
            local nodeList20608 = BasicArrayListD.new()
            local nodeList20882 = BasicArrayListD.new()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[465]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[473]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[481]),2)) - 65536"/><xsl:text> + 1]:process()
            if rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.anyKeyProcessorArray[1], nil) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.anyKeyProcessorArray[1] = GameInputProcessor.getInstance()
            end
            GameInputProcessorUtil.init(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.inputProcessorArray)
            GameInputProcessorUtil.init(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.unmappedInputProcessorArray)
            self.logUtil:putF("DepartScene - completed newCanvas is now false", self, self.commonStrings.PROCESS)
            self.gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.newCanvas = false
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.eventListenerInterfaceLastPoint.initialized = true
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        end
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.PROCESS)
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "build", 0, nil, "")

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder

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
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GameInputProcessorUtil = java_lazy("org.allbinary.game.input.GameInputProcessorUtil")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local AllBinaryGameCanvas = java_lazy("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local DisplayChangeEvent = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEvent")
local DisplayChangeEventHandler = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEventHandler")
local DisplayChangeEventListener = java_lazy("org.allbinary.graphics.displayable.event.DisplayChangeEventListener")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
local GDInitialVariables = java_lazy("org.allbinary.game.layout.GDInitialVariables")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDObjectStrings = java_lazy("org.allbinary.game.layout.GDObjectStrings")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local MyCanvas = java_lazy("org.allbinary.graphics.displayable.MyCanvas")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local BaseMotionGestureEventListener = java_lazy("org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener")
local GDMotionGestureEventListener = require("org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local NullRunnable = java_lazy("org.allbinary.thread.NullRunnable")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local GDGlobalsGDObjectsFactory = java_lazy("org.allbinary.game.canvas.GDGlobalsGDObjectsFactory")
local GDGlobalsGDResources = java_lazy("org.allbinary.game.canvas.GDGlobalsGDResources")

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

--LayoutBuilder name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, {__index = SpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:_init_fields()
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = NullUtil.getInstance()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = ArrayUtil.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = PointFactory.getInstance()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = SmallBasicColorCacheFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = SmallIntegerSingletonFactory.getInstance()
    self.gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GameGlobalsFactory.getInstance()
    self.objectStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDObjectStrings.getInstance()
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDNodeStatsFactory.getInstance()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDUtil.getInstance()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDExtensionGDNodes.getInstance()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
    self.gdGlobalsObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGlobalsGDObjectsFactory.getInstance()
    self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createSpecialAnimationImageResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"), self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createSpecialAnimationImageResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createSpecialAnimationTouchImageResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources"), self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createSpecialAnimationTouchImageResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createSpecialAnimationGDResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createSpecialAnimationGDResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createGlobalSpecialAnimationImageResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GDGlobalSpecialAnimationImageResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string("GDGlobalSpecialAnimationImageResources"), self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createGlobalSpecialAnimationImageResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:createGlobalsSpecialAnimationGDResources()
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", GDGlobalsGDResources.getInstanceOrCreate() end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
        return nil
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "createGlobalsSpecialAnimationGDResources", 0, nil, "")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder._init_fields(self)
        -- super(...) made self above
        local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
        self.logUtil:putF(tostring(StringMaker.new():append(self.commonStrings.START):append(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: "):appendfloat(scale)), self, self.commonStrings.CONSTRUCTOR)
        local MouseBaseMotionGestureEventListener = {}
        MouseBaseMotionGestureEventListener.__index = MouseBaseMotionGestureEventListener
        MouseBaseMotionGestureEventListener.className = "MouseBaseMotionGestureEventListener"
        MouseBaseMotionGestureEventListener.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder$MouseBaseMotionGestureEventListener"
        setmetatable(MouseBaseMotionGestureEventListener, {__index = GDMotionGestureEventListener})

        function MouseBaseMotionGestureEventListener:_init_fields()
            self.gameGlobalsFactory_pMouseBaseMotionGestureEventListener = GameGlobalsFactory.getInstance()
            self.globals_pMouseBaseMotionGestureEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        end

        function MouseBaseMotionGestureEventListener._jinit(self)
            java_super_init(GDMotionGestureEventListener, self)
            MouseBaseMotionGestureEventListener._init_fields(self)
            return self
        end

        function MouseBaseMotionGestureEventListener.new()
            return MouseBaseMotionGestureEventListener._jinit(setmetatable({}, MouseBaseMotionGestureEventListener))
        end
        

        function MouseBaseMotionGestureEventListener:onMotionGestureEvent(motionGestureEvent)
                local try_ok, try_error, try_value = pcall(function()
                    if not (self.initialized) then
                        do return "__jreturn" end
                    end
                    self.gameGlobalsFactory_pMouseBaseMotionGestureEventListener.point = motionGestureEvent:getCurrentPoint()
                    self.globals_pMouseBaseMotionGestureEventListener.motionEventListOfList[self.globals_pMouseBaseMotionGestureEventListener.inUseMotionEventListIndex + 1]:add(motionGestureEvent)
                end)
                if not try_ok then
                    local e = try_error
                    if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                    local logUtil = LogUtil.getInstance()
                    local commonStrings = CommonStrings.getInstance()
                    logUtil:put(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
                end
                if try_ok and try_error == "__jreturn" then return try_value end
        end
        java_overload(MouseBaseMotionGestureEventListener, "onMotionGestureEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) end, "ClassOrInterfaceType:MotionGestureEvent")
        

        function MouseBaseMotionGestureEventListener:onScrolledMotionGestureEvent(motionGestureEvent)
                self.globals_pMouseBaseMotionGestureEventListener.scrollingMotionEventListOfList[self.globals_pMouseBaseMotionGestureEventListener.inUseScrollingMotionEventListIndex + 1]:add(motionGestureEvent)
        end
        java_overload(MouseBaseMotionGestureEventListener, "onScrolledMotionGestureEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) end, "ClassOrInterfaceType:MotionGestureEvent")

        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.eventListenerInterfaceLastPoint = MouseBaseMotionGestureEventListener.newEnclosed(self)
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.lastPointGDNode = (function()
            local o = GDNode.new and GDNode.new(-(21310)) or setmetatable({}, {__index = GDNode})
            self.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
            self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDUtil.getInstance()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGameGlobals.getInstance()
            

            -- throws Exception
        function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                return true
            end
            java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
            return o
        end)()
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> = (function()
            local o = GDNode.new and GDNode.new(-(22392)) or setmetatable({}, {__index = GDNode})
            self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDUtil.getInstance()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGameGlobals.getInstance()
            

            -- throws Exception
        function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                return self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
            

            -- throws Exception
        function o:processReleased()
                return self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> + 1]:processReleased()
            end
            java_overload(o, "processReleased", 0, nil, "")
            return o
        end)()
        local externalEventNodes = nil
        local externalLayoutNodes = nil
        local externalActionNodes = nil
        local externalConditionNodes = nil
        local externalOtherEventNodes = nil
        local externalObjectEventNodes = nil
        local actionNodes = nil
        local conditionNodes = nil
        local otherEventNodes = nil
        local objectEventNodes = nil
        local nodeArray = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray
        local size = (nodeArray.n or #nodeArray)
        local globalImageResources = self:createGlobalSpecialAnimationImageResources()
        local imageResources = self:createSpecialAnimationImageResources()
        local touchImageResources = self:createSpecialAnimationTouchImageResources()
        local globalResources = self:createGlobalsSpecialAnimationGDResources()
        local resources = self:createSpecialAnimationGDResources()
        externalEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance()
        conditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance()
        objectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance()
        local try_ok, try_error, try_value = pcall(function()
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance():init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance():init(imageResources, resources)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        self:build()
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder._jinit(self, ...)
    return self
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder:build()
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.PROCESS)
            local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
            local tempGameLayerUtil = TempGameLayerUtil.getInstance()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text> + 1]:process()
            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[717]),2)) - 65536"/><xsl:text> + 1]:process()
            if rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.anyKeyProcessorArray[1], nil) then
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.anyKeyProcessorArray[1] = GameInputProcessor.getInstance()
            end
            GameInputProcessorUtil.init(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.inputProcessorArray)
            GameInputProcessorUtil.init(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.unmappedInputProcessorArray)
            self.logUtil:putF("DepartScene - completed newCanvas is now false", self, self.commonStrings.PROCESS)
            self.gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.newCanvas = false
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.eventListenerInterfaceLastPoint.initialized = true
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        end
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.PROCESS)
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, "build", 0, nil, "")

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[16]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
