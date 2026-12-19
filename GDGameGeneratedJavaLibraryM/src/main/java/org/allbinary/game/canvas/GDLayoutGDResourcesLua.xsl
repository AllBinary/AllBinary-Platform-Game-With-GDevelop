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

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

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
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local AnimationInterfaceFactoryInterfaceComposite = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite")
local </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = java_lazy("org.allbinary.animation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite")
local BasicAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.BasicAnimationInterfaceFactoryInterface")
local ProceduralAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local RotationAnimationFactory = java_lazy("org.allbinary.animation.RotationAnimationFactory")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = java_lazy("org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local SliderAnimationInterfaceFactory = java_lazy("org.allbinary.animation.compound.SliderAnimationInterfaceFactory")
local NullAnimationFactory = java_lazy("org.allbinary.animation.NullAnimationFactory")
local NullRotationAnimationFactory = java_lazy("org.allbinary.animation.NullRotationAnimationFactory")
local CustomTextAnimationFactory = java_lazy("org.allbinary.animation.text.CustomTextAnimationFactory")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDCustomGameLayerFactory = java_lazy("org.allbinary.game.layer.GDCustomGameLayerFactory")
local Group = java_lazy("org.allbinary.game.identification.Group")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDSingleAnimationBehaviorFactory = java_lazy("org.allbinary.game.layer.GDSingleAnimationBehaviorFactory")
local GDIndividualAnimationBehaviorFactory = java_lazy("org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory")
local GDAnimationBehaviorBase = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBase")
local GDAnimationBehaviorBaseFactory = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBaseFactory")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")
local GDRectOnlyPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing")
local GDPrimitiveDrawingLinesOnly = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")
local GDPrimitiveDrawingLinesOnlyAnimationFactory = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory")
local GDPrimitiveDrawingAnimationFactory = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory")
local GDRectOnlyPrimitiveDrawingAnimationFactory = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory")
local GDSoftJoystickAnimationBehaviorBaseFactory = java_lazy("org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory")
local GDSliderAnimationBehaviorFactory = java_lazy("org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory")
local GDTextInputAnimationBehaviorFactory = java_lazy("org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory")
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
local ScaleProperties = java_lazy("org.allbinary.media.ScaleProperties")
local GDRotationBehaviorFactory = java_lazy("org.allbinary.game.layer.GDRotationBehaviorFactory")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local NullGDGameLayerFactory = java_lazy("org.allbinary.game.layer.NullGDGameLayerFactory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")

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

