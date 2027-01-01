--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout

local GDWindow = {}
JR.loaded["org.allbinary.game.layout.GDWindow"] = GDWindow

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

-- Host capability to ask before the window of the program closes. A host without it closes at once. 
-- class table GDWindow is declared before the requires
GDWindow.__index = GDWindow
GDWindow.className = "GDWindow"
GDWindow.javaClassName = "org.allbinary.game.layout.GDWindow"

function GDWindow._jinit(self)
    return self
end

function GDWindow.new()
    return GDWindow._jinit(setmetatable({}, GDWindow))
end


function GDWindow.getInstance()
        return GDWindow.instance_f
end


function GDWindow.install(window)
        GDWindow.instance_f = window
end


function GDWindow:watchClose()
end


function GDWindow:close()
end

GDWindow.instance_f = GDWindow.new()

return GDWindow

