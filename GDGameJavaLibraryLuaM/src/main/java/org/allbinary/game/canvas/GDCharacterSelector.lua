-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDCharacterSelector = {}
package.loaded["org.allbinary.game.canvas.GDCharacterSelector"] = GDCharacterSelector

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
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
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

local function java_round_i(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    return (value // 1) | 0
end

local function java_round_l(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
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

-- CharacterSelector carousel. The selected item is distinct from the currently focused card. 
-- class table GDCharacterSelector is declared before the requires
GDCharacterSelector.__index = GDCharacterSelector
GDCharacterSelector.className = "GDCharacterSelector"
GDCharacterSelector.javaClassName = "org.allbinary.game.canvas.GDCharacterSelector"
local Card = {}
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
        for index = 0, self.cards_pGDCharacterSelector:size() - 1 do
            if (id == self.cards_pGDCharacterSelector:get(index).id) then
                return index
            end
        end
        return -(1)
end


-- throws Exception
function GDCharacterSelector:add(state, card)
        for java_i_N67365, frames in require("allbinary_java").each(self.animations_pGDCharacterSelector) do
            if (frames.n or #frames) > 1 and (frames[1] == card.animation) then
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
        if rawequal(self.inputFrame_pGDCharacterSelector, frame) or self.cards_pGDCharacterSelector:isEmpty() or not (layer:isVisible()) then
            return
        end
        self.inputFrame_pGDCharacterSelector = frame
        local hit = state:titleHit(layer, self.bounds_pGDCharacterSelector)
        if rawequal(hit, 0) or state:justPressed("Left") or state:justPressed("a") then
            self.focused_f_pGDCharacterSelector = java_irem(((((self.focused_f_pGDCharacterSelector + self.cards_pGDCharacterSelector:size() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), self.cards_pGDCharacterSelector:size())
        elseif rawequal(hit, 1) or state:justPressed("Right") or state:justPressed("d") then
            self.focused_f_pGDCharacterSelector = java_irem(((((self.focused_f_pGDCharacterSelector + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), self.cards_pGDCharacterSelector:size())
        end
        if rawequal(hit, 2) or state:justPressed("Return") or state:justPressed("Space") or state:justPressed("NumpadReturn") then
            self:confirm(self.cards_pGDCharacterSelector:get(self.focused_f_pGDCharacterSelector), frame)
        end
end


-- throws Exception
function GDCharacterSelector:process(data, layer, operation)
        local frame = data.state:frameIndex()
        if (("WasItemSelected") == operation) or (("WasLockedItemChosen") == operation) then
            self:input(data.state, layer)
            return (function() if (("WasItemSelected") == operation) then return rawequal(self.selectedFrame_pGDCharacterSelector, frame) else return rawequal(self.lockedFrame_pGDCharacterSelector, frame) end end)()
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
                    card.stats[i + 1] = math.max(0, math.min(100, (((java_round_l(data:n((((i + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                end
                
            elseif switch_value == "LockItem" then
                card.locked = (string.lower(("yes")) == string.lower(data:p(2))) or (string.lower(("true")) == string.lower(data:p(2)))
                card.price = java_int(data:n(3))
                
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
            ::switch_N69740::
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
        local start = (((2 + index * 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local left = (((x + bounds[start + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local top = (((y + bounds[start + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local width = bounds[start + 2 + 1]
        local height = bounds[start + 3 + 1]
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0)
        GDSettingsDialog.center(g, label, (((left + java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + java_idiv(height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end


function GDCharacterSelector:paint(g, x, y)
        if self.cards_pGDCharacterSelector:isEmpty() then
            return
        end
        local original = g:getFont()
        local color = g:getColor()
        local try_ok, try_error, try_value = pcall(function()
            local center = (((x + java_idiv(self.bounds_pGDCharacterSelector[1], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box(g, x, y, self.bounds_pGDCharacterSelector[1], self.bounds_pGDCharacterSelector[2], 0x14263e)
            g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32))
            GDSettingsDialog.center(g, self.labels_pGDCharacterSelector[1], center, (((y + 66) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            for delta = -(1), 1 do
                do
                if (((math.abs(delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= self.cards_pGDCharacterSelector:size() then
                    goto continue_N71862
                end
                local card = self.cards_pGDCharacterSelector:get(require("java.lang.Math").floorMod((((self.focused_f_pGDCharacterSelector + delta) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.cards_pGDCharacterSelector:size()))
                local mid = (((center + delta * 258) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local top = (((y + 128 + 28 * (((math.abs(delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local width = (function() if rawequal(delta, 0) then return 268 else return 190 end end)()
                local height = (function() if rawequal(delta, 0) then return 362 else return 304 end end)()
                GDSettingsDialog.box(g, (((mid - java_idiv(width, 2) - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width + 6, height + 6, (function() if rawequal(delta, 0) then return 0xe9c064 else return 0x344869 end end)())
                GDSettingsDialog.box(g, (((mid - java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), top, width, height, 0x223957)
                if (card.images.n or #card.images) > 0 then
                    local image = card.images[java_int((java_rem((java_div(require("java.lang.System").currentTimeMillis(), 120)), (card.images.n or #card.images)))) + 1]
                    local size = (function() if rawequal(delta, 0) then return 128 else return 92 end end)()
                    local imageWidth = image:getSource():getWidth()
                    local imageHeight = image:getSource():getHeight()
                    local largest = math.max(1, math.max(imageWidth, imageHeight))
                    local w = java_idiv((((imageWidth * size) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), largest)
                    local h = java_idiv((((imageHeight * size) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), largest)
                    image:draw(g, (((mid - java_idiv(w, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + 20 + java_idiv(((((size - h) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, w, h)
                end
                g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21))
                GDSettingsDialog.center(g, card.name_f, mid, (((top + height - 176) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15))
                GDSettingsDialog.center(g, card.description, mid, (((top + height - 148) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                for i = 0, (card.stats.n or #card.stats) - 1 do
                    local row = (((top + height - 112 + 27 * i) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local start = (((mid - java_idiv(width, 2) + 82) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    GDSettingsDialog.center(g, self.labels_pGDCharacterSelector[i + 1 + 1], (((mid - java_idiv(width, 2) + 44) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), row)
                    GDSettingsDialog.box(g, start, (((row - 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width - 100, 10, 0x14263e)
                    GDSettingsDialog.box(g, start, (((row - 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_idiv(((((width - 100) * card.stats[i + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 100), 10, 0x50d6bc)
                end
                if card.locked or (self.selected_f_pGDCharacterSelector == card.id) then
                    GDSettingsDialog.center(g, (function() if card.locked then return require("allbinary_java").to_string(self.labels_pGDCharacterSelector[7]) .. " " .. require("allbinary_java").to_string(card.price) else return self.labels_pGDCharacterSelector[6] end end)(), mid, (((top + height - 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                end
                end
                ::continue_N71862::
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

