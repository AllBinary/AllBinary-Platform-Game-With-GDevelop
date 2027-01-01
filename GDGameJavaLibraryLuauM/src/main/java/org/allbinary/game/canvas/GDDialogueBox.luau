--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDDialogueBox = {}
JR.loaded["org.allbinary.game.canvas.GDDialogueBox"] = GDDialogueBox

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Math = JR.java_lazy("java.lang.Math")
local ArrayList = java_lazy("java.util.ArrayList")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDSettingsDialog = java_lazy("org.allbinary.game.canvas.GDSettingsDialog")
local Line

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

-- Local queued dialogue and choices. The event sheet owns the results of each choice. 
-- class table GDDialogueBox is declared before the requires
GDDialogueBox.__index = GDDialogueBox
GDDialogueBox.className = "GDDialogueBox"
GDDialogueBox.javaClassName = "org.allbinary.game.canvas.GDDialogueBox"
Line = {}
    Line.__index = Line
    Line.className = "Line"
    Line.javaClassName = "org.allbinary.game.canvas.GDDialogueBox$Line"
    GDDialogueBox.Line = Line

    function Line:_init_fields()
        if self.speaker_f_pLine == nil then self.speaker_f_pLine = nil end
        if self.body_pLine == nil then self.body_pLine = nil end
        if self.portrait_f_pLine == nil then self.portrait_f_pLine = nil end
    end
    

    function Line._jinit(self, speaker, body, portrait)
        Line._init_fields(self)
            self.speaker_f_pLine = speaker
            self.body_pLine = body
            self.portrait_f_pLine = portrait
        return self
    end

    function Line.new(...)
        local self = setmetatable({}, Line)
        Line._jinit(self, ...)
        return self
    end


function GDDialogueBox:_init_fields()
    self.lines_pGDDialogueBox = ArrayList.new()
    self.ids_pGDDialogueBox = ArrayList.new()
    self.labels_pGDDialogueBox = ArrayList.new()
    self.starts_pGDDialogueBox = ArrayList.new()
    self.ends_pGDDialogueBox = ArrayList.new()
    if self.initialSpeed_pGDDialogueBox == nil then self.initialSpeed_pGDDialogueBox = 0.0 end
    if self.openOnAdd_pGDDialogueBox == nil then self.openOnAdd_pGDDialogueBox = false end
    if self.anywhere_pGDDialogueBox == nil then self.anywhere_pGDDialogueBox = false end
    if self.initialPause_pGDDialogueBox == nil then self.initialPause_pGDDialogueBox = false end
    if self.escape_pGDDialogueBox == nil then self.escape_pGDDialogueBox = false end
    if self.initialPortrait_pGDDialogueBox == nil then self.initialPortrait_pGDDialogueBox = false end
    if self.closeAtEnd_pGDDialogueBox == nil then self.closeAtEnd_pGDDialogueBox = false end
    if self.controls_pGDDialogueBox == nil then self.controls_pGDDialogueBox = false end
    if self.widthMode_pGDDialogueBox == nil then self.widthMode_pGDDialogueBox = nil end
    if self.spacing_pGDDialogueBox == nil then self.spacing_pGDDialogueBox = 0 end
    if self.style_pGDDialogueBox == nil then self.style_pGDDialogueBox = nil end
    self.bounds_pGDDialogueBox = java_typed_array("I", java_new_array(0, 0))
    if self.current_pGDDialogueBox == nil then self.current_pGDDialogueBox = 0 end
    if self.focused_pGDDialogueBox == nil then self.focused_pGDDialogueBox = 0 end
    if self.speed_pGDDialogueBox == nil then self.speed_pGDDialogueBox = 0.0 end
    if self.revealed_pGDDialogueBox == nil then self.revealed_pGDDialogueBox = 0.0 end
    self.priorScale_pGDDialogueBox = 1.0
    if self.open_f_pGDDialogueBox == nil then self.open_f_pGDDialogueBox = false end
    if self.pause_pGDDialogueBox == nil then self.pause_pGDDialogueBox = false end
    if self.portrait_f_pGDDialogueBox == nil then self.portrait_f_pGDDialogueBox = false end
    if self.pendingClose_pGDDialogueBox == nil then self.pendingClose_pGDDialogueBox = false end
    if self.layoutDirty_pGDDialogueBox == nil then self.layoutDirty_pGDDialogueBox = false end
    self.picked_f_pGDDialogueBox = ""
    self.inputFrame_pGDDialogueBox = -(1)
    self.openedFrame_pGDDialogueBox = -(1)
    self.pickedFrame_pGDDialogueBox = -(1)
    self.advancedFrame_pGDDialogueBox = -(1)
    self.typedFrame_pGDDialogueBox = -(1)
    self.finishedFrame_pGDDialogueBox = -(1)
