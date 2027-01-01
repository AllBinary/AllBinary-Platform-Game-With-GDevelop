--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDWeaponHud = {}
JR.loaded["org.allbinary.game.canvas.GDWeaponHud"] = GDWeaponHud

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Math = JR.java_lazy("java.lang.Math")
local ArrayList = java_lazy("java.util.ArrayList")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDSettingsDialog = java_lazy("org.allbinary.game.canvas.GDSettingsDialog")
local Slot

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

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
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

-- Local weapon HUD. The firing behavior remains the source of ammunition counts. 
-- class table GDWeaponHud is declared before the requires
GDWeaponHud.__index = GDWeaponHud
GDWeaponHud.className = "GDWeaponHud"
GDWeaponHud.javaClassName = "org.allbinary.game.canvas.GDWeaponHud"
Slot = {}
    Slot.__index = Slot
    Slot.className = "Slot"
    Slot.javaClassName = "org.allbinary.game.canvas.GDWeaponHud$Slot"
    GDWeaponHud.Slot = Slot

    function Slot:_init_fields()
        self.name_f = ""
        if self.magazine == nil then self.magazine = 0 end
        if self.capacity == nil then self.capacity = 0 end
        if self.reserve == nil then self.reserve = 0 end
        if self.locked == nil then self.locked = false end
    end

    function Slot._jinit(self)
        Slot._init_fields(self)
        return self
    end

    function Slot.new()
        return Slot._jinit(setmetatable({}, Slot))
    end


function GDWeaponHud:_init_fields()
    self.slots_pGDWeaponHud = ArrayList.new()
    if self.hotkeys_pGDWeaponHud == nil then self.hotkeys_pGDWeaponHud = false end
    if self.width_pGDWeaponHud == nil then self.width_pGDWeaponHud = 0 end
    if self.height_pGDWeaponHud == nil then self.height_pGDWeaponHud = 0 end
    self.bounds_pGDWeaponHud = java_typed_array("I", java_new_array(0, 2))
    if self.selected_f_pGDWeaponHud == nil then self.selected_f_pGDWeaponHud = 0 end
    self.changedFrame_pGDWeaponHud = -(1)
    self.lastInput_pGDWeaponHud = -(1)
    if self.flashUntil_pGDWeaponHud == nil then self.flashUntil_pGDWeaponHud = 0 end
    if self.flashColor_pGDWeaponHud == nil then self.flashColor_pGDWeaponHud = 0 end
    if self.remaining_pGDWeaponHud == nil then self.remaining_pGDWeaponHud = 0.0 end
    if self.duration_pGDWeaponHud == nil then self.duration_pGDWeaponHud = 0.0 end
end


function GDWeaponHud._jinit(self, width, height, hotkeys)
    GDWeaponHud._init_fields(self)
        self.width_pGDWeaponHud = width
        self.height_pGDWeaponHud = height
        self.hotkeys_pGDWeaponHud = hotkeys
    return self
end

function GDWeaponHud.new(...)
    local self = setmetatable({}, GDWeaponHud)
    GDWeaponHud._jinit(self, ...)
    return self
end


