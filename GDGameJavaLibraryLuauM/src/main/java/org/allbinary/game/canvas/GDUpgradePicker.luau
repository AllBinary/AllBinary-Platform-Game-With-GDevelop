--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDUpgradePicker = {}
JR.loaded["org.allbinary.game.canvas.GDUpgradePicker"] = GDUpgradePicker

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local ArrayList = java_lazy("java.util.ArrayList")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDSettingsDialog = java_lazy("org.allbinary.game.canvas.GDSettingsDialog")
local Card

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

-- Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
-- class table GDUpgradePicker is declared before the requires
GDUpgradePicker.__index = GDUpgradePicker
GDUpgradePicker.className = "GDUpgradePicker"
GDUpgradePicker.javaClassName = "org.allbinary.game.canvas.GDUpgradePicker"
Card = {}
    Card.__index = Card
    Card.className = "Card"
    Card.javaClassName = "org.allbinary.game.canvas.GDUpgradePicker$Card"
    GDUpgradePicker.Card = Card

    function Card:_init_fields()
        if self.id == nil then self.id = nil end
        if self.title == nil then self.title = nil end
        if self.description_f == nil then self.description_f = nil end
        if self.icon == nil then self.icon = nil end
        if self.rarity == nil then self.rarity = nil end
        if self.badge == nil then self.badge = nil end
        if self.stat == nil then self.stat = nil end
    end
    

    function Card._jinit(self, id, title, description, icon, rarity, badge, stat)
        Card._init_fields(self)
            self.id = id
            self.title = title
            self.description_f = description
            self.icon = icon
            self.rarity = rarity
            self.badge = badge
            self.stat = stat
        return self
    end

    function Card.new(...)
        local self = setmetatable({}, Card)
        Card._jinit(self, ...)
        return self
    end
    

    function Card:color()
            if (string.lower(("Legendary")) == string.lower(self.rarity)) then
                return 0xffbd42
            end
            if (string.lower(("Epic")) == string.lower(self.rarity)) then
                return 0xc48aff
            end
            if (string.lower(("Rare")) == string.lower(self.rarity)) then
                return 0x61c9ff
            end
            return 0x7be3b2
    end


function GDUpgradePicker:_init_fields()
    self.cards_pGDUpgradePicker = ArrayList.new()
    if self.originalTitle_pGDUpgradePicker == nil then self.originalTitle_pGDUpgradePicker = nil end
    if self.originalSubtitle_pGDUpgradePicker == nil then self.originalSubtitle_pGDUpgradePicker = nil end
    if self.originalRerollText_pGDUpgradePicker == nil then self.originalRerollText_pGDUpgradePicker = nil end
    if self.originalCount_pGDUpgradePicker == nil then self.originalCount_pGDUpgradePicker = 0 end
    if self.spacing_pGDUpgradePicker == nil then self.spacing_pGDUpgradePicker = 0 end
    if self.pause_pGDUpgradePicker == nil then self.pause_pGDUpgradePicker = false end
    if self.darken_pGDUpgradePicker == nil then self.darken_pGDUpgradePicker = false end
    if self.escape_pGDUpgradePicker == nil then self.escape_pGDUpgradePicker = false end
    self.lastFrame_pGDUpgradePicker = -(1)
    self.pickedFrame_pGDUpgradePicker = -(1)
    self.rerollFrame_pGDUpgradePicker = -(1)
    self.picked_f_pGDUpgradePicker = ""
    if self.focused_pGDUpgradePicker == nil then self.focused_pGDUpgradePicker = 0 end
    self.bounds_pGDUpgradePicker = java_typed_array("I", java_new_array(0, 0))
    if self.opened_pGDUpgradePicker == nil then self.opened_pGDUpgradePicker = false end
    self.previousScale_pGDUpgradePicker = 1.0
    if self.title == nil then self.title = nil end
    if self.subtitle == nil then self.subtitle = nil end
    if self.rerollText == nil then self.rerollText = nil end
    if self.rerolls == nil then self.rerolls = 0 end
end