end


function GDDialogueBox._jinit(self, speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style)
    GDDialogueBox._init_fields(self)
        self.initialSpeed_pGDDialogueBox = speed
        self.openOnAdd_pGDDialogueBox = openOnAdd
        self.anywhere_pGDDialogueBox = anywhere
        self.initialPause_pGDDialogueBox = pause
        self.escape_pGDDialogueBox = escape
        self.initialPortrait_pGDDialogueBox = portrait
        self.closeAtEnd_pGDDialogueBox = closeAtEnd
        self.controls_pGDDialogueBox = controls
        self.widthMode_pGDDialogueBox = widthMode
        self.spacing_pGDDialogueBox = spacing
        self.style_pGDDialogueBox = style
        self:reset()
    return self
end

function GDDialogueBox.new(...)
    local self = setmetatable({}, GDDialogueBox)
    GDDialogueBox._jinit(self, ...)
    return self
end


function GDDialogueBox:reset()
        self:clear()
        self.open_f_pGDDialogueBox = false
        self.pause_pGDDialogueBox = self.initialPause_pGDDialogueBox
        self.portrait_f_pGDDialogueBox = self.initialPortrait_pGDDialogueBox
        self.speed_pGDDialogueBox = self.initialSpeed_pGDDialogueBox
        self.inputFrame_pGDDialogueBox = -(1)
        self.openedFrame_pGDDialogueBox = -(1)
        self.pickedFrame_pGDDialogueBox = -(1)
        self.finishedFrame_pGDDialogueBox = -(1)
        self.advancedFrame_pGDDialogueBox = -(1)
        self.typedFrame_pGDDialogueBox = -(1)
        self.picked_f_pGDDialogueBox = ""
end


function GDDialogueBox:clear()
        self.lines_pGDDialogueBox:clear()
        self.ids_pGDDialogueBox:clear()
        self.labels_pGDDialogueBox:clear()
        self.current_pGDDialogueBox = 0
        self.focused_pGDDialogueBox = 0
        self.revealed_pGDDialogueBox = 0.0
        self.layoutDirty_pGDDialogueBox = true
        self.bounds_pGDDialogueBox = java_typed_array("I", java_new_array(0, 0))
end


function GDDialogueBox:setPause(state, pause)
        if self.open_f_pGDDialogueBox and self.pause_pGDDialogueBox ~= pause then
            if pause then
                self.priorScale_pGDDialogueBox = state.timeScale
                state.timeScale = 0.0
            else
                state.timeScale = self.priorScale_pGDDialogueBox
            end
        end
        self.pause_pGDDialogueBox = pause
end


function GDDialogueBox:setPortrait(portrait)
        self.portrait_f_pGDDialogueBox = portrait
        self.layoutDirty_pGDDialogueBox = true
end


function GDDialogueBox:setSpeed(speed)
        self.speed_pGDDialogueBox = speed
        if speed <= 0.0 then
            self:skip()
        end
end