function GDWeaponHud:setSlot(index, name, magazine, capacity, reserve, locked)
        if index < 1 or index > 64 then
            return
        end
        while self.slots_pGDWeaponHud:size() < index do
            self.slots_pGDWeaponHud:add(Slot.new())
        end
        local slot = self.slots_pGDWeaponHud:get((((index - 1) + 2147483648) % 4294967296 - 2147483648))
        slot.name_f = name
        slot.locked = locked
        GDWeaponHud.ammo(slot, magazine, capacity, reserve)
        if self.selected_f_pGDWeaponHud == 0 and not (locked) then
            self.selected_f_pGDWeaponHud = index
        end
        self.bounds_pGDWeaponHud = java_typed_array("I", java_new_array(0, (((2 + self.slots_pGDWeaponHud:size() * 4) + 2147483648) % 4294967296 - 2147483648)))
        local step = luau_idiv(self.width_pGDWeaponHud, self.slots_pGDWeaponHud:size())
        do
            local i = 0
            while i < self.slots_pGDWeaponHud:size() do
            local at = (((2 + 4 * i) + 2147483648) % 4294967296 - 2147483648)
            self.bounds_pGDWeaponHud[at + 1] = luau_imul(step, i)
            self.bounds_pGDWeaponHud[at + 1 + 1] = luau_idiv((((self.height_pGDWeaponHud * 2) + 2147483648) % 4294967296 - 2147483648), 3)
            self.bounds_pGDWeaponHud[at + 2 + 1] = (((step - 2) + 2147483648) % 4294967296 - 2147483648)
            self.bounds_pGDWeaponHud[at + 3 + 1] = luau_idiv(self.height_pGDWeaponHud, 3)
            i = i + (1)
            end
        end
end


function GDWeaponHud.ammo(slot, magazine, capacity, reserve)
        slot.capacity = math.max(1, capacity)
        slot.magazine = math.min(slot.capacity, magazine)
        slot.reserve = reserve
end


function GDWeaponHud:select(index, frame)
        if index < 1 or index > self.slots_pGDWeaponHud:size() or self.selected_f_pGDWeaponHud == index or self.slots_pGDWeaponHud:get((((index - 1) + 2147483648) % 4294967296 - 2147483648)).locked then
            return
        end
        self.selected_f_pGDWeaponHud = index
        self.changedFrame_pGDWeaponHud = frame
end


function GDWeaponHud:selected()
        return self.selected_f_pGDWeaponHud
end


function GDWeaponHud:changed(state, layer)
        local frame = state:frameIndex()
        if self.lastInput_pGDWeaponHud ~= frame and state:layerVisible(layer.gdObject.gdLayerName) then
            self.lastInput_pGDWeaponHud = frame
            local hit = state:titleHit(layer, self.bounds_pGDWeaponHud)
            if hit >= 0 then
                self:select((((hit + 1) + 2147483648) % 4294967296 - 2147483648), frame)
            elseif self.hotkeys_pGDWeaponHud then
                if state:justPressed("q") and not (self.slots_pGDWeaponHud:isEmpty()) then
                    self:select((((luau_irem(self.selected_f_pGDWeaponHud, self.slots_pGDWeaponHud:size()) + 1) + 2147483648) % 4294967296 - 2147483648), frame)
                end
                do
                    local i = 1
                    while i <= self.slots_pGDWeaponHud:size() do
                    if state:justPressed("Num" .. tostring(i + 0)) then
                        self:select(i, frame)
                    end
                    i = i + (1)
                    end
                end
            end
        end
        return self.changedFrame_pGDWeaponHud == frame
end


function GDWeaponHud:ammo(magazine, capacity, reserve)
        if self.selected_f_pGDWeaponHud > 0 then
            GDWeaponHud.ammo(self.slots_pGDWeaponHud:get((((self.selected_f_pGDWeaponHud - 1) + 2147483648) % 4294967296 - 2147483648)), magazine, capacity, reserve)
        end
end


function GDWeaponHud:reload(remaining, duration)
        self.remaining_pGDWeaponHud = math.max(0, remaining)
        self.duration_pGDWeaponHud = math.max(0, duration)
end


function GDWeaponHud:flash(now, empty)
        self.flashUntil_pGDWeaponHud = now + GDWeaponHud.FLASH_MILLIS
        self.flashColor_pGDWeaponHud = (function() if empty then return GDWeaponHud.LOW else return GDWeaponHud.TEXT end end)()
end


