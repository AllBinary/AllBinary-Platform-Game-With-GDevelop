--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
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
-- package org.allbinary.game.layer.behavior

local GDBehavior = {}
JR.loaded["org.allbinary.game.layer.behavior.GDBehavior"] = GDBehavior

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")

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

-- class table GDBehavior is declared before the requires
GDBehavior.__index = GDBehavior
GDBehavior.className = "GDBehavior"
GDBehavior.javaClassName = "org.allbinary.game.layer.behavior.GDBehavior"

function GDBehavior._jinit(self)
    return self
end

function GDBehavior.new()
    return GDBehavior._jinit(setmetatable({}, GDBehavior))
end


function GDBehavior:process(gameLayerList, index, graphics)
        return false
end

return GDBehavior