--LayoutGDResources name=Phase1
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, {__index = SpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:_init_fields()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = SmallBasicColorCacheFactory.getInstance()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
    self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList = BasicArrayListD.new()
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = nil end
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate()
        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.new()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources._init_fields(self)
        -- super(...) made self above
        self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        local scale = GDConfig.getInstance():getScaleThreed(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale)
        self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:init(0)
        local colorAsInt = 0
        local basicColor = nil
        local size = 0
        local animationInterfaceFactoryInterfaceComposite1 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER1_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite1 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER1_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER1_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER1_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite2 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER2_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite2 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER2_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER2_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER2_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite3 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER3_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite3 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER3_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER3_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER3_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite4 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SHIP_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite4 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SHIP_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SHIP_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SHIP_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite5 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite5 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite6 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BULLET_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite6:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite6 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BULLET_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite6:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BULLET_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BULLET_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite7 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.LEFT_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite7:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite7 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.LEFT_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite7:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.LEFT_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.LEFT_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite8 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.RIGHT_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite8:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite8 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.RIGHT_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite8:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.RIGHT_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.RIGHT_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite9 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.FIRE_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite9:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite9 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.FIRE_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite9:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.FIRE_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.FIRE_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite10 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORETEXT_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite10:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite10 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite10:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORETEXT_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORETEXT_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getARGB(255, 255, 255, 255)
        basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getAndOrCreate(colorAsInt)
        local </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[1]
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo:setWidth(java_int((</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale)))
        self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo:setHeight(java_int((</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory:getHeight())))
        self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory = (function()
            local o = GDCustomGameLayerFactory.new and GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()) or setmetatable({}, {__index = GDCustomGameLayerFactory})
            self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
            

            function o:init(gdObject, scaleX, scaleY)
                local customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[1]
                gdObject.width = java_int((</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale))
                gdObject.height = java_int((customTextAnimationFactory:getHeight()))
                local rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.ZERO_ZERO, java_int((self.layerInfo:getWidth())), java_int((self.layerInfo:getHeight())))
                return rectangle
            end
            java_overload(o, "init", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:")
            return o
        end)()
        local animationInterfaceFactoryInterfaceComposite11 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORENUM_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite11:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite11 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORENUM_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite11:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORENUM_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORENUM_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getARGB(255, 255, 255, 255)
        basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getAndOrCreate(colorAsInt)
        local </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[1]
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo:setWidth(java_int((</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale)))
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo:setHeight(java_int((</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory:getHeight())))
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory = (function()
            local o = GDCustomGameLayerFactory.new and GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()) or setmetatable({}, {__index = GDCustomGameLayerFactory})
            self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
            

            function o:init(gdObject, scaleX, scaleY)
                local customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[1]
                gdObject.width = java_int((</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale))
                gdObject.height = java_int((customTextAnimationFactory:getHeight()))
                local rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.ZERO_ZERO, java_int((self.layerInfo:getWidth())), java_int((self.layerInfo:getHeight())))
                return rectangle
            end
            java_overload(o, "init", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:")
            return o
        end)()
        local animationInterfaceFactoryInterfaceComposite12 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite12:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite12 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite12:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite13 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMB_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite13:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite13 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMB_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite13:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMB_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMB_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite14 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.COUNT_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite14:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite14 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.COUNT_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite14:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.COUNT_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.COUNT_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getARGB(255, 255, 255, 255)
        basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getAndOrCreate(colorAsInt)
        local </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[1]
        </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo:setWidth(java_int((</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale)))
        self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo:setHeight(java_int((</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory:getHeight())))
        self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory = (function()
            local o = GDCustomGameLayerFactory.new and GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()) or setmetatable({}, {__index = GDCustomGameLayerFactory})
            self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
            

            function o:init(gdObject, scaleX, scaleY)
                local customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[1]
                gdObject.width = java_int((</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale))
                gdObject.height = java_int((customTextAnimationFactory:getHeight()))
                local rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.ZERO_ZERO, java_int((self.layerInfo:getWidth())), java_int((self.layerInfo:getHeight())))
                return rectangle
            end
            java_overload(o, "init", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:")
            return o
        end)()
        local animationInterfaceFactoryInterfaceComposite15 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMBTEXTNUM_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite15:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite15 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite15:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMBTEXTNUM_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMBTEXTNUM_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getARGB(255, 255, 255, 255)
        basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getAndOrCreate(colorAsInt)
        local </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[1]
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo:setWidth(java_int((</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale)))
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo:setHeight(java_int((</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory:getHeight())))
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory = (function()
            local o = GDCustomGameLayerFactory.new and GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()) or setmetatable({}, {__index = GDCustomGameLayerFactory})
            self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
            

            function o:init(gdObject, scaleX, scaleY)
                local customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[1]
                gdObject.width = java_int((</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale))
                gdObject.height = java_int((customTextAnimationFactory:getHeight()))
                local rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.ZERO_ZERO, java_int((self.layerInfo:getWidth())), java_int((self.layerInfo:getHeight())))
                return rectangle
            end
            java_overload(o, "init", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:")
            return o
        end)()
        local animationInterfaceFactoryInterfaceComposite16 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BASE_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite16:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite16 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BASE_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite16:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BASE_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BASE_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList:add(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory)
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList:add(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory)
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList:add(self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory)
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources._jinit(self, ...)
    return self
end

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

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
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local AnimationInterfaceFactoryInterfaceComposite = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite")
local BaseAnimationInterfaceFactoryInterfaceComposite = java_lazy("org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite")
local BasicAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.BasicAnimationInterfaceFactoryInterface")
local ProceduralAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local RotationAnimationFactory = java_lazy("org.allbinary.animation.RotationAnimationFactory")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = java_lazy("org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local SliderAnimationInterfaceFactory = java_lazy("org.allbinary.animation.compound.SliderAnimationInterfaceFactory")
local NullAnimationFactory = java_lazy("org.allbinary.animation.NullAnimationFactory")
local NullRotationAnimationFactory = java_lazy("org.allbinary.animation.NullRotationAnimationFactory")
local CustomTextAnimationFactory = java_lazy("org.allbinary.animation.text.CustomTextAnimationFactory")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDCustomGameLayerFactory = java_lazy("org.allbinary.game.layer.GDCustomGameLayerFactory")
local Group = java_lazy("org.allbinary.game.identification.Group")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDSingleAnimationBehaviorFactory = java_lazy("org.allbinary.game.layer.GDSingleAnimationBehaviorFactory")
local GDIndividualAnimationBehaviorFactory = java_lazy("org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory")
local GDAnimationBehaviorBase = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBase")
local GDAnimationBehaviorBaseFactory = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBaseFactory")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")
local GDRectOnlyPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing")
local GDPrimitiveDrawingLinesOnly = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")
local GDPrimitiveDrawingLinesOnlyAnimationFactory = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory")
local GDPrimitiveDrawingAnimationFactory = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory")
local GDRectOnlyPrimitiveDrawingAnimationFactory = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory")
local GDSoftJoystickAnimationBehaviorBaseFactory = java_lazy("org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory")
local GDSliderAnimationBehaviorFactory = java_lazy("org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory")
local GDTextInputAnimationBehaviorFactory = java_lazy("org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory")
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
local ScaleProperties = java_lazy("org.allbinary.media.ScaleProperties")
local GDRotationBehaviorFactory = java_lazy("org.allbinary.game.layer.GDRotationBehaviorFactory")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local NullGDGameLayerFactory = java_lazy("org.allbinary.game.layer.NullGDGameLayerFactory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")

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

