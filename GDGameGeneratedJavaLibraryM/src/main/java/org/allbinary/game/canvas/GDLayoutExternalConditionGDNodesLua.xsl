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
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>--objectsGroupsAsString=,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD0SpecialAnimationExternalConditionGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD0SpecialAnimationExternalConditionGDNodes"] = GD0SpecialAnimationExternalConditionGDNodes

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
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDRGameInputProcessor = java_lazy("org.allbinary.game.input.GDRGameInputProcessor")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDNodes = java_lazy("org.allbinary.game.layout.GDNodes")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDNodeUtil = java_lazy("org.allbinary.game.layout.GDNodeUtil")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchScreenFactory = java_lazy("org.allbinary.input.motion.button.TouchScreenFactory")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local RectangleCollisionUtil = java_lazy("org.allbinary.math.RectangleCollisionUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GenericOperatingSystem = java_lazy("org.allbinary.logic.system.os.GenericOperatingSystem")
local OperatingSystemFactory = java_lazy("org.allbinary.logic.system.os.OperatingSystemFactory")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local NullRunnable = java_lazy("org.allbinary.thread.NullRunnable")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD0GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD0GDObjectsFactory")
local GD0SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationGlobals")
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

--LayoutExternalCondition name=Phase1
-- class table GD0SpecialAnimationExternalConditionGDNodes is declared before the requires
GD0SpecialAnimationExternalConditionGDNodes.__index = GD0SpecialAnimationExternalConditionGDNodes
GD0SpecialAnimationExternalConditionGDNodes.className = "GD0SpecialAnimationExternalConditionGDNodes"
GD0SpecialAnimationExternalConditionGDNodes.javaClassName = "org.allbinary.game.canvas.GD0SpecialAnimationExternalConditionGDNodes"
setmetatable(GD0SpecialAnimationExternalConditionGDNodes, {__index = SpecialAnimation})

function GD0SpecialAnimationExternalConditionGDNodes:_init_fields()
    self.stringUtil_pGD0SpecialAnimationExternalConditionGDNodes = StringUtil.getInstance()
    self.nullUtil_pGD0SpecialAnimationExternalConditionGDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD0SpecialAnimationExternalConditionGDNodes = ArrayUtil.getInstance()
    self.rectangleCollisionUtil_pGD0SpecialAnimationExternalConditionGDNodes = RectangleCollisionUtil.getInstance()
    self.basicColorUtil_pGD0SpecialAnimationExternalConditionGDNodes = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD0SpecialAnimationExternalConditionGDNodes = SmallBasicColorCacheFactory.getInstance()
    self.touchScreenFactory_pGD0SpecialAnimationExternalConditionGDNodes = TouchScreenFactory.getInstance()
    self.touchMotionGestureFactory_pGD0SpecialAnimationExternalConditionGDNodes = TouchMotionGestureFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationExternalConditionGDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.gameTickTimeDelayHelper_pGD0SpecialAnimationExternalConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationExternalConditionGDNodes = SmallIntegerSingletonFactory.getInstance()
    self.groupLayerManagerListener_pGD0SpecialAnimationExternalConditionGDNodes = GroupLayerManagerListener.getInstance()
    self.gameGlobalsFactory_pGD0SpecialAnimationExternalConditionGDNodes = GameGlobalsFactory.getInstance()
    self.gdNodes_pGD0SpecialAnimationExternalConditionGDNodes = GDNodeUtil.getInstance():getOrCreateInstance(0)
    self.gdNodeStatsFactory_pGD0SpecialAnimationExternalConditionGDNodes = GDNodeStatsFactory.getInstance()
    self.gdUtil_pGD0SpecialAnimationExternalConditionGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD0SpecialAnimationExternalConditionGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD0SpecialAnimationExternalConditionGDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD0SpecialAnimationExternalConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD0SpecialAnimationExternalConditionGDNodes = GD0GDObjectsFactory.getInstance()
    self.imageResources_pGD0SpecialAnimationExternalConditionGDNodes = GD0SpecialAnimationImageResources.getInstance()
end


function GD0SpecialAnimationExternalConditionGDNodes.getInstance()
        if rawequal(GD0SpecialAnimationExternalConditionGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD0SpecialAnimationExternalConditionGDNodes.instance_f = GD0SpecialAnimationExternalConditionGDNodes.new()
        end
        return GD0SpecialAnimationExternalConditionGDNodes.instance_f
end


function GD0SpecialAnimationExternalConditionGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD0SpecialAnimationExternalConditionGDNodes._init_fields(self)
        -- super(...) made self above
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            local scale = GD0LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = 1.0
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
    return self
end

function GD0SpecialAnimationExternalConditionGDNodes.new(...)
    local self = setmetatable({}, GD0SpecialAnimationExternalConditionGDNodes)
    GD0SpecialAnimationExternalConditionGDNodes._jinit(self, ...)
    return self
end

GD0SpecialAnimationExternalConditionGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD0SpecialAnimationExternalConditionGDNodes

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD1SpecialAnimationExternalConditionGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD1SpecialAnimationExternalConditionGDNodes"] = GD1SpecialAnimationExternalConditionGDNodes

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
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDRGameInputProcessor = java_lazy("org.allbinary.game.input.GDRGameInputProcessor")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDNodes = java_lazy("org.allbinary.game.layout.GDNodes")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDNodeUtil = java_lazy("org.allbinary.game.layout.GDNodeUtil")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchScreenFactory = java_lazy("org.allbinary.input.motion.button.TouchScreenFactory")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local RectangleCollisionUtil = java_lazy("org.allbinary.math.RectangleCollisionUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GenericOperatingSystem = java_lazy("org.allbinary.logic.system.os.GenericOperatingSystem")
local OperatingSystemFactory = java_lazy("org.allbinary.logic.system.os.OperatingSystemFactory")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local NullRunnable = java_lazy("org.allbinary.thread.NullRunnable")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD1GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD1GDObjectsFactory")
local GD1SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationGlobals")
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

--LayoutExternalCondition name=Title
-- class table GD1SpecialAnimationExternalConditionGDNodes is declared before the requires
GD1SpecialAnimationExternalConditionGDNodes.__index = GD1SpecialAnimationExternalConditionGDNodes
GD1SpecialAnimationExternalConditionGDNodes.className = "GD1SpecialAnimationExternalConditionGDNodes"
GD1SpecialAnimationExternalConditionGDNodes.javaClassName = "org.allbinary.game.canvas.GD1SpecialAnimationExternalConditionGDNodes"
setmetatable(GD1SpecialAnimationExternalConditionGDNodes, {__index = SpecialAnimation})

function GD1SpecialAnimationExternalConditionGDNodes:_init_fields()
    self.stringUtil_pGD1SpecialAnimationExternalConditionGDNodes = StringUtil.getInstance()
    self.nullUtil_pGD1SpecialAnimationExternalConditionGDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD1SpecialAnimationExternalConditionGDNodes = ArrayUtil.getInstance()
    self.rectangleCollisionUtil_pGD1SpecialAnimationExternalConditionGDNodes = RectangleCollisionUtil.getInstance()
    self.basicColorUtil_pGD1SpecialAnimationExternalConditionGDNodes = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD1SpecialAnimationExternalConditionGDNodes = SmallBasicColorCacheFactory.getInstance()
    self.touchScreenFactory_pGD1SpecialAnimationExternalConditionGDNodes = TouchScreenFactory.getInstance()
    self.touchMotionGestureFactory_pGD1SpecialAnimationExternalConditionGDNodes = TouchMotionGestureFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationExternalConditionGDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.gameTickTimeDelayHelper_pGD1SpecialAnimationExternalConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationExternalConditionGDNodes = SmallIntegerSingletonFactory.getInstance()
    self.groupLayerManagerListener_pGD1SpecialAnimationExternalConditionGDNodes = GroupLayerManagerListener.getInstance()
    self.gameGlobalsFactory_pGD1SpecialAnimationExternalConditionGDNodes = GameGlobalsFactory.getInstance()
    self.gdNodes_pGD1SpecialAnimationExternalConditionGDNodes = GDNodeUtil.getInstance():getOrCreateInstance(1)
    self.gdNodeStatsFactory_pGD1SpecialAnimationExternalConditionGDNodes = GDNodeStatsFactory.getInstance()
    self.gdUtil_pGD1SpecialAnimationExternalConditionGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD1SpecialAnimationExternalConditionGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD1SpecialAnimationExternalConditionGDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD1SpecialAnimationExternalConditionGDNodes = GD1SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD1SpecialAnimationExternalConditionGDNodes = GD1GDObjectsFactory.getInstance()
    self.imageResources_pGD1SpecialAnimationExternalConditionGDNodes = GD1SpecialAnimationImageResources.getInstance()
end


function GD1SpecialAnimationExternalConditionGDNodes.getInstance()
        if rawequal(GD1SpecialAnimationExternalConditionGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD1SpecialAnimationExternalConditionGDNodes.instance_f = GD1SpecialAnimationExternalConditionGDNodes.new()
        end
        return GD1SpecialAnimationExternalConditionGDNodes.instance_f
end


function GD1SpecialAnimationExternalConditionGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD1SpecialAnimationExternalConditionGDNodes._init_fields(self)
        -- super(...) made self above
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            local scale = GD1LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
    return self
end

function GD1SpecialAnimationExternalConditionGDNodes.new(...)
    local self = setmetatable({}, GD1SpecialAnimationExternalConditionGDNodes)
    GD1SpecialAnimationExternalConditionGDNodes._jinit(self, ...)
    return self
end

GD1SpecialAnimationExternalConditionGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD1SpecialAnimationExternalConditionGDNodes

</xsl:text>
</xsl:template>
</xsl:stylesheet>