function GDUpgradePicker._jinit(self, title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    GDUpgradePicker._init_fields(self)
        self.originalTitle_pGDUpgradePicker = title
        self.originalSubtitle_pGDUpgradePicker = subtitle
        self.originalRerollText_pGDUpgradePicker = rerollText
        self.originalCount_pGDUpgradePicker = math.max(0, rerolls)
        self.spacing_pGDUpgradePicker = math.max(0, spacing)
        self.pause_pGDUpgradePicker = pause
        self.darken_pGDUpgradePicker = darken
        self.escape_pGDUpgradePicker = escape
        self:reset()
    return self
end

function GDUpgradePicker.new(...)
    local self = setmetatable({}, GDUpgradePicker)
    GDUpgradePicker._jinit(self, ...)
    return self
end


function GDUpgradePicker:reset()
        self:clear()
        self.title = self.originalTitle_pGDUpgradePicker
        self.subtitle = self.originalSubtitle_pGDUpgradePicker
        self.rerollText = self.originalRerollText_pGDUpgradePicker
        self.rerolls = self.originalCount_pGDUpgradePicker
        self.opened_pGDUpgradePicker = false
        self.lastFrame_pGDUpgradePicker = -(1)
        self.pickedFrame_pGDUpgradePicker = -(1)
        self.rerollFrame_pGDUpgradePicker = -(1)
        self.picked_f_pGDUpgradePicker = ""
end


function GDUpgradePicker:clear()
        self.cards_pGDUpgradePicker:clear()
        self.focused_pGDUpgradePicker = 0
        self.bounds_pGDUpgradePicker = java_typed_array("I", java_new_array(0, 0))
end


function GDUpgradePicker:add(id, title, description, icon, rarity, badge, stat)
        self.cards_pGDUpgradePicker:add(Card.new(id, title, description, icon, rarity, badge, stat))
end


function GDUpgradePicker:count()
        return self.cards_pGDUpgradePicker:size()
end


function GDUpgradePicker:isOpen()
        return self.opened_pGDUpgradePicker
end


function GDUpgradePicker:rerolled(frame)
        return self.rerollFrame_pGDUpgradePicker == frame
end


function GDUpgradePicker:wasPicked(frame)
        return self.pickedFrame_pGDUpgradePicker == frame
end


function GDUpgradePicker:picked(frame, id)
        return self:wasPicked(frame) and (self.picked_f_pGDUpgradePicker == id)
end


function GDUpgradePicker:open(state)
        if not (self.opened_pGDUpgradePicker) and self.pause_pGDUpgradePicker then
            self.previousScale_pGDUpgradePicker = state.timeScale
            state.timeScale = 0.0
        end
        self.opened_pGDUpgradePicker = true
        self.lastFrame_pGDUpgradePicker = state:frameIndex()
        self.focused_pGDUpgradePicker = 0
end


function GDUpgradePicker:close(state)
        if self.opened_pGDUpgradePicker and self.pause_pGDUpgradePicker then
            state.timeScale = self.previousScale_pGDUpgradePicker
        end
        self.opened_pGDUpgradePicker = false
end


function GDUpgradePicker:layout(width, height)
        local count = self.cards_pGDUpgradePicker:size()
        local length = (((2 + luau_imul(4, (count + 1))) + 2147483648) % 4294967296 - 2147483648)
        if (self.bounds_pGDUpgradePicker.n or #self.bounds_pGDUpgradePicker) == length and self.bounds_pGDUpgradePicker[1] == width and self.bounds_pGDUpgradePicker[2] == height then
            return
        end
        self.bounds_pGDUpgradePicker = java_typed_array("I", java_new_array(0, length))
        self.bounds_pGDUpgradePicker[1] = width
        self.bounds_pGDUpgradePicker[2] = height
        local gap = math.min(self.spacing_pGDUpgradePicker, luau_idiv(width, (luau_imul(3, (count + 1)))))
        local cardWidth = luau_ldiv(((((width - luau_imul((count + 1), gap)) + 2147483648) % 4294967296 - 2147483648)), math.max(1, count))
        for i = 0, count - 1 do
            local start = (((2 + 4 * i) + 2147483648) % 4294967296 - 2147483648)
            self.bounds_pGDUpgradePicker[start + 1] = (((gap + luau_imul(i, (cardWidth + gap))) + 2147483648) % 4294967296 - 2147483648)
            self.bounds_pGDUpgradePicker[start + 1 + 1] = luau_idiv(height, 5)
            self.bounds_pGDUpgradePicker[start + 2 + 1] = cardWidth
            self.bounds_pGDUpgradePicker[start + 3 + 1] = luau_idiv((((height * 3) + 2147483648) % 4294967296 - 2147483648), 5)
        end
        self.bounds_pGDUpgradePicker[length - 4 + 1] = luau_idiv(width, 3)
        self.bounds_pGDUpgradePicker[length - 3 + 1] = luau_idiv((((height * 5) + 2147483648) % 4294967296 - 2147483648), 6)
        self.bounds_pGDUpgradePicker[length - 2 + 1] = luau_idiv(width, 3)
        self.bounds_pGDUpgradePicker[length - 1 + 1] = luau_idiv(height, 8)
end


function GDUpgradePicker:input(state, layer)
        local frame = state:frameIndex()
        if not (self.opened_pGDUpgradePicker) or self.lastFrame_pGDUpgradePicker == frame or self.cards_pGDUpgradePicker:isEmpty() or not (layer:isVisible()) then
            return
        end
        self.lastFrame_pGDUpgradePicker = frame
        self:layout(layer.gdObject.width, layer.gdObject.height)
        local hit = state:titleHit(layer, self.bounds_pGDUpgradePicker)
        local count = self.cards_pGDUpgradePicker:size()
        if self.escape_pGDUpgradePicker and state:justPressed("Escape") then
            self:close(state)
            return
        end
        local selection = hit
        if selection < 0 then
            do
                local i = 0
                while i < math.min(4, count) do
                if state:justPressed("Num" .. tostring((i + 1) + 0)) then
                    selection = i
                    break
                end
                i = i + (1)
                end
            end
        end
        if self.rerolls > 0 and (hit == count or (selection < 0 and state:justPressed("r"))) then
            self.rerolls = (((self.rerolls - (1)) + 2147483648) % 4294967296 - 2147483648)
            self.rerollFrame_pGDUpgradePicker = frame
            return
        end
        if selection < 0 then
            if state:justPressed("Right") or state:justPressed("d") then
                self.focused_pGDUpgradePicker = luau_irem(((((self.focused_pGDUpgradePicker + 1) + 2147483648) % 4294967296 - 2147483648)), count)
            elseif state:justPressed("Left") or state:justPressed("a") then
                self.focused_pGDUpgradePicker = luau_irem(((((self.focused_pGDUpgradePicker + count - 1) + 2147483648) % 4294967296 - 2147483648)), count)
            end
            if state:justPressed("Space") or state:justPressed("Return") then
                selection = self.focused_pGDUpgradePicker
            end
        end
        if selection >= 0 and selection < count then
            self.picked_f_pGDUpgradePicker = self.cards_pGDUpgradePicker:get(selection).id
            self.pickedFrame_pGDUpgradePicker = frame
            self:close(state)
        end
end


function GDUpgradePicker.description(graphics, text, center, y, width)
        local font = graphics:getFont()
        local start = 0
        do
            local row = 0
            while row < 3 and start < #text do
            local end_ = #text
            while end_ > (((start + 1) + 2147483648) % 4294967296 - 2147483648) and font:stringWidth(string.sub(text, (start) + 1, end_)) > width do
                end_ = (((end_ - (1)) + 2147483648) % 4294967296 - 2147483648)
            end
            if end_ < #text then
                local space = text:lastIndexOf(" ", end_)
                if space > start then
                    end_ = space
                end
            end
            GDSettingsDialog.center(graphics, string.sub(text, (start) + 1, end_), center, (((y + luau_imul(row, font:getHeight())) + 2147483648) % 4294967296 - 2147483648))
            start = end_
            while start < #text and string.sub(text, (start) + 1, (start) + 1) == " " do
                start = (((start + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
            row = (((row + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
end


function GDUpgradePicker:paint(graphics, x, y, width, height)
        if not (self.opened_pGDUpgradePicker) or width <= 0 or height <= 0 then
            return
        end
        self:layout(width, height)
        local font = graphics:getFont()
        local color = graphics:getColor()
        local try_ok, try_error, try_value = pcall(function()
            if self.darken_pGDUpgradePicker then
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30)
            end
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, math.max(12, luau_idiv(height, 16))))
            GDSettingsDialog.center(graphics, self.title, (((x + luau_idiv(width, 2)) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv(height, 15)) + 2147483648) % 4294967296 - 2147483648))
            local regular = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, math.max(10, luau_idiv(height, 30)))
            graphics:setFont(regular)
            GDSettingsDialog.center(graphics, self.subtitle, (((x + luau_idiv(width, 2)) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv(height, 7)) + 2147483648) % 4294967296 - 2147483648))
            do
                local i = 0
                while i < self.cards_pGDUpgradePicker:size() do
                local card = self.cards_pGDUpgradePicker:get(i)
                local offset = (((2 + 4 * i) + 2147483648) % 4294967296 - 2147483648)
                local left = (((x + self.bounds_pGDUpgradePicker[offset + 1]) + 2147483648) % 4294967296 - 2147483648)
                local top = (((y + self.bounds_pGDUpgradePicker[offset + 1 + 1]) + 2147483648) % 4294967296 - 2147483648)
                local w = self.bounds_pGDUpgradePicker[offset + 2 + 1]
                local h = self.bounds_pGDUpgradePicker[offset + 3 + 1]
                local center = (((left + luau_idiv(w, 2)) + 2147483648) % 4294967296 - 2147483648)
                GDSettingsDialog.box(graphics, left, top, w, h, (function() if i == self.focused_pGDUpgradePicker then return 0xffffff else return card:color() end end)())
                GDSettingsDialog.box(graphics, (((left + 4) + 2147483648) % 4294967296 - 2147483648), (((top + 4) + 2147483648) % 4294967296 - 2147483648), (((w - 8) + 2147483648) % 4294967296 - 2147483648), (((h - 8) + 2147483648) % 4294967296 - 2147483648), (function() if i == self.focused_pGDUpgradePicker then return 0x394575 else return 0x283253 end end)())
                GDSettingsDialog.text(graphics, tostring((i + 1) + 0) .. "  " .. JR.to_string(card.rarity), (((left + 14) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv(h, 10)) + 2147483648) % 4294967296 - 2147483648), card:color())
                GDSettingsDialog.center(graphics, card.badge, center, (((top + luau_idiv(h, 4)) + 2147483648) % 4294967296 - 2147483648))
                graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, math.max(11, math.min(luau_idiv(w, 10), luau_idiv(h, 13)))))
                GDSettingsDialog.center(graphics, card.title, center, (((top + luau_idiv((((h * 2) + 2147483648) % 4294967296 - 2147483648), 5)) + 2147483648) % 4294967296 - 2147483648))
                graphics:setFont(regular)
                GDUpgradePicker.description(graphics, card.description_f, center, (((top + luau_idiv((((h * 11) + 2147483648) % 4294967296 - 2147483648), 20)) + 2147483648) % 4294967296 - 2147483648), (((w - 26) + 2147483648) % 4294967296 - 2147483648))
                GDSettingsDialog.center(graphics, card.stat, center, (((top + luau_idiv((((h * 7) + 2147483648) % 4294967296 - 2147483648), 8)) + 2147483648) % 4294967296 - 2147483648))
                i = i + (1)
                end
            end
            local button = (self.bounds_pGDUpgradePicker.n or #self.bounds_pGDUpgradePicker) - 4
            GDSettingsDialog.box(graphics, (((x + self.bounds_pGDUpgradePicker[button + 1]) + 2147483648) % 4294967296 - 2147483648), (((y + self.bounds_pGDUpgradePicker[button + 1 + 1]) + 2147483648) % 4294967296 - 2147483648), self.bounds_pGDUpgradePicker[button + 2 + 1], self.bounds_pGDUpgradePicker[button + 3 + 1], (function() if self.rerolls > 0 then return 0x395d90 else return 0x3e4353 end end)())
            GDSettingsDialog.center(graphics, JR.to_string(self.rerollText) .. " (" .. tostring(self.rerolls + 0) .. ")", (((x + luau_idiv(width, 2)) + 2147483648) % 4294967296 - 2147483648), (((y + self.bounds_pGDUpgradePicker[button + 1 + 1] + luau_idiv(self.bounds_pGDUpgradePicker[button + 3 + 1], 2)) + 2147483648) % 4294967296 - 2147483648))
        end)
        do -- finally
            graphics:setFont(font)
            graphics:setColor(color)
        end
        if not try_ok then error(try_error, 0) end
end

GDUpgradePicker.EMPTY = GDUpgradePicker.new("", "", "", 0, 0, false, false, false)

return GDUpgradePicker

