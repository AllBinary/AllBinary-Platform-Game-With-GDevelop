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

local GDTwodBehavior = {}
package.loaded["org.allbinary.game.layer.GDTwodBehavior"] = GDTwodBehavior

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

local RotationAnimation = java_lazy("org.allbinary.animation.RotationAnimation")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local GDAnimationBehaviorBase = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBase")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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

-- class table GDTwodBehavior is declared before the requires
GDTwodBehavior.__index = GDTwodBehavior
GDTwodBehavior.className = "GDTwodBehavior"
GDTwodBehavior.javaClassName = "org.allbinary.game.layer.GDTwodBehavior"

function GDTwodBehavior:_init_fields()
    if self.animationBehavior_pGDTwodBehavior == nil then self.animationBehavior_pGDTwodBehavior = nil end
    if self.rotationRemainder_pGDTwodBehavior == nil then self.rotationRemainder_pGDTwodBehavior = 0.0 end
end


function GDTwodBehavior._jinit(self, animationBehavior)
    GDTwodBehavior._init_fields(self)
        self.animationBehavior_pGDTwodBehavior = animationBehavior
    return self
end

function GDTwodBehavior.new(...)
    local self = setmetatable({}, GDTwodBehavior)
    GDTwodBehavior._jinit(self, ...)
    return self
end


function GDTwodBehavior:process(gdObject, rotationAnimation)
end


-- throws Exception
function GDTwodBehavior:reset(gameLayer, gdObject)
        self.rotationRemainder_pGDTwodBehavior = 0.0
        self.animationBehavior_pGDTwodBehavior:set(gameLayer, gdObject)
end


function GDTwodBehavior:updateRotation(gameLayer, timeDelta)
        local gdObject = gameLayer.gdObject
        local newPortion = (gdObject.rotationP * timeDelta / 1000.0)
        self.rotationRemainder_pGDTwodBehavior = self.rotationRemainder_pGDTwodBehavior + newPortion
        local angleAdjustment = ((java_int(self.rotationRemainder_pGDTwodBehavior) + 0x8000 & 0xFFFF) - 0x8000)
        if not rawequal(angleAdjustment, 0) then
            local adjustedAngle2 = gdObject.angleP + angleAdjustment
            while adjustedAngle2 > 359 do
                adjustedAngle2 = adjustedAngle2 - (360)
            end
            while adjustedAngle2 < 0 do
                adjustedAngle2 = adjustedAngle2 + (360)
            end
            gdObject:setAngle(((java_int(adjustedAngle2) + 0x8000 & 0xFFFF) - 0x8000))
            gdObject.angleP = ((java_int(adjustedAngle2) + 0x8000 & 0xFFFF) - 0x8000)
            self:getAnimationBehavior():setRotation(gameLayer, angleAdjustment)
            self.rotationRemainder_pGDTwodBehavior = self.rotationRemainder_pGDTwodBehavior - ((angleAdjustment + 0.0))
        else
        end
end


function GDTwodBehavior:getAnimationBehavior()
        return self.animationBehavior_pGDTwodBehavior
end

return GDTwodBehavior