function GDWeaponHud:paint(graphics, x, y, now)
        if self.selected_f_pGDWeaponHud == 0 then
            return
        end
        local slot = self.slots_pGDWeaponHud:get((((self.selected_f_pGDWeaponHud - 1) + 2147483648) % 4294967296 - 2147483648))
        local color = graphics:getColor()
        local accent = (function() if now < self.flashUntil_pGDWeaponHud then return self.flashColor_pGDWeaponHud else return (function() if slot.magazine >= 0 and (((slot.magazine * 4) + 2147483648) % 4294967296 - 2147483648) <= slot.capacity then return GDWeaponHud.LOW else return GDWeaponHud.ACTIVE end end)() end end)()
        GDSettingsDialog.box(graphics, x, y, self.width_pGDWeaponHud, self.height_pGDWeaponHud, GDWeaponHud.PANEL)
        local label = (function() if slot.magazine < 0 then return "Unlimited" else return tostring(slot.magazine + 0) .. " / " .. JR.to_string(((function() if slot.reserve < 0 then return "Unlimited" else return slot.reserve end end)())) end end)()
        GDSettingsDialog.text(graphics, slot.name_f, (((x + 8) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv(self.height_pGDWeaponHud, 6)) + 2147483648) % 4294967296 - 2147483648), GDWeaponHud.TEXT)
        GDSettingsDialog.text(graphics, label, (((x + 8) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv((((self.height_pGDWeaponHud * 2) + 2147483648) % 4294967296 - 2147483648), 5)) + 2147483648) % 4294967296 - 2147483648), accent)
        local fill = (function() if self.remaining_pGDWeaponHud > 0.0 and self.duration_pGDWeaponHud > 0.0 then return math.max(0, 1.0 - self.remaining_pGDWeaponHud / self.duration_pGDWeaponHud) else return (function() if slot.magazine < 0 then return 1 else return (slot.magazine + 0.0) / (slot.capacity + 0.0) end end)() end end)()
        graphics:setColor(JR.bor((0xff000000 - 0x100000000), accent))
        graphics:fillRect((((x + 8) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv((((self.height_pGDWeaponHud * 11) + 2147483648) % 4294967296 - 2147483648), 20)) + 2147483648) % 4294967296 - 2147483648), JR.d2i(((((((self.width_pGDWeaponHud - 16) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * fill)), 4)
        do
            local i = 0
            while i < self.slots_pGDWeaponHud:size() do
            local at = (((2 + 4 * i) + 2147483648) % 4294967296 - 2147483648)
            local left = (((x + self.bounds_pGDWeaponHud[at + 1]) + 2147483648) % 4294967296 - 2147483648)
            local top = (((y + self.bounds_pGDWeaponHud[at + 1 + 1]) + 2147483648) % 4294967296 - 2147483648)
            local w = self.bounds_pGDWeaponHud[at + 2 + 1]
            local h = self.bounds_pGDWeaponHud[at + 3 + 1]
            GDSettingsDialog.box(graphics, left, top, w, h, (function() if self.selected_f_pGDWeaponHud == i + 1 then return accent else return GDWeaponHud.DISABLED end end)())
            GDSettingsDialog.text(graphics, (function() if self.slots_pGDWeaponHud:get(i).locked then return "-" else return tostring(i + 1) end end)(), (((left + luau_idiv(w, 2) - 4) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv(h, 2)) + 2147483648) % 4294967296 - 2147483648), (function() if self.selected_f_pGDWeaponHud == i + 1 then return GDWeaponHud.PANEL else return GDWeaponHud.TEXT end end)())
            i = i + (1)
            end
        end
        graphics:setColor(color)
end

GDWeaponHud.EMPTY = GDWeaponHud.new(0, 0, false)
GDWeaponHud.PANEL = 0x142231
GDWeaponHud.TEXT = 0xf3f6ff
GDWeaponHud.ACTIVE = 0x52dcff
GDWeaponHud.LOW = 0xff9455
GDWeaponHud.DISABLED = 0x405063
GDWeaponHud.FLASH_MILLIS = 120

return GDWeaponHud

