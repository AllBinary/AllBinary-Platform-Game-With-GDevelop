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
-- package org.allbinary.game.canvas

local GDSceneGlobals = {}
JR.loaded["org.allbinary.game.canvas.GDSceneGlobals"] = GDSceneGlobals

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local ThreadLocal = JR.java_lazy("java.lang.ThreadLocal")
local IllegalStateException = JR.java_lazy("java.lang.IllegalStateException")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local VariablePoint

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

-- class table GDSceneGlobals is declared before the requires
GDSceneGlobals.__index = GDSceneGlobals
GDSceneGlobals.className = "GDSceneGlobals"
GDSceneGlobals.javaClassName = "org.allbinary.game.canvas.GDSceneGlobals"
-- Public field names match the named children in a GDevelop coordinate array. 
    VariablePoint = {}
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
        return GDSceneGlobals.ACTIVE:get() ~= nil
end


function GDSceneGlobals:deactivate()
        if rawequal(GDSceneGlobals.ACTIVE:get(), self) then
            GDSceneGlobals.ACTIVE:remove()
        end
end


function GDSceneGlobals.current()
        local globals = GDSceneGlobals.ACTIVE:get()
        if globals == nil then
            error(require("java.lang.IllegalStateException").new("No active GDevelop scene"), 0)
        end
        return globals
end


function GDSceneGlobals:activate()
        GDSceneGlobals.ACTIVE:set(self)
end

GDSceneGlobals.ACTIVE = require("java.lang.ThreadLocal").new()

return GDSceneGlobals

