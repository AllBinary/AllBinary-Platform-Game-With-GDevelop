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
package.loaded["org.allbinary.game.layout.GDConfig"] = GDConfig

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
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local SWTUtil = java_lazy("org.allbinary.game.layer.SWTUtil")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")

local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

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
        fontSize = fontSize + 0.0
        if AndroidUtil.isAndroid() then
            return fontSize
        else
            return fontSize / 2.0
        end
end


function GDConfig:getGameScale(androidScale, htmlScale, j2seScale)
        androidScale = androidScale + 0.0
        htmlScale = htmlScale + 0.0
        j2seScale = j2seScale + 0.0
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
        layoutScale = layoutScale + 0.0
        return (function() if self.exactText_pGDConfig then return 1.0 else return self:getScaleThreed(layoutScale) end end)()
end


function GDConfig:getScaleThreed(layoutScale)
        layoutScale = layoutScale + 0.0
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

