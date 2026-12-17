--!nonstrict
local JR = require(("../../../allbinary_java"))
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
-- package org.microemu.app

local NativeBareMain = {}
JR.loaded["org.microemu.app.NativeBareMain"] = NativeBareMain

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local BareMain = java_lazy("org.microemu.app.BareMain")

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

-- class table NativeBareMain is declared before the requires
NativeBareMain.__index = NativeBareMain
NativeBareMain.className = "NativeBareMain"
NativeBareMain.javaClassName = "org.microemu.app.NativeBareMain"

function NativeBareMain._jinit(self)
    return self
end

function NativeBareMain.new()
    return NativeBareMain._jinit(setmetatable({}, NativeBareMain))
end


function NativeBareMain.main(args)
        BareMain.main2(args, "GDGameMIDlet", "/gd_icon.ico", 1280, 720, false, false)
end

return NativeBareMain

