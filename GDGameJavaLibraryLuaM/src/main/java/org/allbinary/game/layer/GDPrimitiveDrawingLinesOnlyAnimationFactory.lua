-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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

local GDPrimitiveDrawingLinesOnlyAnimationFactory = {}
package.loaded["org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory"] = GDPrimitiveDrawingLinesOnlyAnimationFactory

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
local ProceduralAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local ScaleProperties = java_lazy("org.allbinary.media.ScaleProperties")
local GDPrimitiveDrawingLinesOnly = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")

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

-- class table GDPrimitiveDrawingLinesOnlyAnimationFactory is declared before the requires
GDPrimitiveDrawingLinesOnlyAnimationFactory.__index = GDPrimitiveDrawingLinesOnlyAnimationFactory
GDPrimitiveDrawingLinesOnlyAnimationFactory.className = "GDPrimitiveDrawingLinesOnlyAnimationFactory"
GDPrimitiveDrawingLinesOnlyAnimationFactory.javaClassName = "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory"
GDPrimitiveDrawingLinesOnlyAnimationFactory.java_implements = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
GDPrimitiveDrawingLinesOnlyAnimationFactory.java_interfaces = function() return {AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface} end

function GDPrimitiveDrawingLinesOnlyAnimationFactory._jinit(self)
    return self
end

function GDPrimitiveDrawingLinesOnlyAnimationFactory.new()
    return GDPrimitiveDrawingLinesOnlyAnimationFactory._jinit(setmetatable({}, GDPrimitiveDrawingLinesOnlyAnimationFactory))
end


-- throws Exception
function GDPrimitiveDrawingLinesOnlyAnimationFactory:getInstance(instanceId)
        return GDPrimitiveDrawingLinesOnly.new()
end


-- throws Exception
function GDPrimitiveDrawingLinesOnlyAnimationFactory:getInstanceAnimation(animationInterface)
        return GDPrimitiveDrawingLinesOnly.new()
end


function GDPrimitiveDrawingLinesOnlyAnimationFactory:setInitialScale(scaleProperties)
end

return GDPrimitiveDrawingLinesOnlyAnimationFactory