function GDDialogueBox:open(state)
        if not (self.open_f_pGDDialogueBox) and self.pause_pGDDialogueBox then
            self.priorScale_pGDDialogueBox = state.timeScale
            state.timeScale = 0.0
        end
        self.open_f_pGDDialogueBox = true
        self.openedFrame_pGDDialogueBox = state:frameIndex()
        self.inputFrame_pGDDialogueBox = self.openedFrame_pGDDialogueBox
        self.pendingClose_pGDDialogueBox = false
        self.current_pGDDialogueBox = 0
        self:loadLine()
end


function GDDialogueBox:close(state)
        if self.open_f_pGDDialogueBox and self.pause_pGDDialogueBox then
            state.timeScale = self.priorScale_pGDDialogueBox
        end
        self.open_f_pGDDialogueBox = false
        self.pendingClose_pGDDialogueBox = false
end


function GDDialogueBox:addLine(state, speaker, body, portrait, replace)
        if replace then
            self:clear()
        end
        self.lines_pGDDialogueBox:add(Line.new(speaker, body, portrait))
        self.pendingClose_pGDDialogueBox = false
        if not (self.open_f_pGDDialogueBox) and (self.openOnAdd_pGDDialogueBox or replace) then
            self:open(state)
        elseif self.lines_pGDDialogueBox:size() == 1 then
            self:loadLine()
        end
end


function GDDialogueBox:addChoice(id, label)
        self.ids_pGDDialogueBox:add(id)
        self.labels_pGDDialogueBox:add(label)
        self.layoutDirty_pGDDialogueBox = true
end


function GDDialogueBox:loadLine()
        self.focused_pGDDialogueBox = 0
        self.revealed_pGDDialogueBox = 0.0
        self.layoutDirty_pGDDialogueBox = true
        if self.speed_pGDDialogueBox <= 0.0 then
            self:skip()
        end
end


function GDDialogueBox:skip()
        if self.current_pGDDialogueBox < self.lines_pGDDialogueBox:size() then
            self.revealed_pGDDialogueBox = (self.lines_pGDDialogueBox:get(self.current_pGDDialogueBox).body:length() + 0.0)
        end
end


function GDDialogueBox:typing()
        return self.open_f_pGDDialogueBox and self.current_pGDDialogueBox < self.lines_pGDDialogueBox:size() and self.revealed_pGDDialogueBox < (self.lines_pGDDialogueBox:get(self.current_pGDDialogueBox).body:length() + 0.0)
end


function GDDialogueBox:waiting()
        return self.open_f_pGDDialogueBox and not (self:typing()) and (((self.current_pGDDialogueBox + 1) + 2147483648) % 4294967296 - 2147483648) == self.lines_pGDDialogueBox:size() and not (self.ids_pGDDialogueBox:isEmpty())
end


function GDDialogueBox:isOpen()
        return self.open_f_pGDDialogueBox
end


function GDDialogueBox:finished(frame)
        return self.finishedFrame_pGDDialogueBox == frame
end


function GDDialogueBox:advanced(frame)
        return self.advancedFrame_pGDDialogueBox == frame
end


function GDDialogueBox:typed(frame)
        return self.typedFrame_pGDDialogueBox == frame
end


function GDDialogueBox:chose(frame)
        return self.pickedFrame_pGDDialogueBox == frame
end


function GDDialogueBox:picked(frame)
        return (function() if self:chose(frame) then return self.picked_f_pGDDialogueBox else return "" end end)()
end


function GDDialogueBox:focusedChoice()
        return (function() if self:waiting() then return self.ids_pGDDialogueBox:get(self.focused_pGDDialogueBox) else return "" end end)()
end


function GDDialogueBox:speaker()
        return (function() if self.lines_pGDDialogueBox:isEmpty() then return "" else return self.lines_pGDDialogueBox:get(self.current_pGDDialogueBox).speaker_f end end)()
end


function GDDialogueBox:portrait()
        return (function() if self.lines_pGDDialogueBox:isEmpty() then return "" else return self.lines_pGDDialogueBox:get(self.current_pGDDialogueBox).portrait_f end end)()
end


