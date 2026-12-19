<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDCustomGameLayer = {}
package.loaded["org.allbinary.game.layer.GDCustomGameLayer"] = GDCustomGameLayer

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

local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local TiledLayer = java_lazy("javax.microedition.lcdui.game.TiledLayer")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local Animation = java_lazy("org.allbinary.animation.Animation")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local IndexedAnimationInterface = java_lazy("org.allbinary.animation.IndexedAnimationInterface")
local BasicAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.BasicAnimationInterfaceFactoryInterface")
local ProceduralAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local TextInterface = java_lazy("org.allbinary.animation.text.TextInterface")
local Direction = java_lazy("org.allbinary.direction.Direction")
local DirectionFactory = java_lazy("org.allbinary.direction.DirectionFactory")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local GameTypeFactory = java_lazy("org.allbinary.game.GameTypeFactory")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local InputFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.InputFeatureFactory")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GroupCommonFactory = java_lazy("org.allbinary.game.identification.GroupCommonFactory")
local GDSliderAnimationBehavior = java_lazy("org.allbinary.game.layer.form.GDSliderAnimationBehavior")
local GDTextInputAnimationBehavior = java_lazy("org.allbinary.game.layer.form.GDTextInputAnimationBehavior")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local GameInputProcessorUtil = java_lazy("org.allbinary.game.input.GameInputProcessorUtil")
local GameKeyEventSourceInterface = java_lazy("org.allbinary.game.input.GameKeyEventSourceInterface")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local PlayerGameInput = java_lazy("org.allbinary.game.input.PlayerGameInput")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local GameKeyEventHandler = java_lazy("org.allbinary.game.input.event.GameKeyEventHandler")
local Special1GameInputProcessor = java_lazy("org.allbinary.game.layer.special.Special1GameInputProcessor")
local Special2GameInputProcessor = java_lazy("org.allbinary.game.layer.special.Special2GameInputProcessor")
local SpecialFireGameInputProcessor = java_lazy("org.allbinary.game.layer.special.SpecialFireGameInputProcessor")
local SpecialLeftGameInputProcessor = java_lazy("org.allbinary.game.layer.special.SpecialLeftGameInputProcessor")
local SpecialRightGameInputProcessor = java_lazy("org.allbinary.game.layer.special.SpecialRightGameInputProcessor")
local SpecialUpGameInputProcessor = java_lazy("org.allbinary.game.layer.special.SpecialUpGameInputProcessor")
local TempMapMovementBehavior = java_lazy("org.allbinary.game.layer.special.TempMapMovementBehavior")
local TempMovementBehaviorFactory = java_lazy("org.allbinary.game.layer.special.TempMovementBehaviorFactory")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local RemoteInfo = java_lazy("org.allbinary.game.multiplayer.layer.RemoteInfo")
local BasicAccelerationProperties = java_lazy("org.allbinary.game.physics.acceleration.BasicAccelerationProperties")
local VelocityProperties = java_lazy("org.allbinary.game.physics.velocity.VelocityProperties")
local StaticTileLayerIntoPositionViewPosition = java_lazy("org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local BasicGeographicMapUtil = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCellType = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellType")
local GeographicMapCompositeInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")
local GeographicMapEventHandler = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapEventHandler")
local SimpleGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local ViewPosition = java_lazy("org.allbinary.view.ViewPosition")
local ViewPositionBase = java_lazy("org.allbinary.view.ViewPositionBase")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
</xsl:text><xsl:for-each select="layouts"><xsl:text>local GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil")
</xsl:text></xsl:for-each><xsl:text>local GDGameLayer = require("org.allbinary.game.layer.GDGameLayer")
local TopViewCharacterInterface = require("org.allbinary.game.behavior.topview.TopViewCharacterInterface")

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

-- class table GDCustomGameLayer is declared before the requires
GDCustomGameLayer.__index = GDCustomGameLayer
GDCustomGameLayer.className = "GDCustomGameLayer"
GDCustomGameLayer.javaClassName = "org.allbinary.game.layer.GDCustomGameLayer"
setmetatable(GDCustomGameLayer, {__index = GDGameLayer})
GDCustomGameLayer.java_implements = " TopViewCharacterInterface "
GDCustomGameLayer.java_interfaces = function() return {TopViewCharacterInterface} end

