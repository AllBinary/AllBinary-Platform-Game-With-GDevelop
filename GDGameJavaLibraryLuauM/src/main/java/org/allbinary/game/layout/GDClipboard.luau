--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout

local GDClipboard = {}
JR.loaded["org.allbinary.game.layout.GDClipboard"] = GDClipboard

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

-- Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
-- class table GDClipboard is declared before the requires
GDClipboard.__index = GDClipboard
GDClipboard.className = "GDClipboard"
GDClipboard.javaClassName = "org.allbinary.game.layout.GDClipboard"

function GDClipboard._jinit(self)
    return self
end

function GDClipboard.new()
    return GDClipboard._jinit(setmetatable({}, GDClipboard))
end


function GDClipboard.getInstance()
        return GDClipboard.instance_f
end


function GDClipboard.install(clipboard)
        GDClipboard.instance_f = clipboard
end


function GDClipboard:watchPaste()
end

GDClipboard.instance_f = GDClipboard.new()

return GDClipboard

