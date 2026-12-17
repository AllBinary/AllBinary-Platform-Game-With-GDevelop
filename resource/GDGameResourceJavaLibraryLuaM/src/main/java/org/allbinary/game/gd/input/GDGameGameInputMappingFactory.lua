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
-- package org.allbinary.game.gd.input

local GDGameGameInputMappingFactory = {}
package.loaded["org.allbinary.game.gd.input.GDGameGameInputMappingFactory"] = GDGameGameInputMappingFactory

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

local GameKeyFactory = java_lazy("org.allbinary.game.input.GameKeyFactory")
local GameInputMapping = java_lazy("org.allbinary.game.input.mapping.GameInputMapping")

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

-- class table GDGameGameInputMappingFactory is declared before the requires
GDGameGameInputMappingFactory.__index = GDGameGameInputMappingFactory
GDGameGameInputMappingFactory.className = "GDGameGameInputMappingFactory"
GDGameGameInputMappingFactory.javaClassName = "org.allbinary.game.gd.input.GDGameGameInputMappingFactory"

function GDGameGameInputMappingFactory:_init_fields()
    self.gameInputMappingArray_pGDGameGameInputMappingFactory = java_new_array(nil, 7)
end


function GDGameGameInputMappingFactory.getInstance()
        return GDGameGameInputMappingFactory.SINGLETON
end


function GDGameGameInputMappingFactory._jinit(self)
    GDGameGameInputMappingFactory._init_fields(self)
        local gameKeyFactory = GameKeyFactory.getInstance()
        self.gameInputMappingArray_pGDGameGameInputMappingFactory[1] = GameInputMapping.new("Fire", gameKeyFactory.KEY_NUM1)
        self.gameInputMappingArray_pGDGameGameInputMappingFactory[2] = GameInputMapping.new("Up", gameKeyFactory.UP)
        self.gameInputMappingArray_pGDGameGameInputMappingFactory[3] = GameInputMapping.new("Left", gameKeyFactory.LEFT)
        self.gameInputMappingArray_pGDGameGameInputMappingFactory[4] = GameInputMapping.new("Right", gameKeyFactory.RIGHT)
        self.gameInputMappingArray_pGDGameGameInputMappingFactory[5] = GameInputMapping.new("Down", gameKeyFactory.DOWN)
        self.gameInputMappingArray_pGDGameGameInputMappingFactory[6] = GameInputMapping.new("Zoom Out", gameKeyFactory.KEY_NUM3)
        self.gameInputMappingArray_pGDGameGameInputMappingFactory[7] = GameInputMapping.new("Zoom In", gameKeyFactory.KEY_NUM0)
    return self
end

function GDGameGameInputMappingFactory.new(...)
    local self = setmetatable({}, GDGameGameInputMappingFactory)
    GDGameGameInputMappingFactory._jinit(self, ...)
    return self
end


function GDGameGameInputMappingFactory:get()
        return self.gameInputMappingArray_pGDGameGameInputMappingFactory
end

GDGameGameInputMappingFactory.SINGLETON = GDGameGameInputMappingFactory.new()

return GDGameGameInputMappingFactory