function GDCustomGameLayer:_init_fields()
    self.basicGeographicMapUtil_pGDCustomGameLayer = BasicGeographicMapUtil.getInstance()
    self.gdBehaviorUtil_pGDCustomGameLayer = GDBehaviorUtil.getInstance()
    self.gdUtil_pGDCustomGameLayer = GDUtil.getInstance()
    self.gameGlobals_pGDCustomGameLayer = GDGameGlobals.getInstance()
    self.groupCommonFactory_pGDCustomGameLayer = GroupCommonFactory.getInstance()
    if self.scale_pGDCustomGameLayer == nil then self.scale_pGDCustomGameLayer = 0.0 end
end


function GDCustomGameLayer._jinit(self, layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior)
    java_super_init(GDGameLayer, self, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, VelocityProperties.new(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior)
    GDCustomGameLayer._init_fields(self)
        -- super(...) made self above
        local features = Features.getInstance()
        local openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        local isThreed = false
        if features:isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features:isFeature(openGLFeatureFactory.OPENGL_3D) then
            isThreed = true
        end
</xsl:text><xsl:for-each select="layouts"><xsl:text>        if rawequal(layoutIndex, </xsl:text><xsl:value-of select="position()-1"/><xsl:text>) then
            self:handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>()
            self.scale_pGDCustomGameLayer = GDConfig.getInstance():getScaleThreed(GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil.getInstance().scale)
        end
</xsl:text></xsl:for-each><xsl:text>    return self
end

function GDCustomGameLayer.new(...)
    local self = setmetatable({}, GDCustomGameLayer)
    GDCustomGameLayer._jinit(self, ...)
    return self
end


function GDCustomGameLayer:onMeasure()
        local textInterface = (self.initIndexedAnimationInterfaceArrayP[1])
        self.gdObject.width = java_int((textInterface:getWidth() / self.scale_pGDCustomGameLayer))
        self.gdObject.height = textInterface:getFontHeight()
        self:setWidth(self.gdObject.width)
        self:setHeight(self.gdObject.height)
end
java_overload(GDCustomGameLayer, "onMeasure", 0, nil, "")


function GDCustomGameLayer:upp()
end
java_overload(GDCustomGameLayer, "upp", 0, nil, "")


function GDCustomGameLayer:leftp()
end
java_overload(GDCustomGameLayer, "leftp", 0, nil, "")


function GDCustomGameLayer:rightp()
end
java_overload(GDCustomGameLayer, "rightp", 0, nil, "")


-- throws Exception
function GDCustomGameLayer:reset()
end
java_overload(GDCustomGameLayer, "reset", 0, nil, "")


function GDCustomGameLayer:terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, dx, dy)
end
java_overload(GDCustomGameLayer, "terrainMove", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and type(java_a3) == "number" and type(java_a4) == "number" end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,INT:,INT:")


-- throws Exception
function GDCustomGameLayer:terrainEvent(dx, dy, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
end
java_overload(GDCustomGameLayer, "terrainEvent", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) and (java_a4 == nil or (type(java_a4) == "table" and getmetatable(java_a4) == nil and java_a4.jt == nil and (java_a4[1] == nil or type(java_a4[1]) == "table"))) and (java_a5 == nil or java_is(java_a5, "GeographicMapCellPosition")) end, "INT:,INT:,ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:GeographicMapCellPosition")


function GDCustomGameLayer:setValue(value)
        ;(self:getDimensionalBehavior():getAnimationBehavior()):setValue(value)
end
java_overload(GDCustomGameLayer, "setValue", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDCustomGameLayer:Value()
        return (self:getDimensionalBehavior():getAnimationBehavior()):Value()
end
java_overload(GDCustomGameLayer, "Value", 0, nil, "")
</xsl:text><xsl:for-each select="layouts"><xsl:text>

function GDCustomGameLayer:handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>()
end
java_overload(GDCustomGameLayer, "handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>", 0, nil, "")
</xsl:text></xsl:for-each><xsl:text>
return GDCustomGameLayer

</xsl:text>
</xsl:template></xsl:stylesheet>
