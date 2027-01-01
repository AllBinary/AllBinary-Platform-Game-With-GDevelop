--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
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

local GDAnimationBehaviorBase = {}
JR.loaded["org.allbinary.game.layer.GDAnimationBehaviorBase"] = GDAnimationBehaviorBase

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local IndexedAnimation = java_lazy("org.allbinary.animation.IndexedAnimation")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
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

-- class table GDAnimationBehaviorBase is declared before the requires
GDAnimationBehaviorBase.__index = GDAnimationBehaviorBase
GDAnimationBehaviorBase.className = "GDAnimationBehaviorBase"
GDAnimationBehaviorBase.javaClassName = "org.allbinary.game.layer.GDAnimationBehaviorBase"

function GDAnimationBehaviorBase:_init_fields()
    self.logUtil = LogUtil.getInstance()
end

function GDAnimationBehaviorBase._jinit(self)
    GDAnimationBehaviorBase._init_fields(self)
    return self
end

function GDAnimationBehaviorBase.new()
    return GDAnimationBehaviorBase._jinit(setmetatable({}, GDAnimationBehaviorBase))
end


function GDAnimationBehaviorBase.getInstance()
        return GDAnimationBehaviorBase.instance_f
end


function GDAnimationBehaviorBase:init(gdObject, animationInterfaceFactoryInterfaceArray)
        local size = (animationInterfaceFactoryInterfaceArray.n or #animationInterfaceFactoryInterfaceArray)
        local initIndexedAnimationInterfaceArray = java_new_array(nil, size)
        for index = 0, size - 1 do
            local try_ok, try_error, try_value = pcall(function()
                initIndexedAnimationInterfaceArray[index + 1] = animationInterfaceFactoryInterfaceArray[index + 1]:getInstance(require("allbinary_java").hash_code(gdObject))
            end)
            if not try_ok then
                try_error = JR.throwable(try_error)
                if JR.catches(try_error, "Exception") then
                    try_ok = true
                    local e = try_error
                local commonStrings = CommonStrings.getInstance()
                self.logUtil:put(tostring(StringMaker.new():append(tostring(animationInterfaceFactoryInterfaceArray[index + 1])):append(" index: "):appendint(index)), self, commonStrings.CONSTRUCTOR, e)
                self.logUtil:put(tostring(gdObject), self, commonStrings.CONSTRUCTOR, e)
                end
            end
            if not try_ok then error(try_error, 0) end
        end
        return initIndexedAnimationInterfaceArray
end


function GDAnimationBehaviorBase:setAnimationArray(rotationAnimationInterfaceArray)
end


function GDAnimationBehaviorBase:hasFocus()
        return false
end


function GDAnimationBehaviorBase:setFocus(focused)
end


function GDAnimationBehaviorBase:add(gameLayer)
end


-- throws Exception
function GDAnimationBehaviorBase:set(gameLayer, gdObject)
end


function GDAnimationBehaviorBase:setRotation(gameLayer, angleAdjustment)
end


function GDAnimationBehaviorBase:animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta)
end


function GDAnimationBehaviorBase:toString(gdObject, stringBuffer)
end

GDAnimationBehaviorBase.instance_f = GDAnimationBehaviorBase.new()

return GDAnimationBehaviorBase

