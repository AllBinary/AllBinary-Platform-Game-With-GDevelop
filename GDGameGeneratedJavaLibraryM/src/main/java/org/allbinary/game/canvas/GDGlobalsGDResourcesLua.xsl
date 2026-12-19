<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGlobalsGDResources = {}
package.loaded["org.allbinary.game.canvas.GDGlobalsGDResources"] = GDGlobalsGDResources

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

local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local AnimationInterfaceFactoryInterfaceComposite = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite")
local BaseAnimationInterfaceFactoryInterfaceComposite = java_lazy("org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite")
local BasicAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.BasicAnimationInterfaceFactoryInterface")
local NullAnimationFactory = java_lazy("org.allbinary.animation.NullAnimationFactory")
local ProceduralAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local RotationAnimationFactory = java_lazy("org.allbinary.animation.RotationAnimationFactory")
local GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = java_lazy("org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local CustomTextAnimationFactory = java_lazy("org.allbinary.animation.text.CustomTextAnimationFactory")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDCustomGameLayerFactory = java_lazy("org.allbinary.game.layer.GDCustomGameLayerFactory")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDIndividualAnimationBehaviorFactory = java_lazy("org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory")
local GDAnimationBehaviorBase = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBase")
local GDAnimationBehaviorBaseFactory = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBaseFactory")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local GDRotationBehaviorFactory = java_lazy("org.allbinary.game.layer.GDRotationBehaviorFactory")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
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

-- class table GDGlobalsGDResources is declared before the requires
GDGlobalsGDResources.__index = GDGlobalsGDResources
GDGlobalsGDResources.className = "GDGlobalsGDResources"
GDGlobalsGDResources.javaClassName = "org.allbinary.game.canvas.GDGlobalsGDResources"
setmetatable(GDGlobalsGDResources, {__index = SpecialAnimation})

function GDGlobalsGDResources:_init_fields()
    self.basicColorUtil_pGDGlobalsGDResources = BasicColorUtil.getInstance()
    self.pointFactory_pGDGlobalsGDResources = PointFactory.getInstance()
    self.smallBasicColorCacheFactory_pGDGlobalsGDResources = SmallBasicColorCacheFactory.getInstance()
    self.gdUtil_pGDGlobalsGDResources = GDUtil.getInstance()
    self.gameGlobals_pGDGlobalsGDResources = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGDGlobalsGDResources = GDExtensionGDNodes.getInstance()
    self.specialAnimationResources_pGDGlobalsGDResources = GDGlobalSpecialAnimationResources.getInstance()
    self.animationInterfaceFactoryInterfaceFactory_pGDGlobalsGDResources = GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new()
end


-- throws Exception
function GDGlobalsGDResources.getInstanceOrCreate()
        if rawequal(GDGlobalsGDResources.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GDGlobalsGDResources.instance_f = GDGlobalsGDResources.new()
        end
        return GDGlobalsGDResources.instance_f
end


function GDGlobalsGDResources.getInstance()
        return GDGlobalsGDResources.instance_f
end


function GDGlobalsGDResources._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GDGlobalsGDResources._init_fields(self)
        -- super(...) made self above
        self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        local features = Features.getInstance()
        local openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        local isThreed = false
        if features:isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features:isFeature(openGLFeatureFactory.OPENGL_3D) then
            isThreed = true
        end
        self.animationInterfaceFactoryInterfaceFactory_pGDGlobalsGDResources:init(-(1))
        local scale = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
        local colorAsInt = 0
        local basicColor = nil
        local size = 0
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    return self
end

function GDGlobalsGDResources.new(...)
    local self = setmetatable({}, GDGlobalsGDResources)
    GDGlobalsGDResources._jinit(self, ...)
    return self
end

GDGlobalsGDResources.instance_f = NullUtil.getInstance().NULL_OBJECT

return GDGlobalsGDResources

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
