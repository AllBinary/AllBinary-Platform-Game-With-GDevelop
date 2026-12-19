<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDCustomGameLayerFactory = {}
package.loaded["org.allbinary.game.layer.GDCustomGameLayerFactory"] = GDCustomGameLayerFactory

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

local Animation = java_lazy("org.allbinary.animation.Animation")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local BasicAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.BasicAnimationInterfaceFactoryInterface")
local ProceduralAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GDCustomCollidableBehavior = java_lazy("org.allbinary.game.layer.special.GDCustomCollidableBehavior")
local GDCustomMaskCollidableBehavior = java_lazy("org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local RemoteInfo = java_lazy("org.allbinary.game.multiplayer.layer.RemoteInfo")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local GDGameLayerFactory = require("org.allbinary.game.layer.GDGameLayerFactory")
local GDCustomGameLayer = java_lazy("org.allbinary.game.layer.GDCustomGameLayer")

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

-- class table GDCustomGameLayerFactory is declared before the requires
GDCustomGameLayerFactory.__index = GDCustomGameLayerFactory
GDCustomGameLayerFactory.className = "GDCustomGameLayerFactory"
GDCustomGameLayerFactory.javaClassName = "org.allbinary.game.layer.GDCustomGameLayerFactory"
setmetatable(GDCustomGameLayerFactory, {__index = GDGameLayerFactory})

function GDCustomGameLayerFactory:_init_fields()
    if self.primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory == nil then self.primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory = nil end
    if self.width_pGDCustomGameLayerFactory == nil then self.width_pGDCustomGameLayerFactory = 0 end
    if self.height_pGDCustomGameLayerFactory == nil then self.height_pGDCustomGameLayerFactory = 0 end
end


function GDCustomGameLayerFactory._jinit(self, primitiveDrawingAnimationFactory, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory)
    java_super_init(GDGameLayerFactory, self, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true)
    GDCustomGameLayerFactory._init_fields(self)
        -- super(...) made self above
        self.primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory = primitiveDrawingAnimationFactory
        self.width_pGDCustomGameLayerFactory = layerInfo:getWidth()
        self.height_pGDCustomGameLayerFactory = layerInfo:getHeight()
    return self
end

function GDCustomGameLayerFactory.new(...)
    local self = setmetatable({}, GDCustomGameLayerFactory)
    GDCustomGameLayerFactory._jinit(self, ...)
    return self
end


-- throws Exception
function GDCustomGameLayerFactory:create(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior)
        if not ((string.sub(name, 1, #gdObject.name_f) == gdObject.name_f)) then
            local stringUtil = StringUtil.getInstance()
            self.logUtil:put(tostring(StringMaker.new():append(name):append(" 0GDObject name: "):append(gdObject.name_f):append(" animationInterfaceFactoryInterfaceArray size: "):appendint((self.animationInterfaceFactoryInterfaceArray.n or #self.animationInterfaceFactoryInterfaceArray)):append(" animationInterfaceFactoryInterfaceArray[0]: "):append(stringUtil:toString(self.animationInterfaceFactoryInterfaceArray[1]))), self, "create", require("java.lang.Exception").new())
        end
        local gdObjectWidth = gdObject:Width(nil)
        local gdObjectHeight = gdObject:Height(nil)
        if not rawequal(gdObjectWidth, 0) and not rawequal(gdObjectHeight, 0) and (not rawequal(self.width_pGDCustomGameLayerFactory, gdObjectWidth) or not rawequal(self.height_pGDCustomGameLayerFactory, gdObjectHeight)) then
            self.layerInfo:setWidth(gdObjectWidth)
            self.layerInfo:setHeight(gdObjectHeight)
        else
            self.layerInfo:setWidth(self.width_pGDCustomGameLayerFactory)
            self.layerInfo:setHeight(self.height_pGDCustomGameLayerFactory)
        end
        local rectangle = self:init(gdObject, scaleX, scaleY)
        local gameLayer = GDCustomGameLayer.new(layoutIndex, self.primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory:getInstance(0), self.gameLayerList, self.gameLayerDestroyedList, self.behaviorList, RemoteInfo.REMOTE_INFO, self.groupInterface, name, self.animationInterfaceFactoryInterfaceArray, self.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, self.rectangleArrayOfArrays, gdObject, self.animationBehaviorFactory:create(), self.resetAnimationBehavior)
        if gameLayer:hasCollisionMask() then
            gameLayer:setCollidableInferface(GDCustomMaskCollidableBehavior.new(collidableBehavior, true))
        else
            gameLayer:setCollidableInferface(GDCustomCollidableBehavior.new(collidableBehavior, true))
        end
        return gameLayer
end
java_overload(GDCustomGameLayerFactory, "create", 6, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) return true and type(java_a1) == "number" and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or java_is(java_a3, "GDObject")) and type(java_a4) == "number" and type(java_a5) == "number" and (java_a6 == nil or java_is(java_a6, "GDConditionWithGroupActions")) end, "INT:,ClassOrInterfaceType:String,ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:,ClassOrInterfaceType:GDConditionWithGroupActions")


function GDCustomGameLayerFactory:init(gdObject, scaleX, scaleY)
        gdObject:updateScale(scaleX, scaleY)
        local rectangle = Rectangle.new(PointFactory.getInstance().ZERO_ZERO, java_int((self.layerInfo:getWidth() * scaleX)), java_int((self.layerInfo:getHeight() * scaleY)))
        return rectangle
end
java_overload(GDCustomGameLayerFactory, "init", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,FLOAT:,FLOAT:")

return GDCustomGameLayerFactory

</xsl:text>
</xsl:template></xsl:stylesheet>
