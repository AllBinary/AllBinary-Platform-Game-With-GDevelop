-- 
-- To change this template, choose Tools | Templates 
-- and open the template in the editor.  
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDFlagLayerInterfaceFactory = {}
package.loaded["org.allbinary.game.layer.GDFlagLayerInterfaceFactory"] = GDFlagLayerInterfaceFactory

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
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local NullRotationAnimationFactory = java_lazy("org.allbinary.animation.NullRotationAnimationFactory")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local RectangleFactory = java_lazy("org.allbinary.graphics.RectangleFactory")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local LayerInterfaceFactoryInterface = java_lazy("org.allbinary.layer.LayerInterfaceFactoryInterface")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDRotationBehaviorFactory = java_lazy("org.allbinary.game.layer.GDRotationBehaviorFactory")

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

-- class table GDFlagLayerInterfaceFactory is declared before the requires
GDFlagLayerInterfaceFactory.__index = GDFlagLayerInterfaceFactory
GDFlagLayerInterfaceFactory.className = "GDFlagLayerInterfaceFactory"
GDFlagLayerInterfaceFactory.javaClassName = "org.allbinary.game.layer.GDFlagLayerInterfaceFactory"
GDFlagLayerInterfaceFactory.java_implements = " LayerInterfaceFactoryInterface "
GDFlagLayerInterfaceFactory.java_interfaces = function() return {LayerInterfaceFactoryInterface} end

function GDFlagLayerInterfaceFactory:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.index_pGDFlagLayerInterfaceFactory = 0
end


function GDFlagLayerInterfaceFactory.getInstance()
        return GDFlagLayerInterfaceFactory.instance_f
end


function GDFlagLayerInterfaceFactory._jinit(self)
    GDFlagLayerInterfaceFactory._init_fields(self)
    return self
end

function GDFlagLayerInterfaceFactory.new(...)
    local self = setmetatable({}, GDFlagLayerInterfaceFactory)
    GDFlagLayerInterfaceFactory._jinit(self, ...)
    return self
end


-- throws Exception
function GDFlagLayerInterfaceFactory:getNextInstance(hashtable, x, y, z)
        local gameLayerList = BasicArrayListD.new()
        local gameLayerDestroyedList = BasicArrayListD.new()
        local behaviorList = BasicArrayListD.new()
        local groupInterface = {}
        local animationInterfaceFactoryInterfaceArray = {NullRotationAnimationFactory.getFactoryInstance()}
        local proceduralAnimationInterfaceFactoryInterfaceArray = {NullRotationAnimationFactory.getFactoryInstance()}
        local layerInfo = RectangleFactory.SINGLETON
        local rectangleArrayOfArrays = RectangleFactory.ARRAY_OF_ARRAYS
        local gameLayerFactory = GDGameLayerFactory.new(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false)
        local gdObject = GDObject.new(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING)
        gdObject:set(StringUtil.getInstance().EMPTY_STRING, x, y, z)
        local layer = gameLayerFactory:create(-(1), GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0, 0.0, GDConditionWithGroupActions.new())
        layer:setAllBinaryGameLayerManager(hashtable:get(AllBinaryGameLayerManager.ID))
        return layer
end

GDFlagLayerInterfaceFactory.instance_f = GDFlagLayerInterfaceFactory.new()
GDFlagLayerInterfaceFactory.NAME = "GDFlagLayerInterfaceFactory"

return GDFlagLayerInterfaceFactory