function GDDialogueBox:lineIndex()
        return self.current_pGDDialogueBox
end


function GDDialogueBox:lineCount()
        return self.lines_pGDDialogueBox:size()
end


function GDDialogueBox:advance(state)
        if not (self.open_f_pGDDialogueBox) or self.lines_pGDDialogueBox:isEmpty() then
            return
        end
        if self:typing() then
            self:skip()
        elseif self:waiting() then
            self.picked_f_pGDDialogueBox = self.ids_pGDDialogueBox:get(self.focused_pGDDialogueBox)
            self.pickedFrame_pGDDialogueBox = state:frameIndex()
            self:clear()
            self.pendingClose_pGDDialogueBox = self.closeAtEnd_pGDDialogueBox
        elseif (((self.current_pGDDialogueBox + 1) + 2147483648) % 4294967296 - 2147483648) < self.lines_pGDDialogueBox:size() then
            self.current_pGDDialogueBox = (((self.current_pGDDialogueBox + (1)) + 2147483648) % 4294967296 - 2147483648)
            self.advancedFrame_pGDDialogueBox = state:frameIndex()
            self:loadLine()
        else
            self.finishedFrame_pGDDialogueBox = state:frameIndex()
            self:clear()
            if self.closeAtEnd_pGDDialogueBox then
                self:close(state)
            end
        end
end


