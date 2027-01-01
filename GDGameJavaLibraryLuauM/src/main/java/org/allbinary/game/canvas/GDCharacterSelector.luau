--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDCharacterSelector = {}
JR.loaded["org.allbinary.game.canvas.GDCharacterSelector"] = GDCharacterSelector

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local System = JR.java_lazy("java.lang.System")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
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

-- CharacterSelector carousel. The selected item is distinct from the currently focused card. 
-- class table GDCharacterSelector is declared before the requires
GDCharacterSelector.__index = GDCharacterSelector
GDCharacterSelector.className = "GDCharacterSelector"
GDCharacterSelector.javaClassName = "org.allbinary.game.canvas.GDCharacterSelector"
Card = {}
    Card.__index = Card
    Card.className = "Card"
    Card.javaClassName = "org.allbinary.game.canvas.GDCharacterSelector$Card"
    GDCharacterSelector.Card = Card

    function Card:_init_fields()
        if self.id == nil then self.id = nil end
        if self.name_f == nil then self.name_f = nil end
        if self.description == nil then self.description = nil end
        if self.animation == nil then self.animation = nil end
        self.stats = java_typed_array("I", java_new_array(0, 3))
        self.images = java_new_array(nil, 0)
        if self.locked == nil then self.locked = false end
        if self.price == nil then self.price = 0 end
    end
    

    function Card._jinit(self, id, name, description, animation)
        Card._init_fields(self)
            self.id = id
            self.name_f = name
            self.description = description
            self.animation = animation
        return self
    end

    function Card.new(...)
        local self = setmetatable({}, Card)
        Card._jinit(self, ...)
        return self
    end


function GDCharacterSelector:_init_fields()
    self.cards_pGDCharacterSelector = ArrayList.new()
    if self.labels_pGDCharacterSelector == nil then self.labels_pGDCharacterSelector = nil end
    if self.bounds_pGDCharacterSelector == nil then self.bounds_pGDCharacterSelector = nil end
    if self.animations_pGDCharacterSelector == nil then self.animations_pGDCharacterSelector = nil end
    if self.focused_f_pGDCharacterSelector == nil then self.focused_f_pGDCharacterSelector = 0 end
    self.selected_f_pGDCharacterSelector = ""
    self.lockedChoice_f_pGDCharacterSelector = ""
    self.selectedFrame_pGDCharacterSelector = -(1)
    self.lockedFrame_pGDCharacterSelector = -(1)
    self.inputFrame_pGDCharacterSelector = -(1)
end


function GDCharacterSelector._jinit(self, labels, bounds, animations)
    GDCharacterSelector._init_fields(self)
        self.labels_pGDCharacterSelector = labels
        self.bounds_pGDCharacterSelector = bounds
        self.animations_pGDCharacterSelector = animations
    return self
end

function GDCharacterSelector.new(...)
    local self = setmetatable({}, GDCharacterSelector)
    GDCharacterSelector._jinit(self, ...)
    return self
end


function GDCharacterSelector:reset()
        self.cards_pGDCharacterSelector:clear()
        self.focused_f_pGDCharacterSelector = 0
        self.selected_f_pGDCharacterSelector = ""
        self.lockedChoice_f_pGDCharacterSelector = ""
        self.selectedFrame_pGDCharacterSelector = -(1)
        self.lockedFrame_pGDCharacterSelector = -(1)
        self.inputFrame_pGDCharacterSelector = -(1)
end


function GDCharacterSelector:find(id)
        do
            local index = 0
            while index < self.cards_pGDCharacterSelector:size() do
            if (id == self.cards_pGDCharacterSelector:get(index).id) then
                return index
            end
            index = index + (1)
            end
        end
        return -(1)
end


