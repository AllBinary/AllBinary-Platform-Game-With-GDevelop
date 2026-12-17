--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDGameLayerFactory = {}
package.loaded["org.allbinary.game.layer.GDGameLayerFactory"] = GDGameLayerFactory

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

local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local BasicAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.BasicAnimationInterfaceFactoryInterface")
local NullAnimationFactory = java_lazy("org.allbinary.animation.NullAnimationFactory")
local ProceduralAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local RemoteInfo = java_lazy("org.allbinary.game.multiplayer.layer.RemoteInfo")
local VelocityProperties = java_lazy("org.allbinary.game.physics.velocity.VelocityProperties")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local ViewPosition = java_lazy("org.allbinary.view.ViewPosition")
local GDAnimationBehaviorBaseFactory = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBaseFactory")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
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
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table GDGameLayerFactory is declared before the requires
GDGameLayerFactory.__index = GDGameLayerFactory
GDGameLayerFactory.className = "GDGameLayerFactory"
GDGameLayerFactory.javaClassName = "org.allbinary.game.layer.GDGameLayerFactory"

function GDGameLayerFactory:_init_fields()
    self.logUtil = LogUtil.getInstance()
    if self.behaviorList == nil then self.behaviorList = nil end
    if self.groupInterface == nil then self.groupInterface = nil end
    if self.animationInterfaceFactoryInterfaceArray == nil then self.animationInterfaceFactoryInterfaceArray = nil end
    if self.proceduralAnimationInterfaceFactoryInterfaceArray == nil then self.proceduralAnimationInterfaceFactoryInterfaceArray = nil end
    if self.layerInfo == nil then self.layerInfo = nil end
    if self.rectangleArrayOfArrays == nil then self.rectangleArrayOfArrays = nil end
    if self.animationBehaviorFactory == nil then self.animationBehaviorFactory = nil end
    if self.gameLayerList == nil then self.gameLayerList = nil end
    if self.gameLayerDestroyedList == nil then self.gameLayerDestroyedList = nil end
    if self.resetAnimationBehavior == nil then self.resetAnimationBehavior = false end
end


function GDGameLayerFactory._jinit(self, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior)
    GDGameLayerFactory._init_fields(self)
        self.groupInterface = groupInterface
        self.behaviorList = behaviorList
        self.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray
        self.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray
        self.layerInfo = layerInfo
        self.rectangleArrayOfArrays = rectangleArrayOfArrays
        self.animationBehaviorFactory = animationBehaviorFactory
        self.gameLayerList = gameLayerList
        self.gameLayerDestroyedList = gameLayerDestroyedList
        self.resetAnimationBehavior = resetAnimationBehavior
    return self
end

function GDGameLayerFactory.new(...)
    local self = setmetatable({}, GDGameLayerFactory)
    GDGameLayerFactory._jinit(self, ...)
    return self
end


-- throws Exception
function GDGameLayerFactory:create(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior)
        if not ((string.sub(name, 1, #gdObject.name_f) == gdObject.name_f)) then
            local animationName = (function() if (self.animationInterfaceFactoryInterfaceArray.n or #self.animationInterfaceFactoryInterfaceArray) > 0 then return tostring(self.animationInterfaceFactoryInterfaceArray[1]) else return "empty" end end)()
            self.logUtil:put(tostring(StringMaker.new():append(name):append(" GDObject name: "):append(gdObject.name_f):append(" animationInterfaceFactoryInterfaceArray size: "):appendint((self.animationInterfaceFactoryInterfaceArray.n or #self.animationInterfaceFactoryInterfaceArray)):append(" animationInterfaceFactoryInterfaceArray[0]: "):append(animationName)), self, "create", require("java.lang.Exception").new())
        end
        local rectangle = Rectangle.new(PointFactory.getInstance().ZERO_ZERO, java_int((self.layerInfo:getWidth() * scaleX)), java_int((self.layerInfo:getHeight() * scaleY)))
        gdObject:updateScale(scaleX, scaleY)
        local gameLayer = GDGameLayer.new(NullAnimationFactory.getFactoryInstance():getInstance(0), self.gameLayerList, self.gameLayerDestroyedList, self.behaviorList, VelocityProperties.new(9600, 9600), RemoteInfo.REMOTE_INFO, self.groupInterface, name, self.animationInterfaceFactoryInterfaceArray, self.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, self.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, self.animationBehaviorFactory:create(), self.resetAnimationBehavior)
        return gameLayer
end

return GDGameLayerFactory

