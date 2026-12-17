--!nonstrict
local JR = require(("../../../../../allbinary_java"))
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
-- package org.allbinary.game.layer.special

local TempGameLayerUtil = {}
JR.loaded["org.allbinary.game.layer.special.TempGameLayerUtil"] = TempGameLayerUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")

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

-- class table TempGameLayerUtil is declared before the requires
TempGameLayerUtil.__index = TempGameLayerUtil
TempGameLayerUtil.className = "TempGameLayerUtil"
TempGameLayerUtil.javaClassName = "org.allbinary.game.layer.special.TempGameLayerUtil"

function TempGameLayerUtil:_init_fields()
    self.gameLayerArray = java_new_array(nil, 5)
end

function TempGameLayerUtil._jinit(self)
    TempGameLayerUtil._init_fields(self)
    return self
end

function TempGameLayerUtil.new()
    return TempGameLayerUtil._jinit(setmetatable({}, TempGameLayerUtil))
end


function TempGameLayerUtil.getInstance()
        return TempGameLayerUtil.instance_f
end


function TempGameLayerUtil:clear()
        for index = 0, 5 - 1 do
            self.gameLayerArray[index + 1] = nil
        end
end


function TempGameLayerUtil:clear2()
        self:clear()
end

TempGameLayerUtil.instance_f = TempGameLayerUtil.new()

return TempGameLayerUtil

