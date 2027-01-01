-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDUpgradePicker = {}
package.loaded["org.allbinary.game.canvas.GDUpgradePicker"] = GDUpgradePicker

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

local ArrayList = java_lazy("java.util.ArrayList")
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

local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_fmax(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / a < 0 then return b end return a end
    if a >= b then return a end
    return b
end

local function java_fmin(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / b < 0 then return b end return a end
    if a <= b then return a end
    return b
end

-- Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
-- class table GDUpgradePicker is declared before the requires
GDUpgradePicker.__index = GDUpgradePicker
GDUpgradePicker.className = "GDUpgradePicker"
GDUpgradePicker.javaClassName = "org.allbinary.game.canvas.GDUpgradePicker"
local Card = {}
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
        return rawequal(self.rerollFrame_pGDUpgradePicker, frame)
end


function GDUpgradePicker:wasPicked(frame)
        return rawequal(self.pickedFrame_pGDUpgradePicker, frame)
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
        local length = (((2 + 4 * (count + 1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if rawequal((self.bounds_pGDUpgradePicker.n or #self.bounds_pGDUpgradePicker), length) and rawequal(self.bounds_pGDUpgradePicker[1], width) and rawequal(self.bounds_pGDUpgradePicker[2], height) then
            return
        end
        self.bounds_pGDUpgradePicker = java_typed_array("I", java_new_array(0, length))
        self.bounds_pGDUpgradePicker[1] = width
        self.bounds_pGDUpgradePicker[2] = height
        local gap = math.min(self.spacing_pGDUpgradePicker, java_idiv(width, ((((3 * (count + 1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))))
        local cardWidth = java_idiv(((((width - (count + 1) * gap) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.max(1, count))
        for i = 0, count - 1 do
            local start = (((2 + 4 * i) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.bounds_pGDUpgradePicker[start + 1] = (((gap + i * (cardWidth + gap)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.bounds_pGDUpgradePicker[start + 1 + 1] = java_idiv(height, 5)
            self.bounds_pGDUpgradePicker[start + 2 + 1] = cardWidth
            self.bounds_pGDUpgradePicker[start + 3 + 1] = java_idiv((((height * 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 5)
        end
        self.bounds_pGDUpgradePicker[length - 4 + 1] = java_idiv(width, 3)
        self.bounds_pGDUpgradePicker[length - 3 + 1] = java_idiv((((height * 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 6)
        self.bounds_pGDUpgradePicker[length - 2 + 1] = java_idiv(width, 3)
        self.bounds_pGDUpgradePicker[length - 1 + 1] = java_idiv(height, 8)
end


function GDUpgradePicker:input(state, layer)
        local frame = state:frameIndex()
        if not (self.opened_pGDUpgradePicker) or rawequal(self.lastFrame_pGDUpgradePicker, frame) or self.cards_pGDUpgradePicker:isEmpty() or not (layer:isVisible()) then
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
            for i = 0, math.min(4, count) - 1 do
                if state:justPressed("Num" .. require("allbinary_java").to_string((i + 1))) then
                    selection = i
                    break
                end
            end
        end
        if self.rerolls > 0 and (rawequal(hit, count) or (selection < 0 and state:justPressed("r"))) then
            self.rerolls = (((self.rerolls - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.rerollFrame_pGDUpgradePicker = frame
            return
        end
        if selection < 0 then
            if state:justPressed("Right") or state:justPressed("d") then
                self.focused_pGDUpgradePicker = java_irem(((((self.focused_pGDUpgradePicker + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), count)
            elseif state:justPressed("Left") or state:justPressed("a") then
                self.focused_pGDUpgradePicker = java_irem(((((self.focused_pGDUpgradePicker + count - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), count)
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
            while end_ > (((start + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and font:stringWidth(string.sub(text, (start) + 1, end_)) > width do
                end_ = (((end_ - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            if end_ < #text then
                local space = text:lastIndexOf(" ", end_)
                if space > start then
                    end_ = space
                end
            end
            GDSettingsDialog.center(graphics, string.sub(text, (start) + 1, end_), center, (((y + row * font:getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            start = end_
            while start < #text and rawequal(string.sub(text, (start) + 1, (start) + 1), " ") do
                start = (((start + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            row = (((row + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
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
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, math.max(12, java_idiv(height, 16))))
            GDSettingsDialog.center(graphics, self.title, (((x + java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + java_idiv(height, 15)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local regular = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, math.max(10, java_idiv(height, 30)))
            graphics:setFont(regular)
            GDSettingsDialog.center(graphics, self.subtitle, (((x + java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + java_idiv(height, 7)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            for i = 0, self.cards_pGDUpgradePicker:size() - 1 do
                local card = self.cards_pGDUpgradePicker:get(i)
                local offset = (((2 + 4 * i) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local left = (((x + self.bounds_pGDUpgradePicker[offset + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local top = (((y + self.bounds_pGDUpgradePicker[offset + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local w = self.bounds_pGDUpgradePicker[offset + 2 + 1]
                local h = self.bounds_pGDUpgradePicker[offset + 3 + 1]
                local center = (((left + java_idiv(w, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(graphics, left, top, w, h, (function() if rawequal(i, self.focused_pGDUpgradePicker) then return 0xffffff else return card:color() end end)())
                GDSettingsDialog.box(graphics, (((left + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((w - 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((h - 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (function() if rawequal(i, self.focused_pGDUpgradePicker) then return 0x394575 else return 0x283253 end end)())
                GDSettingsDialog.text(graphics, require("allbinary_java").to_string((i + 1)) .. "  " .. require("allbinary_java").to_string(card.rarity), (((left + 14) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + java_idiv(h, 10)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), card:color())
                GDSettingsDialog.center(graphics, card.badge, center, (((top + java_idiv(h, 4)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, math.max(11, math.min(java_idiv(w, 10), java_idiv(h, 13)))))
                GDSettingsDialog.center(graphics, card.title, center, (((top + java_idiv((((h * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 5)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                graphics:setFont(regular)
                GDUpgradePicker.description(graphics, card.description_f, center, (((top + java_idiv((((h * 11) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 20)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((w - 26) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                GDSettingsDialog.center(graphics, card.stat, center, (((top + java_idiv((((h * 7) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 8)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
            local button = (self.bounds_pGDUpgradePicker.n or #self.bounds_pGDUpgradePicker) - 4
            GDSettingsDialog.box(graphics, (((x + self.bounds_pGDUpgradePicker[button + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.bounds_pGDUpgradePicker[button + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDUpgradePicker[button + 2 + 1], self.bounds_pGDUpgradePicker[button + 3 + 1], (function() if self.rerolls > 0 then return 0x395d90 else return 0x3e4353 end end)())
            GDSettingsDialog.center(graphics, require("allbinary_java").to_string(self.rerollText) .. " (" .. require("allbinary_java").to_string(self.rerolls) .. ")", (((x + java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.bounds_pGDUpgradePicker[button + 1 + 1] + java_idiv(self.bounds_pGDUpgradePicker[button + 3 + 1], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end)
        do -- finally
            graphics:setFont(font)
            graphics:setColor(color)
        end
        if not try_ok then error(try_error, 0) end
end

GDUpgradePicker.EMPTY = GDUpgradePicker.new("", "", "", 0, 0, false, false, false)

return GDUpgradePicker

