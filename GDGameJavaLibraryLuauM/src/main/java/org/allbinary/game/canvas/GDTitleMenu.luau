--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDTitleMenu = {}
JR.loaded["org.allbinary.game.canvas.GDTitleMenu"] = GDTitleMenu

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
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

-- Selection and hit areas for a sprite-backed GDevelop title menu. 
-- class table GDTitleMenu is declared before the requires
GDTitleMenu.__index = GDTitleMenu
GDTitleMenu.className = "GDTitleMenu"
GDTitleMenu.javaClassName = "org.allbinary.game.canvas.GDTitleMenu"

function GDTitleMenu:_init_fields()
    if self.horizontal_pGDTitleMenu == nil then self.horizontal_pGDTitleMenu = false end
    if self.keyboard_pGDTitleMenu == nil then self.keyboard_pGDTitleMenu = false end
    if self.names_pGDTitleMenu == nil then self.names_pGDTitleMenu = nil end
    if self.disabled_pGDTitleMenu == nil then self.disabled_pGDTitleMenu = nil end
    if self.bounds_pGDTitleMenu == nil then self.bounds_pGDTitleMenu = nil end
    if self.selected_pGDTitleMenu == nil then self.selected_pGDTitleMenu = 0 end
    self.clicked_f_pGDTitleMenu = ""
    self.lastFrame_pGDTitleMenu = -(1)
    if self.focused_pGDTitleMenu == nil then self.focused_pGDTitleMenu = false end
    if self.initialized_pGDTitleMenu == nil then self.initialized_pGDTitleMenu = false end
    if self.initialVisibility_pGDTitleMenu == nil then self.initialVisibility_pGDTitleMenu = false end
end


