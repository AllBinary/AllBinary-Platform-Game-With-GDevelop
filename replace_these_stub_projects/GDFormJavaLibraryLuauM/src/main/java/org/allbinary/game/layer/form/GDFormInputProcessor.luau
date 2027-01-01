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
-- package org.allbinary.game.layer.form

local GDFormInputProcessor = {}
JR.loaded["org.allbinary.game.layer.form.GDFormInputProcessor"] = GDFormInputProcessor

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local GDForm = java_lazy("org.allbinary.game.layer.form.GDForm")
local GDFormInput = java_lazy("org.allbinary.game.layer.form.GDFormInput")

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

-- class table GDFormInputProcessor is declared before the requires
GDFormInputProcessor.__index = GDFormInputProcessor
GDFormInputProcessor.className = "GDFormInputProcessor"
GDFormInputProcessor.javaClassName = "org.allbinary.game.layer.form.GDFormInputProcessor"

function GDFormInputProcessor._jinit(self)
    return self
end

function GDFormInputProcessor.new()
    return GDFormInputProcessor._jinit(setmetatable({}, GDFormInputProcessor))
end


function GDFormInputProcessor.getInstance()
        return GDFormInputProcessor.instance_f
end


function GDFormInputProcessor:append(gdFormInput)
end


function GDFormInputProcessor:open()
end


function GDFormInputProcessor:close()
end


function GDFormInputProcessor:reset()
end

GDFormInputProcessor.instance_f = GDFormInputProcessor.new()
GDFormInputProcessor.gdForm = GDForm.new()

return GDFormInputProcessor