function GDDialogueBox:input(state, layer)
        local frame = state:frameIndex()
        if not (self.open_f_pGDDialogueBox) or self.inputFrame_pGDDialogueBox == frame then
            return
        end
        self.inputFrame_pGDDialogueBox = frame
        if self.pendingClose_pGDDialogueBox then
            self:close(state)
            return
        end
        if self:typing() then
            local before = JR.d2i(self.revealed_pGDDialogueBox)
            self.revealed_pGDDialogueBox = math.min(self.lines_pGDDialogueBox:get(self.current_pGDDialogueBox).body:length(), self.revealed_pGDDialogueBox + self.speed_pGDDialogueBox * state.dialogueDelta)
            if JR.d2i(self.revealed_pGDDialogueBox) > before then
                self.typedFrame_pGDDialogueBox = frame
            end
        end
        if not (self.controls_pGDDialogueBox) or not (layer:isVisible()) or not (state:layerVisible(layer.gdObject.gdLayerName)) or frame - self.openedFrame_pGDDialogueBox < 2 then
            return
        end
        if self.escape_pGDDialogueBox and state:justPressed("Escape") then
            self:close(state)
            return
        end
        if self:waiting() then
            if (self.bounds_pGDDialogueBox.n or #self.bounds_pGDDialogueBox) ~= (((2 + 4 * self.ids_pGDDialogueBox:size()) + 2147483648) % 4294967296 - 2147483648) then
                self:choiceBounds(layer:getYP(), java_typed_array("I", java_new_array(0, 0)))
            end
            local hit = state:titleHit(layer, self.bounds_pGDDialogueBox)
            if hit >= 0 then
                self.focused_pGDDialogueBox = hit
                self:advance(state)
                return
            end
            if state:justPressed("Up") or state:justPressed("w") then
                self.focused_pGDDialogueBox = luau_irem(((((self.focused_pGDDialogueBox + self.ids_pGDDialogueBox:size() - 1) + 2147483648) % 4294967296 - 2147483648)), self.ids_pGDDialogueBox:size())
            elseif state:justPressed("Down") or state:justPressed("s") then
                self.focused_pGDDialogueBox = luau_irem(((((self.focused_pGDDialogueBox + 1) + 2147483648) % 4294967296 - 2147483648)), self.ids_pGDDialogueBox:size())
            end
        elseif (function() if self.anywhere_pGDDialogueBox then return state:hasDialogueClick() else return state:clicked(layer) end end)() then
            self:advance(state)
            return
        end
        if state:justPressed("Space") or state:justPressed("Return") then
            self:advance(state)
        end
end


function GDDialogueBox:choiceBounds(originY, measured)
        local width = self.style_pGDDialogueBox[GDDialogueBox.WIDTH + 1]
        local height = self.style_pGDDialogueBox[GDDialogueBox.HEIGHT + 1]
        local margin = self.style_pGDDialogueBox[GDDialogueBox.SIDE_MARGIN + 1]
        local h = self.style_pGDDialogueBox[GDDialogueBox.BUTTON_HEIGHT + 1]
        local stack = (((luau_imul(self.ids_pGDDialogueBox:size(), (h + self.spacing_pGDDialogueBox)) - self.spacing_pGDDialogueBox) + 2147483648) % 4294967296 - 2147483648)
        local gap = self.style_pGDDialogueBox[GDDialogueBox.GAP + 1]
        local top = (function() if originY >= (((stack + gap + 8) + 2147483648) % 4294967296 - 2147483648) then return (((-(stack) - gap) + 2147483648) % 4294967296 - 2147483648) else return (((height + gap) + 2147483648) % 4294967296 - 2147483648) end end)()
        local shape = java_typed_array("I", java_new_array(0, (((2 + 4 * self.ids_pGDDialogueBox:size()) + 2147483648) % 4294967296 - 2147483648)))
        shape[1] = width
        shape[2] = height
        local widest = 0
        for java_i_N74443, label in JR.each(measured) do
            widest = math.max(widest, label)
        end
        do
            local i = 0
            while i < self.ids_pGDDialogueBox:size() do
            local w = self.style_pGDDialogueBox[GDDialogueBox.BUTTON_WIDTH + 1]
            if i < (measured.n or #measured) and (string.sub(self.widthMode_pGDDialogueBox, 1, #"Fit to") == "Fit to") then
                local text = (function() if (self.widthMode_pGDDialogueBox == "Fit to each label") then return measured[i + 1] else return widest end end)()
                w = math.min((((width - 2 * margin) + 2147483648) % 4294967296 - 2147483648), math.max(self.style_pGDDialogueBox[GDDialogueBox.MINIMUM_WIDTH + 1], (((text + h) + 2147483648) % 4294967296 - 2147483648)))
            end
            local start = (((2 + i * 4) + 2147483648) % 4294967296 - 2147483648)
            shape[start + 1] = (((width - margin - w) + 2147483648) % 4294967296 - 2147483648)
            shape[start + 1 + 1] = (((top + luau_imul(i, (h + self.spacing_pGDDialogueBox))) + 2147483648) % 4294967296 - 2147483648)
            shape[start + 2 + 1] = w
            shape[start + 3 + 1] = h
            i = i + (1)
            end
        end
        self.bounds_pGDDialogueBox = shape
end


function GDDialogueBox:layoutBodyText(text, font, width)
        self.starts_pGDDialogueBox:clear()
        self.ends_pGDDialogueBox:clear()
        local first = 0
        while first < #text do
            local end_ = first
            local space = -(1)
            while end_ < #text and string.sub(text, (end_) + 1, (end_) + 1) ~= "\n" do
                if end_ > first and font:stringWidth(string.sub(text, (first) + 1, (((end_ + 1) + 2147483648) % 4294967296 - 2147483648))) > width then
                    break
                end
                if string.sub(text, (end_) + 1, (end_) + 1) == " " then
                    space = end_
                end
                end_ = (((end_ + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
            if end_ < #text and string.sub(text, (end_) + 1, (end_) + 1) ~= "\n" and space > first then
                end_ = space
            end
            self.starts_pGDDialogueBox:add(first)
            self.ends_pGDDialogueBox:add(end_)
            first = end_
            while first < #text and string.sub(text, (first) + 1, (first) + 1) == " " do
                first = (((first + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
            if first < #text and string.sub(text, (first) + 1, (first) + 1) == "\n" then
                first = (((first + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
end


function GDDialogueBox:paint(graphics, x, y, width, height)
        if not (self.open_f_pGDDialogueBox) or self.lines_pGDDialogueBox:isEmpty() or width <= 0 or height <= 0 then
            return
        end
        local line = self.lines_pGDDialogueBox:get(self.current_pGDDialogueBox)
        local previous = graphics:getFont()
        local color = graphics:getColor()
        local sx = (width + 0.0) / (self.style_pGDDialogueBox[GDDialogueBox.WIDTH + 1] + 0.0)
        local sy = (height + 0.0) / (self.style_pGDDialogueBox[GDDialogueBox.HEIGHT + 1] + 0.0)
        local hasPortrait = self.portrait_f_pGDDialogueBox and not (line.portrait_f:isEmpty()) and self.style_pGDDialogueBox[GDDialogueBox.FULL_LEFT + 1] < self.style_pGDDialogueBox[GDDialogueBox.BODY_LEFT + 1]
        local left = (function() if hasPortrait then return self.style_pGDDialogueBox[GDDialogueBox.BODY_LEFT + 1] else return self.style_pGDDialogueBox[GDDialogueBox.FULL_LEFT + 1] end end)()
        local textWidth = math.max(1, JR.d2i(((((((self.style_pGDDialogueBox[GDDialogueBox.BODY_WIDTH + 1] + self.style_pGDDialogueBox[GDDialogueBox.BODY_LEFT + 1] - left) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * sx)))
        local top = (((y + JR.d2i(((self.style_pGDDialogueBox[GDDialogueBox.BODY_TOP + 1] + 0.0) * sy))) + 2147483648) % 4294967296 - 2147483648)
        local accent = (function() if self.style_pGDDialogueBox[GDDialogueBox.WIDTH + 1] > 800 then return 0x296451 else return 0x246181 end end)()
        local try_ok, try_error, try_value = pcall(function()
            local normal = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, math.max(10, luau_idiv(height, 11)))
            local bold = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, math.max(10, luau_idiv(height, 11)))
            if self.layoutDirty_pGDDialogueBox then
                self:layoutBodyText(line.body, normal, textWidth)
                local widths = java_typed_array("I", java_new_array(0, self.labels_pGDDialogueBox:size()))
                for i = 0, (widths.n or #widths) - 1 do
                    widths[i + 1] = JR.d2i(math.ceil((bold:stringWidth(self.labels_pGDDialogueBox:get(i)) + 0.0) / sx))
                end
                self:choiceBounds(JR.d2i(((y + 0.0) / sy)), widths)
                self.layoutDirty_pGDDialogueBox = false
            end
            GDSettingsDialog.box(graphics, x, (((y + luau_idiv(height, 8)) + 2147483648) % 4294967296 - 2147483648), width, luau_idiv((((height * 7) + 2147483648) % 4294967296 - 2147483648), 8), accent)
            GDSettingsDialog.box(graphics, (((x + 4) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv(height, 8) + 4) + 2147483648) % 4294967296 - 2147483648), (((width - 8) + 2147483648) % 4294967296 - 2147483648), luau_idiv((((height * 7) + 2147483648) % 4294967296 - 2147483648), 8) - 8, 0x162338)
            graphics:setFont(bold)
            if not (line.speaker_f:isEmpty()) then
                local plate = math.min(luau_idiv((((width * 4) + 2147483648) % 4294967296 - 2147483648), 5), math.max(luau_idiv(width, 4), (((bold:stringWidth(line.speaker_f) + 40) + 2147483648) % 4294967296 - 2147483648)))
                GDSettingsDialog.box(graphics, (((x + luau_idiv(width, 16)) + 2147483648) % 4294967296 - 2147483648), y, plate, luau_idiv(height, 4), accent)
                GDSettingsDialog.center(graphics, line.speaker_f, (((x + luau_idiv(width, 16) + luau_idiv(plate, 2)) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv(height, 8)) + 2147483648) % 4294967296 - 2147483648))
            end
            if hasPortrait then
                local inset = (((x + JR.d2i(((self.style_pGDDialogueBox[GDDialogueBox.FULL_LEFT + 1] + 0.0) * sx))) + 2147483648) % 4294967296 - 2147483648)
                local size = (((JR.d2i(((((((left - self.style_pGDDialogueBox[GDDialogueBox.FULL_LEFT + 1]) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * sx)) - 14) + 2147483648) % 4294967296 - 2147483648)
                GDSettingsDialog.box(graphics, inset, top, size, size, accent)
                GDSettingsDialog.center(graphics, line.portrait_f, (((inset + luau_idiv(size, 2)) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv(size, 2)) + 2147483648) % 4294967296 - 2147483648))
            end
            graphics:setFont(normal)
            do
                local i = 0
                while i < self.starts_pGDDialogueBox:size() do
                local start = self.starts_pGDDialogueBox:get(i)
                local end_ = math.min(self.ends_pGDDialogueBox:get(i), JR.d2i(self.revealed_pGDDialogueBox))
                if end_ <= start then
                    i = i + (1); continue
                end
                GDSettingsDialog.text(graphics, line.body:substring(start, end_), (((x + JR.d2i(((left + 0.0) * sx))) + 2147483648) % 4294967296 - 2147483648), (((top + luau_imul(i, normal:getHeight()) + luau_idiv(normal:getHeight(), 2)) + 2147483648) % 4294967296 - 2147483648), 0xffffff)
                i = i + (1)
                end
            end
            if self:waiting() then
                graphics:setFont(bold)
                do
                    local i = 0
                    while i < self.ids_pGDDialogueBox:size() do
                    local start = (((2 + 4 * i) + 2147483648) % 4294967296 - 2147483648)
                    local bx = (((x + JR.d2i(((self.bounds_pGDDialogueBox[start + 1] + 0.0) * sx))) + 2147483648) % 4294967296 - 2147483648)
                    local by = (((y + JR.d2i(((self.bounds_pGDDialogueBox[start + 1 + 1] + 0.0) * sy))) + 2147483648) % 4294967296 - 2147483648)
                    local w = JR.d2i(((self.bounds_pGDDialogueBox[start + 2 + 1] + 0.0) * sx))
                    local h = JR.d2i(((self.bounds_pGDDialogueBox[start + 3 + 1] + 0.0) * sy))
                    GDSettingsDialog.box(graphics, bx, by, w, h, (function() if i == self.focused_pGDDialogueBox then return 0x8c5b26 else return accent end end)())
                    GDSettingsDialog.center(graphics, self.labels_pGDDialogueBox:get(i), (((bx + luau_idiv(w, 2)) + 2147483648) % 4294967296 - 2147483648), (((by + luau_idiv(h, 2)) + 2147483648) % 4294967296 - 2147483648))
                    i = i + (1)
                    end
                end
            elseif not (self:typing()) then
                GDSettingsDialog.text(graphics, ">", (((x + width - 46) + 2147483648) % 4294967296 - 2147483648), (((y + height - 34) + 2147483648) % 4294967296 - 2147483648), 0xffdc84)
            end
        end)
        do -- finally
            graphics:setFont(previous)
            graphics:setColor(color)
        end
        if not try_ok then error(try_error, 0) end
end

GDDialogueBox.EMPTY = GDDialogueBox.new(0, false, false, false, false, false, false, false, "", 0, java_typed_array("I", java_new_array(0, 0)))
GDDialogueBox.WIDTH = 0
GDDialogueBox.HEIGHT = 1
GDDialogueBox.BODY_LEFT = 2
GDDialogueBox.BODY_TOP = 3
GDDialogueBox.BODY_WIDTH = 4
GDDialogueBox.FULL_LEFT = 5
GDDialogueBox.BUTTON_WIDTH = 6
GDDialogueBox.BUTTON_HEIGHT = 7
GDDialogueBox.SIDE_MARGIN = 8
GDDialogueBox.MINIMUM_WIDTH = 9
GDDialogueBox.GAP = 10

return GDDialogueBox