function GDTitleMenu._jinit(self, horizontal, keyboard, names, bounds)
    GDTitleMenu._init_fields(self)
        self.horizontal_pGDTitleMenu = horizontal
        self.keyboard_pGDTitleMenu = keyboard
        self.names_pGDTitleMenu = names
        self.disabled_pGDTitleMenu = java_new_array(false, (names.n or #names))
        self.bounds_pGDTitleMenu = bounds
    return self
end

function GDTitleMenu.new(...)
    local self = setmetatable({}, GDTitleMenu)
    GDTitleMenu._jinit(self, ...)
    return self
end


function GDTitleMenu:clicked()
        return self.clicked_f_pGDTitleMenu
end


function GDTitleMenu:move(step)
        for i = 0, (self.names_pGDTitleMenu.n or #self.names_pGDTitleMenu) - 1 do
            self.selected_pGDTitleMenu = luau_irem(((((self.selected_pGDTitleMenu + step + (self.names_pGDTitleMenu.n or #self.names_pGDTitleMenu)) + 2147483648) % 4294967296 - 2147483648)), (self.names_pGDTitleMenu.n or #self.names_pGDTitleMenu))
            if not (self.disabled_pGDTitleMenu[self.selected_pGDTitleMenu + 1]) then
                break
            end
        end
end


function GDTitleMenu:enable(name, enabled)
        for i = 0, (self.names_pGDTitleMenu.n or #self.names_pGDTitleMenu) - 1 do
            if require("allbinary_java").equals(self.names_pGDTitleMenu[i + 1], name) then
                self.disabled_pGDTitleMenu[i + 1] = not (enabled)
                if not (enabled) and self.selected_pGDTitleMenu == i then
                    self:move(1)
                end
            end
        end
end


function GDTitleMenu:show(layer, visible)
        if not (self.initialized_pGDTitleMenu) then
            self.initialVisibility_pGDTitleMenu = visible
            self.initialized_pGDTitleMenu = true
        end
        layer:setVisible(visible)
        self.clicked_f_pGDTitleMenu = ""
        self.focused_pGDTitleMenu = false
        self.selected_pGDTitleMenu = 0
        if (self.disabled_pGDTitleMenu.n or #self.disabled_pGDTitleMenu) > 0 and self.disabled_pGDTitleMenu[1] then
            self:move(1)
        end
end


function GDTitleMenu:reset(layer)
        self.lastFrame_pGDTitleMenu = -(1)
        for i = 0, (self.disabled_pGDTitleMenu.n or #self.disabled_pGDTitleMenu) - 1 do
            self.disabled_pGDTitleMenu[i + 1] = false
        end
        self:show(layer, self.initialVisibility_pGDTitleMenu)
end


function GDTitleMenu:input(state, layer)
        if not (layer:isVisible()) or (self.names_pGDTitleMenu.n or #self.names_pGDTitleMenu) == 0 then
            return false
        end
        if self.lastFrame_pGDTitleMenu == state:frameIndex() then
            return not ((#self.clicked_f_pGDTitleMenu == 0))
        end
        self.lastFrame_pGDTitleMenu = state:frameIndex()
        self.clicked_f_pGDTitleMenu = ""
        local hit = state:titleHit(layer, self.bounds_pGDTitleMenu)
        if hit >= 0 and not (self.disabled_pGDTitleMenu[hit + 1]) then
            self.selected_pGDTitleMenu = hit
            self.focused_pGDTitleMenu = true
            self.clicked_f_pGDTitleMenu = self.names_pGDTitleMenu[hit + 1]
        elseif self.keyboard_pGDTitleMenu then
            local next = state:justPressed((function() if self.horizontal_pGDTitleMenu then return "Right" else return "Down" end end)()) or state:justPressed((function() if self.horizontal_pGDTitleMenu then return "d" else return "s" end end)())
            local previous = state:justPressed((function() if self.horizontal_pGDTitleMenu then return "Left" else return "Up" end end)()) or state:justPressed((function() if self.horizontal_pGDTitleMenu then return "a" else return "w" end end)())
            if next or previous then
                self:move((function() if next then return 1 else return -(1) end end)())
                self.focused_pGDTitleMenu = true
            end
            if not (self.disabled_pGDTitleMenu[self.selected_pGDTitleMenu + 1]) and (state:justPressed("Return") or state:justPressed("Space")) then
                self.clicked_f_pGDTitleMenu = self.names_pGDTitleMenu[self.selected_pGDTitleMenu + 1]
            end
        end
        return not ((#self.clicked_f_pGDTitleMenu == 0))
end


function GDTitleMenu:paint(graphics, x, y)
        for i = 0, (self.names_pGDTitleMenu.n or #self.names_pGDTitleMenu) - 1 do
            local index = (((2 + 4 * i) + 2147483648) % 4294967296 - 2147483648)
            local left = (((x + self.bounds_pGDTitleMenu[index + 1]) + 2147483648) % 4294967296 - 2147483648)
            local top = (((y + self.bounds_pGDTitleMenu[index + 1 + 1]) + 2147483648) % 4294967296 - 2147483648)
            local width = self.bounds_pGDTitleMenu[index + 2 + 1]
            local height = self.bounds_pGDTitleMenu[index + 3 + 1]
            if self.disabled_pGDTitleMenu[i + 1] then
                graphics:setColor(0x393939)
                for row = 0, height - 1, 3 do
                    graphics:fillRect(left, (((top + row) + 2147483648) % 4294967296 - 2147483648), width, 1)
                end
            elseif self.focused_pGDTitleMenu and i == self.selected_pGDTitleMenu then
                graphics:setColor(0xffffff)
                graphics:drawRect((((left - 2) + 2147483648) % 4294967296 - 2147483648), (((top - 2) + 2147483648) % 4294967296 - 2147483648), (((width + 3) + 2147483648) % 4294967296 - 2147483648), (((height + 3) + 2147483648) % 4294967296 - 2147483648))
            end
        end
end

GDTitleMenu.EMPTY = GDTitleMenu.new(false, false, java_new_array(nil, 0), java_typed_array("I", java_new_array(0, 0)))

return GDTitleMenu

