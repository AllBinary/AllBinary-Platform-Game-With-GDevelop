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

local GD0SpecialAnimationExternalOtherEventGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD0SpecialAnimationExternalOtherEventGDNodes"] = GD0SpecialAnimationExternalOtherEventGDNodes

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
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDObjectStrings = java_lazy("org.allbinary.game.layout.GDObjectStrings")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local SecondaryThreadPool = java_lazy("org.allbinary.thread.SecondaryThreadPool")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD0GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD0GDObjectsFactory")
local GD0SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationGDResources")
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

--LayoutExternalOtherEvent name=Phase1
-- class table GD0SpecialAnimationExternalOtherEventGDNodes is declared before the requires
GD0SpecialAnimationExternalOtherEventGDNodes.__index = GD0SpecialAnimationExternalOtherEventGDNodes
GD0SpecialAnimationExternalOtherEventGDNodes.className = "GD0SpecialAnimationExternalOtherEventGDNodes"
GD0SpecialAnimationExternalOtherEventGDNodes.javaClassName = "org.allbinary.game.canvas.GD0SpecialAnimationExternalOtherEventGDNodes"
setmetatable(GD0SpecialAnimationExternalOtherEventGDNodes, {__index = SpecialAnimation})

function GD0SpecialAnimationExternalOtherEventGDNodes:_init_fields()
    self.stringUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = StringUtil.getInstance()
    self.nullUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = ArrayUtil.getInstance()
    self.objectStrings_pGD0SpecialAnimationExternalOtherEventGDNodes = GDObjectStrings.getInstance()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationExternalOtherEventGDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationExternalOtherEventGDNodes = SmallIntegerSingletonFactory.getInstance()
    self.gdUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD0SpecialAnimationExternalOtherEventGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD0SpecialAnimationExternalOtherEventGDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD0SpecialAnimationExternalOtherEventGDNodes = GD0SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD0SpecialAnimationExternalOtherEventGDNodes = GD0GDObjectsFactory.getInstance()
    self.imageResources_pGD0SpecialAnimationExternalOtherEventGDNodes = GD0SpecialAnimationImageResources.getInstance()
    self.resources_pGD0SpecialAnimationExternalOtherEventGDNodes = GD0SpecialAnimationGDResources.getInstance()
end


function GD0SpecialAnimationExternalOtherEventGDNodes.getInstance()
        if rawequal(GD0SpecialAnimationExternalOtherEventGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD0SpecialAnimationExternalOtherEventGDNodes.instance_f = GD0SpecialAnimationExternalOtherEventGDNodes.new()
        end
        return GD0SpecialAnimationExternalOtherEventGDNodes.instance_f
end


function GD0SpecialAnimationExternalOtherEventGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD0SpecialAnimationExternalOtherEventGDNodes._init_fields(self)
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

function GD0SpecialAnimationExternalOtherEventGDNodes.new(...)
    local self = setmetatable({}, GD0SpecialAnimationExternalOtherEventGDNodes)
    GD0SpecialAnimationExternalOtherEventGDNodes._jinit(self, ...)
    return self
end

GD0SpecialAnimationExternalOtherEventGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD0SpecialAnimationExternalOtherEventGDNodes

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD1SpecialAnimationExternalOtherEventGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD1SpecialAnimationExternalOtherEventGDNodes"] = GD1SpecialAnimationExternalOtherEventGDNodes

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
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDObjectStrings = java_lazy("org.allbinary.game.layout.GDObjectStrings")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local SecondaryThreadPool = java_lazy("org.allbinary.thread.SecondaryThreadPool")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD1GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD1GDObjectsFactory")
local GD1SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationGDResources")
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

--LayoutExternalOtherEvent name=Title
-- class table GD1SpecialAnimationExternalOtherEventGDNodes is declared before the requires
GD1SpecialAnimationExternalOtherEventGDNodes.__index = GD1SpecialAnimationExternalOtherEventGDNodes
GD1SpecialAnimationExternalOtherEventGDNodes.className = "GD1SpecialAnimationExternalOtherEventGDNodes"
GD1SpecialAnimationExternalOtherEventGDNodes.javaClassName = "org.allbinary.game.canvas.GD1SpecialAnimationExternalOtherEventGDNodes"
setmetatable(GD1SpecialAnimationExternalOtherEventGDNodes, {__index = SpecialAnimation})

function GD1SpecialAnimationExternalOtherEventGDNodes:_init_fields()
    self.stringUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = StringUtil.getInstance()
    self.nullUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = ArrayUtil.getInstance()
    self.objectStrings_pGD1SpecialAnimationExternalOtherEventGDNodes = GDObjectStrings.getInstance()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationExternalOtherEventGDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationExternalOtherEventGDNodes = SmallIntegerSingletonFactory.getInstance()
    self.gdUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD1SpecialAnimationExternalOtherEventGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD1SpecialAnimationExternalOtherEventGDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD1SpecialAnimationExternalOtherEventGDNodes = GD1SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD1SpecialAnimationExternalOtherEventGDNodes = GD1GDObjectsFactory.getInstance()
    self.imageResources_pGD1SpecialAnimationExternalOtherEventGDNodes = GD1SpecialAnimationImageResources.getInstance()
    self.resources_pGD1SpecialAnimationExternalOtherEventGDNodes = GD1SpecialAnimationGDResources.getInstance()
end


function GD1SpecialAnimationExternalOtherEventGDNodes.getInstance()
        if rawequal(GD1SpecialAnimationExternalOtherEventGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD1SpecialAnimationExternalOtherEventGDNodes.instance_f = GD1SpecialAnimationExternalOtherEventGDNodes.new()
        end
        return GD1SpecialAnimationExternalOtherEventGDNodes.instance_f
end


function GD1SpecialAnimationExternalOtherEventGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD1SpecialAnimationExternalOtherEventGDNodes._init_fields(self)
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

function GD1SpecialAnimationExternalOtherEventGDNodes.new(...)
    local self = setmetatable({}, GD1SpecialAnimationExternalOtherEventGDNodes)
    GD1SpecialAnimationExternalOtherEventGDNodes._jinit(self, ...)
    return self
end

GD1SpecialAnimationExternalOtherEventGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD1SpecialAnimationExternalOtherEventGDNodes

</xsl:text>
</xsl:template>
</xsl:stylesheet>
