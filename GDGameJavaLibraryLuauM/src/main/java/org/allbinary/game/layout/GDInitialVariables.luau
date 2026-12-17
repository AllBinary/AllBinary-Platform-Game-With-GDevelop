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
-- package org.allbinary.game.layout

local GDInitialVariables = {}
JR.loaded["org.allbinary.game.layout.GDInitialVariables"] = GDInitialVariables

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real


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

-- class table GDInitialVariables is declared before the requires
GDInitialVariables.__index = GDInitialVariables
GDInitialVariables.className = "GDInitialVariables"
GDInitialVariables.javaClassName = "org.allbinary.game.layout.GDInitialVariables"

function GDInitialVariables._jinit(self)
    return self
end

function GDInitialVariables.new()
    return GDInitialVariables._jinit(setmetatable({}, GDInitialVariables))
end


function GDInitialVariables.getInstance()
        return GDInitialVariables.instance_f
end


function GDInitialVariables:reset()
end

GDInitialVariables.instance_f = GDInitialVariables.new()

return GDInitialVariables

