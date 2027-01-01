--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout

local GDPointer = {}
JR.loaded["org.allbinary.game.layout.GDPointer"] = GDPointer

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

-- class table GDPointer is declared before the requires
GDPointer.__index = GDPointer
GDPointer.className = "GDPointer"
GDPointer.javaClassName = "org.allbinary.game.layout.GDPointer"

function GDPointer:_init_fields()
    self.visible_pGDPointer = true
    self.latestButton_f_pGDPointer = 1
    if self.rightPresses_f_pGDPointer == nil then self.rightPresses_f_pGDPointer = 0 end
end

function GDPointer._jinit(self)
    GDPointer._init_fields(self)
    return self
end

function GDPointer.new()
    return GDPointer._jinit(setmetatable({}, GDPointer))
end


function GDPointer:watchButtons()
end


function GDPointer:recordButton(button)
        if button == 3 then
            self.rightPresses_f_pGDPointer = (((self.rightPresses_f_pGDPointer + 1) + 2147483648) % 4294967296 - 2147483648)
        end
        self.latestButton_f_pGDPointer = button
end


function GDPointer:rightPresses()
        return self.rightPresses_f_pGDPointer
end


function GDPointer:latestButton()
        return self.latestButton_f_pGDPointer
end


function GDPointer.getInstance()
        return GDPointer.instance_f
end


function GDPointer.install(pointer)
        GDPointer.instance_f = pointer
end


function GDPointer:setVisible(show)
        if self.visible_pGDPointer ~= show then
            self.visible_pGDPointer = show
            self:updateCursor(show)
        end
end


function GDPointer:updateCursor(show)
end

GDPointer.instance_f = GDPointer.new()

return GDPointer

