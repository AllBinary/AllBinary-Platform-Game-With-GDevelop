--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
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
-- package org.allbinary.game.layout

local GDConfig = {}
JR.loaded["org.allbinary.game.layout.GDConfig"] = GDConfig

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local SWTUtil = java_lazy("org.allbinary.game.layer.SWTUtil")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")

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

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

-- class table GDConfig is declared before the requires
GDConfig.__index = GDConfig
GDConfig.className = "GDConfig"
GDConfig.javaClassName = "org.allbinary.game.layout.GDConfig"

function GDConfig:_init_fields()
    if self.fingerControls_pGDConfig == nil then self.fingerControls_pGDConfig = false end
    if self.exactText_pGDConfig == nil then self.exactText_pGDConfig = false end
end

function GDConfig._jinit(self)
    GDConfig._init_fields(self)
    return self
end

function GDConfig.new()
    return GDConfig._jinit(setmetatable({}, GDConfig))
end


function GDConfig.getInstance()
        return GDConfig.instance_f
end


function GDConfig:getScale()
        if AndroidUtil.isAndroid() then
            return 0.75
        else
            return 1.0
        end
end


function GDConfig:getScale2()
        if AndroidUtil.isAndroid() then
            return 0.75
        else
            return 2.0
        end
end


function GDConfig:getInverseScale()
        if AndroidUtil.isAndroid() then
            return 1.0
        else
            return 0.75
        end
end


function GDConfig:getScaleHack()
        if SWTUtil.isSWT or AndroidUtil.isAndroid() then
            return 2
        else
            return 3
        end
end


function GDConfig:getFontScale(fontSize)
        if AndroidUtil.isAndroid() then
            return fontSize
        else
            return fontSize / 2.0
        end
end


function GDConfig:getGameScale(androidScale, htmlScale, j2seScale)
        if AndroidUtil.isAndroid() then
            return androidScale
        else
            if J2MEUtil.isHTML() then
                return htmlScale
            else
                return j2seScale
            end
        end
end


function GDConfig:setFingerControls(fingerControls)
        self.fingerControls_pGDConfig = fingerControls
end


function GDConfig:isFingerControls()
        return self.fingerControls_pGDConfig
end


function GDConfig:setExactText(exactText)
        self.exactText_pGDConfig = exactText
end


function GDConfig:getTextScale(layoutScale)
        return (function() if self.exactText_pGDConfig then return 1.0 else return self:getScaleThreed(layoutScale) end end)()
end


function GDConfig:getScaleThreed(layoutScale)
        local features = Features.getInstance()
        local openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        local isThreed = false
        if features:isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features:isFeature(openGLFeatureFactory.OPENGL_3D) then
            isThreed = true
        end
        if AndroidUtil.isAndroid() and isThreed then
            return layoutScale
        else
            return 1.0
        end
end

GDConfig.instance_f = GDConfig.new()

return GDConfig

