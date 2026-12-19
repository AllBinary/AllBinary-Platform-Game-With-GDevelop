<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:text>--instancesAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.animation.image

local GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = {}
package.loaded["org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"] = GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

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
local Font = java_lazy("javax.microedition.lcdui.Font")
local AnimationBehaviorFactory = java_lazy("org.allbinary.animation.AnimationBehaviorFactory")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local AnimationInterfaceFactoryInterfaceComposite = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite")
local BaseAnimationInterfaceFactoryInterfaceComposite = java_lazy("org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite")
local IndexedAnimationBehaviorFactory = java_lazy("org.allbinary.animation.IndexedAnimationBehaviorFactory")
local NullRotationAnimationFactory = java_lazy("org.allbinary.animation.NullRotationAnimationFactory")
local ProceduralAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local BasicAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.BasicAnimationInterfaceFactoryInterface")
local SliderAnimationInterfaceFactory = java_lazy("org.allbinary.animation.compound.SliderAnimationInterfaceFactory")
local SimultaneousCompoundIndexedAnimationInterfaceFactory = java_lazy("org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory")
local BaseResourceAnimationInterfaceFactoryInterfaceFactory = require("org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory")
local LazyImageRotationAnimationFactory = java_lazy("org.allbinary.animation.image.LazyImageRotationAnimationFactory")
local AllBinaryJ2SEImageRotationAnimationFactory = java_lazy("org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory")
local OneRowSpriteIndexedAnimationFactory = java_lazy("org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory")
local CustomTextAnimationFactory = java_lazy("org.allbinary.animation.text.CustomTextAnimationFactory")
local CustomTextBoxIndexedAnimationFactory = java_lazy("org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory")
local GDGlobalSpecialAnimationResources = java_lazy("org.allbinary.game.canvas.GDGlobalSpecialAnimationResources")
local ResourceLoadingLevelFactory = java_lazy("org.allbinary.game.resource.ResourceLoadingLevelFactory")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GraphicsFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GraphicsFeatureFactory")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local PrimitiveIntUtil = java_lazy("org.allbinary.logic.math.PrimitiveIntUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LogFactory = java_lazy("org.allbinary.logic.communication.log.LogFactory")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local StdUtil = java_lazy("org.allbinary.logic.StdUtil")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")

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

-- class table GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory is declared before the requires
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.__index = GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.className = "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.javaClassName = "org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
setmetatable(GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, {__index = BaseResourceAnimationInterfaceFactoryInterfaceFactory})

function GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:_init_fields()
    self.pointFactory_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = PointFactory.getInstance()
    self.specialAnimationResources_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GDGlobalSpecialAnimationResources.getInstance()
    self.scale = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
    self.NaN = 0
    self.angleIncrement_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1
    self.sequenceArray_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = {jt = "I", -(1)}
end


function GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._jinit(self)
    java_super_init(BaseResourceAnimationInterfaceFactoryInterfaceFactory, self, "Game Image Animations", StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable())
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._init_fields(self)
        -- super(...) made self above
    return self
end

function GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new(...)
    local self = setmetatable({}, GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._jinit(self, ...)
    return self
end


-- throws Exception
function GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init_j1(level)
        self:init(ImageCacheFactory.getInstance(), level)
end


-- throws Exception
function GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init_j2(imageCache, level)
        if self:isInitialized() then
            return
        end
        local try_ok, try_error, try_value = pcall(function()
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init", 1)(self, level)
end
function GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init(...)
    local count = select("#", ...)
    if count == 1 then return self:init_j1(...) end
    if count == 2 then return self:init_j2(...) end
    local parent = getmetatable(GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory).__index
    if parent.init then return parent.init(self, ...) end
    error("No method init takes " .. count .. " arguments")
end
GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init__jdispatcher = GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init


function GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:isLoadingLevel(level)
        if rawequal(level, ResourceLoadingLevelFactory.getInstance().LOAD_GAME:getLevel()) then
            return true
        else
            return java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1)(self, level)
        end
end
java_overload(GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:isFeature()
        local features = Features.getInstance()
        if features:isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) and features:isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) and not (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) then
            return true
        else
            return false
        end
end
java_overload(GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isFeature", 0, nil, "")


-- throws Exception
function GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:addRectangles()
end
java_overload(GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "addRectangles", 0, nil, "")

return GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:text>
</xsl:template>
</xsl:stylesheet>