--LayoutGDResources name=</xsl:text><xsl:value-of select="$name3"/><xsl:text>
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, {__index = SpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:_init_fields()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = SmallBasicColorCacheFactory.getInstance()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
    self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new()
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays = nil end
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate()
        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.new()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources._init_fields(self)
        -- super(...) made self above
        self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        local scale = GDConfig.getInstance():getScaleThreed(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale)
        self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:init(1)
        local colorAsInt = 0
        local basicColor = nil
        local size = 0
        local animationInterfaceFactoryInterfaceComposite1 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite1 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList = BasicArrayListD.new()
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        local animationInterfaceFactoryInterfaceComposite2 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.TITLE_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite2 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.TITLE_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.TITLE_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.TITLE_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getARGB(255, 178, 0, 0)
        basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getAndOrCreate(colorAsInt)
        local </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[1]
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo:setWidth(java_int((</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale)))
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo:setHeight(java_int((</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory:getHeight())))
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = (function()
            local o = GDCustomGameLayerFactory.new and GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()) or setmetatable({}, {__index = GDCustomGameLayerFactory})
            self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
            

            function o:init(gdObject, scaleX, scaleY)
                local customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[1]
                gdObject.width = java_int((</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale))
                gdObject.height = java_int((customTextAnimationFactory:getHeight()))
                local rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.ZERO_ZERO, java_int((self.layerInfo:getWidth())), java_int((self.layerInfo:getHeight())))
                return rectangle
            end
            java_overload(o, "init", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:")
            return o
        end)()
        local animationInterfaceFactoryInterfaceComposite3 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite3 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getARGB(255, 250, 251, 133)
        basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getAndOrCreate(colorAsInt)
        local </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[1]
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo:setWidth(java_int((</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale)))
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo:setHeight(java_int((</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory:getHeight())))
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = (function()
            local o = GDCustomGameLayerFactory.new and GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()) or setmetatable({}, {__index = GDCustomGameLayerFactory})
            self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
            

            function o:init(gdObject, scaleX, scaleY)
                local customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[1]
                gdObject.width = java_int((</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale))
                gdObject.height = java_int((customTextAnimationFactory:getHeight()))
                local rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.ZERO_ZERO, java_int((self.layerInfo:getWidth())), java_int((self.layerInfo:getHeight())))
                return rectangle
            end
            java_overload(o, "init", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:")
            return o
        end)()
        local animationInterfaceFactoryInterfaceComposite4 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION2_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite4 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION2_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION2_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getARGB(255, 145, 218, 76)
        basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getAndOrCreate(colorAsInt)
        local </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[1]
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo:setWidth(java_int((</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale)))
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo:setHeight(java_int((</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory:getHeight())))
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = (function()
            local o = GDCustomGameLayerFactory.new and GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()) or setmetatable({}, {__index = GDCustomGameLayerFactory})
            self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
            

            function o:init(gdObject, scaleX, scaleY)
                local customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[1]
                gdObject.width = java_int((</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale))
                gdObject.height = java_int((customTextAnimationFactory:getHeight()))
                local rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.ZERO_ZERO, java_int((self.layerInfo:getWidth())), java_int((self.layerInfo:getHeight())))
                return rectangle
            end
            java_overload(o, "init", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:")
            return o
        end)()
        local animationInterfaceFactoryInterfaceComposite5 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1B_ANIMATION_NAME)
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5:getAnimationInterfaceFactoryInterfaceArray()
        local baseAnimationInterfaceFactoryInterfaceComposite5 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME))
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5:getBasicAnimationInterfaceFactoryInterfaceArray()
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangle(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1B_RECTANGLE_NAME)
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getRectangleArrayOfArrays(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1B_ANIMATION_NAME)
        local </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getARGB(255, 250, 251, 133)
        basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:getAndOrCreate(colorAsInt)
        local </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[1]
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo:setWidth(java_int((</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale)))
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo:setHeight(java_int((</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory:getHeight())))
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = (function()
            local o = GDCustomGameLayerFactory.new and GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList, {self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface}, </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()) or setmetatable({}, {__index = GDCustomGameLayerFactory})
            self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance()
            

            function o:init(gdObject, scaleX, scaleY)
                local customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[1]
                gdObject.width = java_int((</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory:getWidth() / scale))
                gdObject.height = java_int((customTextAnimationFactory:getHeight()))
                local rectangle = Rectangle.new(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.ZERO_ZERO, java_int((self.layerInfo:getWidth())), java_int((self.layerInfo:getHeight())))
                return rectangle
            end
            java_overload(o, "init", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:")
            return o
        end)()
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources._jinit(self, ...)
    return self
end

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[16]/name"/>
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
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
