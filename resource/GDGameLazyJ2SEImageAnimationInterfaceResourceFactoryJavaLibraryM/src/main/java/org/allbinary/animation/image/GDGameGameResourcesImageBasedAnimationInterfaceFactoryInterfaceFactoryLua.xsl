<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:if test="number($GD_CURRENT_INDEX)=0">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:variable name="o6" select="$scene/objects[6]/name"/>
<xsl:variable name="o7" select="$scene/objects[7]/name"/>
<xsl:variable name="o8" select="$scene/objects[8]/name"/>
<xsl:variable name="o9" select="$scene/objects[9]/name"/>
<xsl:variable name="o10" select="$scene/objects[10]/name"/>
<xsl:variable name="o11" select="$scene/objects[11]/name"/>
<xsl:variable name="o12" select="$scene/objects[12]/name"/>
<xsl:variable name="o13" select="$scene/objects[13]/name"/>
<xsl:variable name="o14" select="$scene/objects[14]/name"/>
<xsl:variable name="o15" select="$scene/objects[15]/name"/>
<xsl:variable name="o16" select="$scene/objects[16]/name"/>
<xsl:text>--instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
-- Generated Code Do Not Modify
-- package org.allbinary.animation.image

local GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = {}
package.loaded["org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"] = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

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
local </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = java_lazy("org.allbinary.animation.</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite")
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
local GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil")
local GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources")
local ResourceLoadingLevelFactory = java_lazy("org.allbinary.game.resource.ResourceLoadingLevelFactory")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GraphicsFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GraphicsFeatureFactory")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local PrimitiveIntUtil = java_lazy("org.allbinary.logic.math.PrimitiveIntUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LogFactory = java_lazy("org.allbinary.logic.communication.log.LogFactory")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local ScaleProperties = java_lazy("org.allbinary.media.ScaleProperties")
local StdUtil = java_lazy("org.allbinary.logic.StdUtil")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = java_lazy("org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) &gt; 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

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

-- class table GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory is declared before the requires
GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.__index = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.className = "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.javaClassName = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
setmetatable(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, {__index = BaseResourceAnimationInterfaceFactoryInterfaceFactory})

function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:_init_fields()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = StringUtil.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = PointFactory.getInstance()
    self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
    self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
    self.halfScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = (self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) / 2.0
    self.scaleTouchButtons_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1.0
    self.animationScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1
    self.NaN = 0
    self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1
    self.sequenceArray_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = {jt = "I", -(1)}
end


function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._jinit(self)
    java_super_init(BaseResourceAnimationInterfaceFactoryInterfaceFactory, self, "Game Image Animations", StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable())
    GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._init_fields(self)
        -- super(...) made self above
    return self
end

function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._jinit(self, ...)
    return self
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init_j1(level)
        self:init(ImageCacheFactory.getInstance(), level)
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init_j2(imageCache, level)
        if self:isInitialized() then
            return
        end
        local try_ok, try_error, try_value = pcall(function()
            local gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
            self:add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o2"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o3"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o4"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o6"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o7"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o8"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o9"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextObjectAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextObjectAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o12"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o13"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextObjectAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextObjectAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o16"/><xsl:text>SpriteAnimations(imageCache)
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new(self:getHashtable(), self:getRectangleHashtable(), self:getRectangleArrayOfArraysHashtable()):init(-(1))
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init", 1)(self, level)
end
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init(...)
    local count = select("#", ...)
    if count == 1 then return self:init_j1(...) end
    if count == 2 then return self:init_j2(...) end
    local parent = getmetatable(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory).__index
    if parent.init then return parent.init(self, ...) end
    error("No method init takes " .. count .. " arguments")
end
GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init__jdispatcher = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 0, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[1]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[1]:getHeight(), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[1]:getHeight())
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o2"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 1, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[2]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[2]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[1]:getHeight(), </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[1]:getHeight())
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local hackScale = self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        local Invader21CollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((0.0 * hackScale)), java_int((0.0 * hackScale))), java_int((((48 - 0) + 0.0) * hackScale)), java_int((((48 - 0) + 0.0) * hackScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = Invader21CollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o2"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o3"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 2, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[3]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[3]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[1]:getHeight(), </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[1]:getHeight())
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local hackScale = self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        local Invader31CollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((0.0 * hackScale)), java_int((0.0 * hackScale))), java_int((((48 - 0) + 0.0) * hackScale)), java_int((((48 - 0) + 0.0) * hackScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = Invader31CollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o3"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o4"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 3, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[4]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[4]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[1]:getHeight())
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o4"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {(function()
            local o = LazyImageRotationAnimationFactory.new and LazyImageRotationAnimationFactory.new(1, 4, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[5]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[5]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true)) or setmetatable({}, {__index = LazyImageRotationAnimationFactory})
            

            function o:setInitialScale(scaleProperties)
                local scaleProperties1 = ScaleProperties.new()
                scaleProperties1.shouldScale = scaleProperties.shouldScale
                scaleProperties1.scaleX = java_div(scaleProperties.scaleX * 116, 100)
                scaleProperties1.scaleY = java_div(scaleProperties.scaleY * 116, 100)
                scaleProperties1.scaleWidth = java_div(scaleProperties.scaleWidth * 116, 100)
                scaleProperties1.scaleHeight = java_div(scaleProperties.scaleHeight * 116, 100)
                java_super(LazyImageRotationAnimationFactory, "setInitialScale", 1)(self, scaleProperties1)
            end
            java_overload(o, "setInitialScale", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ScaleProperties")) end, "ClassOrInterfaceType:ScaleProperties")
            return o
        end)()}
        local </xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), 1000, 600)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local autoScale = 1.0
        local newX = java_div((</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo:getWidth() * 1.44 - </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo:getWidth()), 2)
        local newY = java_div((</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo:getHeight() * 1.44 - </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo:getHeight()), 2)
        local BackgroundRotationCollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((newX * 3.0 * autoScale)), java_int((newY * 3.0 * autoScale))), java_int((</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo:getWidth() * 3 * autoScale)), java_int((</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo:getHeight() * 3 * autoScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = BackgroundRotationCollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o6"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 5, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[6]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[6]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o6"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[1]:getHeight(), </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[1]:getHeight())
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o6"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local hackScale = self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        local Bullet1CollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((0.0 * hackScale)), java_int((0.0 * hackScale))), java_int((((8 - 0) + 0.0) * hackScale)), java_int((((8 - 0) + 0.0) * hackScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = Bullet1CollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o6"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o7"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 6, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[7]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[7]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), 128, 128)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local autoScale = 1.0
        local newX = java_div((</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo:getWidth() * 1.44 - </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo:getWidth()), 2)
        local newY = java_div((</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo:getHeight() * 1.44 - </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo:getHeight()), 2)
        local LeftRotationCollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((newX * 3.0 * autoScale)), java_int((newY * 3.0 * autoScale))), java_int((</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo:getWidth() * 3 * autoScale)), java_int((</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo:getHeight() * 3 * autoScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = LeftRotationCollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o7"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o8"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 7, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[8]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[8]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o8"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), 128, 128)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o8"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local hackScale = self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        local Right1CollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((0.0 * hackScale)), java_int((0.0 * hackScale))), java_int((((512 - 0) + 0.0) * hackScale)), java_int((((512 - 0) + 0.0) * hackScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = Right1CollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o8"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o9"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 8, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[9]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[9]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), 128, 128)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local autoScale = 1.0
        local newX = java_div((</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo:getWidth() * 1.44 - </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo:getWidth()), 2)
        local newY = java_div((</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo:getHeight() * 1.44 - </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo:getHeight()), 2)
        local FireRotationCollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((newX * 3.0 * autoScale)), java_int((newY * 3.0 * autoScale))), java_int((</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo:getWidth() * 3 * autoScale)), java_int((</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo:getHeight() * 3 * autoScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = FireRotationCollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o9"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextObjectAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize = (java_idiv(20 * 3, 2))
        local </xsl:text><xsl:value-of select="$o10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {CustomTextAnimationFactory.new("SCORE:", </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())}
        local </xsl:text><xsl:value-of select="$o10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o10"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o10"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextObjectAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextObjectAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize = (java_idiv(20 * 3, 2))
        local </xsl:text><xsl:value-of select="$o11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {CustomTextAnimationFactory.new("00000", </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())}
        local </xsl:text><xsl:value-of select="$o11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o11"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o11"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextObjectAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o12"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 11, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[12]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[12]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o12"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[1]:getHeight(), </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[1]:getHeight())
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o12"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local hackScale = self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        local UFO1CollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((0.0 * hackScale)), java_int((0.0 * hackScale))), java_int((((64 - 0) + 0.0) * hackScale)), java_int((((64 - 0) + 0.0) * hackScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = UFO1CollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o12"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o13"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 12, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[13]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[13]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o13"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[1]:getHeight(), </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[1]:getHeight())
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o13"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local hackScale = self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        local Bomb1CollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((0.0 * hackScale)), java_int((0.0 * hackScale))), java_int((((16 - 0) + 0.0) * hackScale)), java_int((((16 - 0) + 0.0) * hackScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = Bomb1CollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o13"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextObjectAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize = (java_idiv(20 * 3, 2))
        local </xsl:text><xsl:value-of select="$o14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {CustomTextAnimationFactory.new("24", </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())}
        local </xsl:text><xsl:value-of select="$o14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o14"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o14"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextObjectAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextObjectAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize = (java_idiv(20 * 3, 2))
        local </xsl:text><xsl:value-of select="$o15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {CustomTextAnimationFactory.new("Text", </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())}
        local </xsl:text><xsl:value-of select="$o15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o15"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o15"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextObjectAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o16"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {LazyImageRotationAnimationFactory.new(1, 15, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[16]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[16]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))}
        local </xsl:text><xsl:value-of select="$o16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o16"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[1]:getHeight(), </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[1]:getHeight())
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local hackScale = self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        local Base1CollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((0.0 * hackScale)), java_int((0.0 * hackScale))), java_int((((5 - 0) + 0.0) * hackScale)), java_int((((8 - 0) + 0.0) * hackScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = Base1CollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o16"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:isLoadingLevel(level)
        if rawequal(level, ResourceLoadingLevelFactory.getInstance().LOAD_GAME:getLevel()) then
            return true
        else
            return java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1)(self, level)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:isFeature()
        local features = Features.getInstance()
        if features:isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) and features:isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) and not (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) then
            return true
        else
            return false
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isFeature", 0, nil, "")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:addRectangles()
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "addRectangles", 0, nil, "")

return GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:text>
</xsl:if>
<xsl:if test="number($GD_CURRENT_INDEX)=1">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:text>--instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
-- Generated Code Do Not Modify
-- package org.allbinary.animation.image

local GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = {}
package.loaded["org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"] = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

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
local GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil")
local GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources")
local ResourceLoadingLevelFactory = java_lazy("org.allbinary.game.resource.ResourceLoadingLevelFactory")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GraphicsFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GraphicsFeatureFactory")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local PrimitiveIntUtil = java_lazy("org.allbinary.logic.math.PrimitiveIntUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LogFactory = java_lazy("org.allbinary.logic.communication.log.LogFactory")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local ScaleProperties = java_lazy("org.allbinary.media.ScaleProperties")
local StdUtil = java_lazy("org.allbinary.logic.StdUtil")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = java_lazy("org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) &gt; 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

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

-- class table GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory is declared before the requires
GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.__index = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.className = "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.javaClassName = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
setmetatable(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, {__index = BaseResourceAnimationInterfaceFactoryInterfaceFactory})

function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:_init_fields()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = StringUtil.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = PointFactory.getInstance()
    self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
    self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
    self.halfScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = (self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) / 2.0
    self.scaleTouchButtons_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
    self.animationScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1
    self.NaN = 0
    self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1
    self.sequenceArray_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = {jt = "I", -(1)}
end


function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._jinit(self)
    java_super_init(BaseResourceAnimationInterfaceFactoryInterfaceFactory, self, "Game Image Animations", StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable())
    GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._init_fields(self)
        -- super(...) made self above
    return self
end

function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._jinit(self, ...)
    return self
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init_j1(level)
        self:init(ImageCacheFactory.getInstance(), level)
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init_j2(imageCache, level)
        if self:isInitialized() then
            return
        end
        local try_ok, try_error, try_value = pcall(function()
            local gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
            self:add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextObjectAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextObjectAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextObjectAnimations(imageCache)
            self:add</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextObjectAnimations(imageCache)
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new(self:getHashtable(), self:getRectangleHashtable(), self:getRectangleArrayOfArraysHashtable()):init(-(1))
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init", 1)(self, level)
end
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init(...)
    local count = select("#", ...)
    if count == 1 then return self:init_j1(...) end
    if count == 2 then return self:init_j2(...) end
    local parent = getmetatable(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory).__index
    if parent.init then return parent.init(self, ...) end
    error("No method init takes " .. count .. " arguments")
end
GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init__jdispatcher = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray = imageCache:getHashtableP():get(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if rawequal(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray, nil) then
            error(require("java.lang.Exception").new("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"), 0)
        else
            self.logUtil:putF("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray found", self, self.commonStrings.INIT)
        end
        local </xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {(function()
            local o = LazyImageRotationAnimationFactory.new and LazyImageRotationAnimationFactory.new(2, 0, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[1], </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[1]:getWidth(), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[1]:getHeight(), self.angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[1]/animations[1]/directions[1]/looping='true'">-(1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true)) or setmetatable({}, {__index = LazyImageRotationAnimationFactory})
            

            function o:setInitialScale(scaleProperties)
                local scaleProperties1 = ScaleProperties.new()
                scaleProperties1.shouldScale = scaleProperties.shouldScale
                scaleProperties1.scaleX = java_div(scaleProperties.scaleX * 116, 100)
                scaleProperties1.scaleY = java_div(scaleProperties.scaleY * 116, 100)
                scaleProperties1.scaleWidth = java_div(scaleProperties.scaleWidth * 116, 100)
                scaleProperties1.scaleHeight = java_div(scaleProperties.scaleHeight * 116, 100)
                java_super(LazyImageRotationAnimationFactory, "setInitialScale", 1)(self, scaleProperties1)
            end
            java_overload(o, "setInitialScale", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ScaleProperties")) end, "ClassOrInterfaceType:ScaleProperties")
            return o
        end)()}
        local </xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), 1077, 557)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo)
        local rectangleArrayOfArrays = java_new_array(nil, 1, 360)
        local hackScale = self.scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        local Background1CollisionMask = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(java_int((0.0 * hackScale)), java_int((0.0 * hackScale))), java_int((((2250 - 0) + 0.0) * hackScale)), java_int((((1500 - 0) + 0.0) * hackScale)))
        for index2 = 0, 1 - 1 do
            for index = 0, 360 - 1 do
                rectangleArrayOfArrays[index2 + 1][index + 1] = Background1CollisionMask
            end
        end
        self:addRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextObjectAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize = (java_idiv(34 * 3, 2))
        local </xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {CustomTextAnimationFactory.new("Mini Space Invaders", </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())}
        local </xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextObjectAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextObjectAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize = (java_idiv(20 * 3, 2))
        local </xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {CustomTextAnimationFactory.new("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())}
        local </xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextObjectAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextObjectAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize = (java_idiv(28 * 3, 2))
        local </xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {CustomTextAnimationFactory.new("Touch or press any key to start.", </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())}
        local </xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextObjectAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:add</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextObjectAnimations(imageCache)
        local </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize = (java_idiv(20 * 3, 2))
        local </xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = {CustomTextAnimationFactory.new("Mobile - Use touch controls", </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())}
        local </xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = java_new_array(nil, 0)
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        self:add(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        local </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:createXY(0, 0), </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize)
        self:addRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo)
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "add</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextObjectAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) end, "ClassOrInterfaceType:ImageCache")


function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:isLoadingLevel(level)
        if rawequal(level, ResourceLoadingLevelFactory.getInstance().LOAD_GAME:getLevel()) then
            return true
        else
            return java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1)(self, level)
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:isFeature()
        local features = Features.getInstance()
        if features:isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) and features:isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) and not (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) then
            return true
        else
            return false
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isFeature", 0, nil, "")


-- throws Exception
function GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:addRectangles()
end
java_overload(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "addRectangles", 0, nil, "")

return GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:text>
</xsl:if>
</xsl:template>
</xsl:stylesheet>
