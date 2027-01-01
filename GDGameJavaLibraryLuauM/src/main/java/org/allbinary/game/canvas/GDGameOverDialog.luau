--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGameOverDialog = {}
JR.loaded["org.allbinary.game.canvas.GDGameOverDialog"] = GDGameOverDialog

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDSettingsDialog = java_lazy("org.allbinary.game.canvas.GDSettingsDialog")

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

-- Score and retry controls for the GameOverDialog extension. 
-- class table GDGameOverDialog is declared before the requires
GDGameOverDialog.__index = GDGameOverDialog
GDGameOverDialog.className = "GDGameOverDialog"
GDGameOverDialog.javaClassName = "org.allbinary.game.canvas.GDGameOverDialog"

function GDGameOverDialog:_init_fields()
    if self.header_pGDGameOverDialog == nil then self.header_pGDGameOverDialog = nil end
    if self.highScore_pGDGameOverDialog == nil then self.highScore_pGDGameOverDialog = nil end
    if self.retry_pGDGameOverDialog == nil then self.retry_pGDGameOverDialog = nil end
    if self.maximum_pGDGameOverDialog == nil then self.maximum_pGDGameOverDialog = 0 end
    if self.bounds_pGDGameOverDialog == nil then self.bounds_pGDGameOverDialog = nil end
    if self.ready_pGDGameOverDialog == nil then self.ready_pGDGameOverDialog = false end
    self.scoreLabel_pGDGameOverDialog = ""
    self.challenge_pGDGameOverDialog = ""
end


function GDGameOverDialog._jinit(self, header, highScore, retry, maximum, bounds)
    GDGameOverDialog._init_fields(self)
        self.header_pGDGameOverDialog = header
        self.highScore_pGDGameOverDialog = highScore
        self.retry_pGDGameOverDialog = retry
        self.maximum_pGDGameOverDialog = maximum
        self.bounds_pGDGameOverDialog = bounds
    return self
end

function GDGameOverDialog.new(...)
    local self = setmetatable({}, GDGameOverDialog)
    GDGameOverDialog._jinit(self, ...)
    return self
end


function GDGameOverDialog:reset()
        self.ready_pGDGameOverDialog = false
end


function GDGameOverDialog:setScore(score)
        self.scoreLabel_pGDGameOverDialog = "You got " .. tostring(score + 0) .. " points!"
        self.challenge_pGDGameOverDialog = (function() if score < self.maximum_pGDGameOverDialog then return "Can you get " .. tostring(self.maximum_pGDGameOverDialog + 0) .. " points?" else return self.highScore_pGDGameOverDialog end end)()
        self.ready_pGDGameOverDialog = true
end


function GDGameOverDialog:retryClicked(state, layer)
        return self.ready_pGDGameOverDialog and layer:isVisible() and state:titleHit(layer, self.bounds_pGDGameOverDialog) == 0
end


function GDGameOverDialog:paint(graphics, x, y, width, height)
        if not (self.ready_pGDGameOverDialog) or width <= 0 or height <= 0 or self.bounds_pGDGameOverDialog[1] <= 0 or self.bounds_pGDGameOverDialog[2] <= 0 then
            return
        end
        local font = graphics:getFont()
        local color = graphics:getColor()
        local try_ok, try_error, try_value = pcall(function()
            local center = (((x + luau_idiv(width, 2)) + 2147483648) % 4294967296 - 2147483648)
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b)
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, math.max(12, luau_idiv(height, 11))))
            GDSettingsDialog.center(graphics, self.header_pGDGameOverDialog, center, (((y + luau_idiv(height, 4)) + 2147483648) % 4294967296 - 2147483648))
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, math.max(10, luau_idiv(height, 16))))
            GDSettingsDialog.center(graphics, self.scoreLabel_pGDGameOverDialog, center, (((y + luau_idiv((((height * 2) + 2147483648) % 4294967296 - 2147483648), 5)) + 2147483648) % 4294967296 - 2147483648))
            GDSettingsDialog.center(graphics, self.challenge_pGDGameOverDialog, center, (((y + luau_idiv((((height * 3) + 2147483648) % 4294967296 - 2147483648), 5)) + 2147483648) % 4294967296 - 2147483648))
            local left = (((x + luau_idiv(luau_imul(self.bounds_pGDGameOverDialog[3], width), self.bounds_pGDGameOverDialog[1])) + 2147483648) % 4294967296 - 2147483648)
            local top = (((y + luau_idiv(luau_imul(self.bounds_pGDGameOverDialog[4], height), self.bounds_pGDGameOverDialog[2])) + 2147483648) % 4294967296 - 2147483648)
            local w = luau_idiv(luau_imul(self.bounds_pGDGameOverDialog[5], width), self.bounds_pGDGameOverDialog[1])
            local h = luau_idiv(luau_imul(self.bounds_pGDGameOverDialog[6], height), self.bounds_pGDGameOverDialog[2])
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2)
            GDSettingsDialog.center(graphics, self.retry_pGDGameOverDialog, (((left + luau_idiv(w, 2)) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv(h, 2)) + 2147483648) % 4294967296 - 2147483648))
        end)
        do -- finally
            graphics:setFont(font)
            graphics:setColor(color)
        end
        if not try_ok then error(try_error, 0) end
end

GDGameOverDialog.EMPTY = GDGameOverDialog.new("", "", "", 0, java_typed_array("I", java_new_array(0, 0)))

return GDGameOverDialog