-- throws Exception
function GDCharacterSelector:add(state, card)
        for java_i_N67365, frames in JR.each(self.animations_pGDCharacterSelector) do
            if (frames.n or #frames) > 1 and require("allbinary_java").equals(frames[1], card.animation) then
                card.images = java_new_array(nil, (frames.n or #frames) - 1)
                for i = 1, (frames.n or #frames) - 1 do
                    card.images[i - 1 + 1] = state:worldImage(frames[i + 1])[1]
                end
                break
            end
        end
        local index = self:find(card.id)
        if index < 0 then
            self.cards_pGDCharacterSelector:add(card)
        else
            self.cards_pGDCharacterSelector:set(index, card)
        end
end


function GDCharacterSelector:confirm(card, frame)
        if card.locked then
            self.lockedChoice_f_pGDCharacterSelector = card.id
            self.lockedFrame_pGDCharacterSelector = frame
        else
            self.selected_f_pGDCharacterSelector = card.id
            self.selectedFrame_pGDCharacterSelector = frame
        end
end


function GDCharacterSelector:input(state, layer)
        local frame = state:frameIndex()
        if self.inputFrame_pGDCharacterSelector == frame or self.cards_pGDCharacterSelector:isEmpty() or not (layer:isVisible()) then
            return
        end
        self.inputFrame_pGDCharacterSelector = frame
        local hit = state:titleHit(layer, self.bounds_pGDCharacterSelector)
        if hit == 0 or state:justPressed("Left") or state:justPressed("a") then
            self.focused_f_pGDCharacterSelector = luau_irem(((((self.focused_f_pGDCharacterSelector + self.cards_pGDCharacterSelector:size() - 1) + 2147483648) % 4294967296 - 2147483648)), self.cards_pGDCharacterSelector:size())
        elseif hit == 1 or state:justPressed("Right") or state:justPressed("d") then
            self.focused_f_pGDCharacterSelector = luau_irem(((((self.focused_f_pGDCharacterSelector + 1) + 2147483648) % 4294967296 - 2147483648)), self.cards_pGDCharacterSelector:size())
        end
        if hit == 2 or state:justPressed("Return") or state:justPressed("Space") or state:justPressed("NumpadReturn") then
            self:confirm(self.cards_pGDCharacterSelector:get(self.focused_f_pGDCharacterSelector), frame)
        end
end


-- throws Exception
function GDCharacterSelector:process(data, layer, operation)
        local frame = data.state:frameIndex()
        if (("WasItemSelected") == operation) or (("WasLockedItemChosen") == operation) then
            self:input(data.state, layer)
            return (function() if (("WasItemSelected") == operation) then return self.selectedFrame_pGDCharacterSelector == frame else return self.lockedFrame_pGDCharacterSelector == frame end end)()
        end
        local id = data:text(data:p(1))
        if (("AddItem") == operation) then
            self:add(data.state, Card.new(id, data:text(data:p(2)), data:text(data:p(3)), data:text(data:p(4))))
            return true
        end
        local index = self:find(id)
        if index < 0 then
            return false
        end
        local card = self.cards_pGDCharacterSelector:get(index)
        do
            local switch_value = operation
            if switch_value == "SetItemStats" then
                for i = 0, (card.stats.n or #card.stats) - 1 do
                    card.stats[i + 1] = math.max(0, math.min(100, JR.toint(math.floor(data:n((((i + 2) + 2147483648) % 4294967296 - 2147483648)) + 0.5))))
                end
                
            elseif switch_value == "LockItem" then
                card.locked = (string.lower(("yes")) == string.lower(data:p(2))) or (string.lower(("true")) == string.lower(data:p(2)))
                card.price = JR.d2i(data:n(3))
                
            elseif switch_value == "SelectItem" then
                self.selected_f_pGDCharacterSelector = id
                self.focused_f_pGDCharacterSelector = index
                
            elseif switch_value == "FocusItem" then
                self.focused_f_pGDCharacterSelector = index
                
            elseif switch_value == "ChooseItem" then
                self:confirm(card, frame)
                
            elseif switch_value == "IsItemLocked" then
                return card.locked
            else
                return false
            end
        end
        return true
end


function GDCharacterSelector:selected()
        return self.selected_f_pGDCharacterSelector
end


function GDCharacterSelector:lockedChoice()
        return self.lockedChoice_f_pGDCharacterSelector
end


function GDCharacterSelector:focused()
        return (function() if self.cards_pGDCharacterSelector:isEmpty() then return "" else return self.cards_pGDCharacterSelector:get(self.focused_f_pGDCharacterSelector).id end end)()
end


function GDCharacterSelector.button(g, bounds, index, x, y, label)
        local start = (((2 + index * 4) + 2147483648) % 4294967296 - 2147483648)
        local left = (((x + bounds[start + 1]) + 2147483648) % 4294967296 - 2147483648)
        local top = (((y + bounds[start + 1 + 1]) + 2147483648) % 4294967296 - 2147483648)
        local width = bounds[start + 2 + 1]
        local height = bounds[start + 3 + 1]
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0)
        GDSettingsDialog.center(g, label, (((left + luau_idiv(width, 2)) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv(height, 2)) + 2147483648) % 4294967296 - 2147483648))
end


function GDCharacterSelector:paint(g, x, y)
        if self.cards_pGDCharacterSelector:isEmpty() then
            return
        end
        local original = g:getFont()
        local color = g:getColor()
        local try_ok, try_error, try_value = pcall(function()
            local center = (((x + luau_idiv(self.bounds_pGDCharacterSelector[1], 2)) + 2147483648) % 4294967296 - 2147483648)
            GDSettingsDialog.box(g, x, y, self.bounds_pGDCharacterSelector[1], self.bounds_pGDCharacterSelector[2], 0x14263e)
            g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32))
            GDSettingsDialog.center(g, self.labels_pGDCharacterSelector[1], center, (((y + 66) + 2147483648) % 4294967296 - 2147483648))
            for delta = -(1), 1 do
                if ((math.abs(delta) + 2147483648) % 4294967296 - 2147483648) >= self.cards_pGDCharacterSelector:size() then
                    continue
                end
                local card = self.cards_pGDCharacterSelector:get(require("java.lang.Math").floorMod((((self.focused_f_pGDCharacterSelector + delta) + 2147483648) % 4294967296 - 2147483648), self.cards_pGDCharacterSelector:size()))
                local mid = (((center + delta * 258) + 2147483648) % 4294967296 - 2147483648)
                local top = (((JR.add(y + 128, 28 * ((math.abs(delta) + 2147483648) % 4294967296 - 2147483648))) + 2147483648) % 4294967296 - 2147483648)
                local width = (function() if delta == 0 then return 268 else return 190 end end)()
                local height = (function() if delta == 0 then return 362 else return 304 end end)()
                GDSettingsDialog.box(g, (((mid - luau_idiv(width, 2) - 3) + 2147483648) % 4294967296 - 2147483648), (((top - 3) + 2147483648) % 4294967296 - 2147483648), (((width + 6) + 2147483648) % 4294967296 - 2147483648), (((height + 6) + 2147483648) % 4294967296 - 2147483648), (function() if delta == 0 then return 0xe9c064 else return 0x344869 end end)())
                GDSettingsDialog.box(g, (((mid - luau_idiv(width, 2)) + 2147483648) % 4294967296 - 2147483648), top, width, height, 0x223957)
                if (card.images.n or #card.images) > 0 then
                    local image = card.images[((((luau_irem((luau_ldiv(require("java.lang.System").currentTimeMillis(), 120)), (card.images.n or #card.images)))) + 2147483648) % 4294967296 - 2147483648) + 1]
                    local size = (function() if delta == 0 then return 128 else return 92 end end)()
                    local imageWidth = image:getSource():getWidth()
                    local imageHeight = image:getSource():getHeight()
                    local largest = math.max(1, math.max(imageWidth, imageHeight))
                    local w = luau_idiv(luau_imul(imageWidth, size), largest)
                    local h = luau_idiv(luau_imul(imageHeight, size), largest)
                    image:draw(g, (((mid - luau_idiv(w, 2)) + 2147483648) % 4294967296 - 2147483648), (((top + 20 + luau_idiv(((((size - h) + 2147483648) % 4294967296 - 2147483648)), 2)) + 2147483648) % 4294967296 - 2147483648), 0, w, h)
                end
                g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21))
                GDSettingsDialog.center(g, card.name_f, mid, (((top + height - 176) + 2147483648) % 4294967296 - 2147483648))
                g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15))
                GDSettingsDialog.center(g, card.description, mid, (((top + height - 148) + 2147483648) % 4294967296 - 2147483648))
                for i = 0, (card.stats.n or #card.stats) - 1 do
                    local row = (((top + height - 112 + 27 * i) + 2147483648) % 4294967296 - 2147483648)
                    local start = (((mid - luau_idiv(width, 2) + 82) + 2147483648) % 4294967296 - 2147483648)
                    GDSettingsDialog.center(g, self.labels_pGDCharacterSelector[i + 1 + 1], (((mid - luau_idiv(width, 2) + 44) + 2147483648) % 4294967296 - 2147483648), row)
                    GDSettingsDialog.box(g, start, (((row - 5) + 2147483648) % 4294967296 - 2147483648), (((width - 100) + 2147483648) % 4294967296 - 2147483648), 10, 0x14263e)
                    GDSettingsDialog.box(g, start, (((row - 5) + 2147483648) % 4294967296 - 2147483648), luau_idiv(luau_imul((width - 100), card.stats[i + 1]), 100), 10, 0x50d6bc)
                end
                if card.locked or (self.selected_f_pGDCharacterSelector == card.id) then
                    GDSettingsDialog.center(g, (function() if card.locked then return JR.to_string(self.labels_pGDCharacterSelector[7]) .. " " .. tostring(card.price + 0) else return self.labels_pGDCharacterSelector[6] end end)(), mid, (((top + height - 24) + 2147483648) % 4294967296 - 2147483648))
                end
            end
            g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23))
            GDCharacterSelector.button(g, self.bounds_pGDCharacterSelector, 0, x, y, "<")
            GDCharacterSelector.button(g, self.bounds_pGDCharacterSelector, 1, x, y, ">")
            GDCharacterSelector.button(g, self.bounds_pGDCharacterSelector, 2, x, y, (function() if self.cards_pGDCharacterSelector:get(self.focused_f_pGDCharacterSelector).locked then return self.labels_pGDCharacterSelector[7] else return self.labels_pGDCharacterSelector[5] end end)())
        end)
        do -- finally
            g:setFont(original)
            g:setColor(color)
        end
        if not try_ok then error(try_error, 0) end
end

GDCharacterSelector.EMPTY = GDCharacterSelector.new(java_new_array(nil, 0), java_typed_array("I", java_new_array(0, 0)), java_new_array(nil, 0))

return GDCharacterSelector

