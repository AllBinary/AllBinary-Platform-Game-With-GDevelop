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
-- package org.allbinary.game.canvas

local GDSceneGlobals = {}
package.loaded["org.allbinary.game.canvas.GDSceneGlobals"] = GDSceneGlobals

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

local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- class table GDSceneGlobals is declared before the requires
GDSceneGlobals.__index = GDSceneGlobals
GDSceneGlobals.className = "GDSceneGlobals"
GDSceneGlobals.javaClassName = "org.allbinary.game.canvas.GDSceneGlobals"
-- Public field names match the named children in a GDevelop coordinate array. 
    local VariablePoint = {}
    VariablePoint.__index = VariablePoint
    VariablePoint.className = "VariablePoint"
    VariablePoint.javaClassName = "org.allbinary.game.canvas.GDSceneGlobals$VariablePoint"
    GDSceneGlobals.VariablePoint = VariablePoint

    function VariablePoint:_init_fields()
        if self.X == nil then self.X = 0.0 end
        if self.Y == nil then self.Y = 0.0 end
    end
    

    function VariablePoint._jinit(self, x, y)
        VariablePoint._init_fields(self)
            x = x + 0.0
            y = y + 0.0
            self.X = x
            self.Y = y
        return self
    end

    function VariablePoint.new(...)
        local self = setmetatable({}, VariablePoint)
        VariablePoint._jinit(self, ...)
        return self
    end


function GDSceneGlobals:_init_fields()
    self.instructions = GDInstructionState.new()
    self.anyKeyProcessorArray = java_new_array(nil, 1)
    self.inputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
    self.unmappedInputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
end

function GDSceneGlobals._jinit(self)
    GDSceneGlobals._init_fields(self)
    return self
end

function GDSceneGlobals.new()
    return GDSceneGlobals._jinit(setmetatable({}, GDSceneGlobals))
end


function GDSceneGlobals.hasCurrent()
        return not rawequal(GDSceneGlobals.ACTIVE:get(), nil)
end


function GDSceneGlobals:deactivate()
        if rawequal(GDSceneGlobals.ACTIVE:get(), self) then
            GDSceneGlobals.ACTIVE:remove()
        end
end


function GDSceneGlobals.current()
        local globals = GDSceneGlobals.ACTIVE:get()
        if rawequal(globals, nil) then
            error(require("java.lang.IllegalStateException").new("No active GDevelop scene"), 0)
        end
        return globals
end


function GDSceneGlobals:activate()
        GDSceneGlobals.ACTIVE:set(self)
end

GDSceneGlobals.ACTIVE = require("java.lang.ThreadLocal").new()

return GDSceneGlobals

