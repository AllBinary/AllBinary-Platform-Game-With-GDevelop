--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDProjectEditor = {}
JR.loaded["org.allbinary.game.canvas.GDProjectEditor"] = GDProjectEditor

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")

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

-- Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
-- class table GDProjectEditor is declared before the requires
GDProjectEditor.__index = GDProjectEditor
GDProjectEditor.className = "GDProjectEditor"
GDProjectEditor.javaClassName = "org.allbinary.game.canvas.GDProjectEditor"

function GDProjectEditor._jinit(self)
    return self
end

function GDProjectEditor.new()
    return GDProjectEditor._jinit(setmetatable({}, GDProjectEditor))
end


function GDProjectEditor.install(service)
        GDProjectEditor.service = service
end


function GDProjectEditor.getInstance()
        return GDProjectEditor.service
end


function GDProjectEditor:run(command, argument)
        return ""
end


function GDProjectEditor:text(part, row, key)
        return ""
end


function GDProjectEditor:number(part, row, key)
        return 0
end


function GDProjectEditor:mayClose()
        return true
end


function GDProjectEditor:paintPart(graphics, part, x, y, width, height)
end

GDProjectEditor.service = GDProjectEditor.new()

return GDProjectEditor

