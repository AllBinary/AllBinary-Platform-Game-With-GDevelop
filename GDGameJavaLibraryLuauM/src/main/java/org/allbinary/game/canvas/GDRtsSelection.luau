--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDRtsSelection = {}
JR.loaded["org.allbinary.game.canvas.GDRtsSelection"] = GDRtsSelection

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local HashSet = java_lazy("java.util.HashSet")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- Tracks the drag preview independently of the committed selection. 
-- class table GDRtsSelection is declared before the requires
GDRtsSelection.__index = GDRtsSelection
GDRtsSelection.className = "GDRtsSelection"
GDRtsSelection.javaClassName = "org.allbinary.game.canvas.GDRtsSelection"

function GDRtsSelection:_init_fields()
    self.selected_pGDRtsSelection = HashSet.new()
    self.preview_pGDRtsSelection = HashSet.new()
    if self.startX_pGDRtsSelection == nil then self.startX_pGDRtsSelection = 0 end
    if self.startY_pGDRtsSelection == nil then self.startY_pGDRtsSelection = 0 end
    if self.dragging_pGDRtsSelection == nil then self.dragging_pGDRtsSelection = false end
    if self.additive_pGDRtsSelection == nil then self.additive_pGDRtsSelection = false end
    if self.subtractive_pGDRtsSelection == nil then self.subtractive_pGDRtsSelection = false end
end

function GDRtsSelection._jinit(self)
    GDRtsSelection._init_fields(self)
    return self
end

function GDRtsSelection.new()
    return GDRtsSelection._jinit(setmetatable({}, GDRtsSelection))
end


function GDRtsSelection:reset()
        self.selected_pGDRtsSelection:clear()
        self.preview_pGDRtsSelection:clear()
        self.dragging_pGDRtsSelection = false
end


function GDRtsSelection:contains(unit, pending)
        return ((function() if pending then return self.preview_pGDRtsSelection else return self.selected_pGDRtsSelection end end)()):contains(unit)
end


-- throws Exception
function GDRtsSelection:update(state, units, painter, x, y, button, add, subtract, color)
        painter:control():beginFrame()
        local pressed = state:pointerDown(button)
        if pressed and not (self.dragging_pGDRtsSelection) then
            self.dragging_pGDRtsSelection = true
            self.startX_pGDRtsSelection = x
            self.startY_pGDRtsSelection = y
            self.additive_pGDRtsSelection = state:held(add)
            self.subtractive_pGDRtsSelection = state:held(subtract)
            if not (self.additive_pGDRtsSelection) and not (self.subtractive_pGDRtsSelection) then
                self.selected_pGDRtsSelection:clear()
            end
        end
        if not (self.dragging_pGDRtsSelection) then
            return
        end
        local left = math.min(self.startX_pGDRtsSelection, x)
        local right = math.max(self.startX_pGDRtsSelection, x)
        local top = math.min(self.startY_pGDRtsSelection, y)
        local bottom = math.max(self.startY_pGDRtsSelection, y)
        local box = left ~= right and top ~= bottom
        if pressed and box then
            painter:control():rectangle(left, top, right, bottom, color)
        end
        self.preview_pGDRtsSelection:clear()
        for java_i_N67029, unit in JR.each(units) do
            if unit:isDestroyed() then
                self.selected_pGDRtsSelection:remove(unit)
                continue
            end
            local anyType = unit.gdObject
            local centerX = (((anyType:CenterX() - unit:spriteOriginX()) + 2147483648) % 4294967296 - 2147483648)
            local centerY = (((anyType:CenterY() - unit:spriteOriginY()) + 2147483648) % 4294967296 - 2147483648)
            local contains = (function() if box then return centerX >= left and centerX <= right and centerY >= top and centerY <= bottom else return unit:pathContains(x, y) end end)()
            if contains then
                self.preview_pGDRtsSelection:add(unit)
            end
        end
        if not (pressed) then
            if self.subtractive_pGDRtsSelection then
                self.selected_pGDRtsSelection:removeAll(self.preview_pGDRtsSelection)
            else
                self.selected_pGDRtsSelection:addAll(self.preview_pGDRtsSelection)
            end
            self.preview_pGDRtsSelection:clear()
            self.dragging_pGDRtsSelection = false
        end
end

return GDRtsSelection

