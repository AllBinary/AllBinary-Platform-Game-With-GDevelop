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
-- package org.allbinary.game.configuration

local GDGameGameFeatures = {}
package.loaded["org.allbinary.game.configuration.GDGameGameFeatures"] = GDGameGameFeatures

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

local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local GameConfigurationCentral = java_lazy("org.allbinary.game.configuration.GameConfigurationCentral")
local GameConfigurationSingleton = java_lazy("org.allbinary.game.configuration.GameConfigurationSingleton")
local GameFeatureChoiceGroups = java_lazy("org.allbinary.game.configuration.feature.GameFeatureChoiceGroups")
local GameFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GameFeatureFactory")
local SensorFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.SensorFeatureFactory")
local InitInterface = java_lazy("org.allbinary.init.InitInterface")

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

-- class table GDGameGameFeatures is declared before the requires
GDGameGameFeatures.__index = GDGameGameFeatures
GDGameGameFeatures.className = "GDGameGameFeatures"
GDGameGameFeatures.javaClassName = "org.allbinary.game.configuration.GDGameGameFeatures"
GDGameGameFeatures.java_implements = " InitInterface "
GDGameGameFeatures.java_interfaces = function() return {InitInterface} end

function GDGameGameFeatures:_init_fields()
    self.GRAPHICS_OPTIONS_pGDGameGameFeatures = "Graphics Options"
end


function GDGameGameFeatures._jinit(self)
    GDGameGameFeatures._init_fields(self)
    return self
end

function GDGameGameFeatures.new(...)
    local self = setmetatable({}, GDGameGameFeatures)
    GDGameGameFeatures._jinit(self, ...)
    return self
end


function GDGameGameFeatures:init()
        local sensorFeatureFactory = SensorFeatureFactory.getInstance()
        local gameFeatureFactory = GameFeatureFactory.getInstance()
        local gameConfigurationSingleton = GameConfigurationSingleton.getInstance()
        local gameConfigurationCentral = GameConfigurationCentral.getInstance()
        gameConfigurationSingleton:add(gameConfigurationCentral.VIBRATION)
        gameConfigurationSingleton:add(gameConfigurationCentral.ORIENTATION)
        gameConfigurationSingleton:add(gameConfigurationCentral.SPEED)
        local multipleList = BasicArrayListD.new()
        multipleList:add(gameFeatureFactory.SOUND)
        multipleList:add(gameFeatureFactory.SCREEN_SHAKE)
        GameFeatureChoiceGroups.getMultipleInstance():add(self.GRAPHICS_OPTIONS_pGDGameGameFeatures, multipleList)
end

return GDGameGameFeatures

