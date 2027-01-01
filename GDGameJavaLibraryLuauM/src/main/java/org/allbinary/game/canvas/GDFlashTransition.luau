--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDFlashTransition = {}
JR.loaded["org.allbinary.game.canvas.GDFlashTransition"] = GDFlashTransition

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Arrays = java_lazy("java.util.Arrays")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

-- The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
-- class table GDFlashTransition is declared before the requires
GDFlashTransition.__index = GDFlashTransition
GDFlashTransition.className = "GDFlashTransition"
GDFlashTransition.javaClassName = "org.allbinary.game.canvas.GDFlashTransition"

function GDFlashTransition:_init_fields()
    if self.clock_pGDFlashTransition == nil then self.clock_pGDFlashTransition = nil end
    if self.start_pGDFlashTransition == nil then self.start_pGDFlashTransition = 0 end
    if self.duration_pGDFlashTransition == nil then self.duration_pGDFlashTransition = 0 end
    if self.color_pGDFlashTransition == nil then self.color_pGDFlashTransition = 0 end
    if self.opacity_pGDFlashTransition == nil then self.opacity_pGDFlashTransition = 0 end
    if self.type_pGDFlashTransition == nil then self.type_pGDFlashTransition = nil end
    if self.direction_pGDFlashTransition == nil then self.direction_pGDFlashTransition = nil end
    self.row_pGDFlashTransition = java_typed_array("I", java_new_array(0, 0))
end


function GDFlashTransition._jinit(self, clock, color, seconds, type, direction, opacity)
    GDFlashTransition._init_fields(self)
        self.clock_pGDFlashTransition = clock
        self.start_pGDFlashTransition = clock:sceneTime()
        self.duration_pGDFlashTransition = math.max(0, math.floor(seconds * 1000.0 + 0.5))
        self.color_pGDFlashTransition = JR.band(color, 0xffffff)
        self.opacity_pGDFlashTransition = (function() if opacity <= 0 then return 255 else return math.min(255, opacity) end end)()
        self.type_pGDFlashTransition = (function() if (#type == 0) then return "Flash" else return type end end)()
        self.direction_pGDFlashTransition = direction
    return self
end

function GDFlashTransition.new(...)
    local self = setmetatable({}, GDFlashTransition)
    GDFlashTransition._jinit(self, ...)
    return self
end


function GDFlashTransition:ended()
        return self.clock_pGDFlashTransition:sceneTime() - self.start_pGDFlashTransition >= self.duration_pGDFlashTransition
end


function GDFlashTransition:progress()
        local elapsed = math.max(0, self.clock_pGDFlashTransition:sceneTime() - self.start_pGDFlashTransition)
        local t = (function() if self.duration_pGDFlashTransition == 0 then return 1 else return math.min(1.0, (elapsed + 0.0) / (self.duration_pGDFlashTransition + 0.0)) end end)()
        if (self.direction_pGDFlashTransition == "Backward") then
            return 1.0 - t
        end
        if (self.direction_pGDFlashTransition == "Both") then
            return math.min(2.0 * t, 2.0 * (1.0 - t))
        end
        return t
end


function GDFlashTransition:paint(graphics)
        local progress = self:progress()
        if progress <= 0.0 then
            return
        end
        local left = graphics:getClipX()
        local top = graphics:getClipY()
        local width = graphics:getClipWidth()
        local height = graphics:getClipHeight()
        if width <= 0 or height <= 0 then
            return
        end
        local alpha = (function() if (self.type_pGDFlashTransition == "Flash") then return JR.toint(math.floor(progress * (self.opacity_pGDFlashTransition + 0.0) + 0.5)) else return self.opacity_pGDFlashTransition end end)()
        if alpha == 0 then
            return
        end
        local w = (function() if (self.type_pGDFlashTransition == "Horizontal") then return JR.toint(math.floor(progress * (width + 0.0) + 0.5)) else return width end end)()
        local h = (function() if (self.type_pGDFlashTransition == "Vertical") then return JR.toint(math.floor(progress * (height + 0.0) + 0.5)) else return height end end)()
        if w == 0 or h == 0 then
            return
        end
        local circle = (self.type_pGDFlashTransition == "Circular") and progress < 1.0
        local radius = JR.d2i(math.ceil((require("java.lang.Math").hypot(width, height) * 0.5 + 1.0) * progress))
        if alpha == 255 then
            local original = graphics:getColor()
            local try_ok, try_error, try_value = pcall(function()
                graphics:setColor(JR.bor((0xff000000 - 0x100000000), self.color_pGDFlashTransition))
                if circle then
                    graphics:fillArc((((left + luau_idiv(width, 2) - radius) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv(height, 2) - radius) + 2147483648) % 4294967296 - 2147483648), (((radius * 2) + 2147483648) % 4294967296 - 2147483648), (((radius * 2) + 2147483648) % 4294967296 - 2147483648), 0, 360)
                else
                    graphics:fillRect(left, top, w, h)
                end
            end)
            do -- finally
                graphics:setColor(original)
            end
            if not try_ok then error(try_error, 0) end
            return
        end
        if (self.row_pGDFlashTransition.n or #self.row_pGDFlashTransition) < w then
            self.row_pGDFlashTransition = java_typed_array("I", java_new_array(0, w))
        end
        Arrays.fill(self.row_pGDFlashTransition, JR.bor((JR.lshift(alpha, 24)), self.color_pGDFlashTransition))
        for y = 0, h - 1 do
            local inset = 0
            if circle then
                local dy = (((y - luau_idiv(height, 2)) + 2147483648) % 4294967296 - 2147483648)
                if ((math.abs(dy) + 2147483648) % 4294967296 - 2147483648) >= radius then
                    continue
                end
                local half = JR.d2i(math.sqrt((radius + 0.0) * (radius + 0.0) - (dy + 0.0) * (dy + 0.0)))
                inset = math.max(0, (((luau_idiv(width, 2) - half) + 2147483648) % 4294967296 - 2147483648))
            end
            graphics:drawRGB(self.row_pGDFlashTransition, 0, w, (((left + inset) + 2147483648) % 4294967296 - 2147483648), (((top + y) + 2147483648) % 4294967296 - 2147483648), (((w - 2 * inset) + 2147483648) % 4294967296 - 2147483648), 1, true)
        end
end

GDFlashTransition.NONE = java_new_array(nil, 0)

return GDFlashTransition

