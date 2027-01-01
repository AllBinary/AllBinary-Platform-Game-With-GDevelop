--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDTextInputFocus = {}
JR.loaded["org.allbinary.game.canvas.GDTextInputFocus"] = GDTextInputFocus

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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

-- Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
-- class table GDTextInputFocus is declared before the requires
GDTextInputFocus.__index = GDTextInputFocus
GDTextInputFocus.className = "GDTextInputFocus"
GDTextInputFocus.javaClassName = "org.allbinary.game.canvas.GDTextInputFocus"

function GDTextInputFocus._jinit(self)
    return self
end

function GDTextInputFocus.new()
    return GDTextInputFocus._jinit(setmetatable({}, GDTextInputFocus))
end


function GDTextInputFocus.install(service)
        GDTextInputFocus.service = service
end


function GDTextInputFocus.getInstance()
        return GDTextInputFocus.service
end


function GDTextInputFocus:focus(layer)
        layer:getDimensionalBehavior():getAnimationBehavior():setFocus(true)
end


function GDTextInputFocus:click(layer, inside)
        layer:getDimensionalBehavior():getAnimationBehavior():setFocus(inside)
end


function GDTextInputFocus:submissions(layer)
        return 0
end


function GDTextInputFocus:press(layer, x)
end


function GDTextInputFocus:key(key, character, isShift, isControl)
        return false
end


function GDTextInputFocus:copy(isCut)
        return ""
end


function GDTextInputFocus:paste(text)
        return false
end

GDTextInputFocus.KEY_NONE = 0
GDTextInputFocus.KEY_BACKSPACE = 1
GDTextInputFocus.KEY_DELETE = 2
GDTextInputFocus.KEY_LEFT = 3
GDTextInputFocus.KEY_RIGHT = 4
GDTextInputFocus.KEY_HOME = 5
GDTextInputFocus.KEY_END = 6
GDTextInputFocus.KEY_ENTER = 7
GDTextInputFocus.KEY_ESCAPE = 8
GDTextInputFocus.service = GDTextInputFocus.new()

return GDTextInputFocus

