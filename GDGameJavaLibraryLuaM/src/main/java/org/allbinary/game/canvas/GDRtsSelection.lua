-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDRtsSelection = {}
package.loaded["org.allbinary.game.canvas.GDRtsSelection"] = GDRtsSelection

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
local HashSet = java_lazy("java.util.HashSet")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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
        local box = not rawequal(left, right) and not rawequal(top, bottom)
        if pressed and box then
            painter:control():rectangle(left, top, right, bottom, color)
        end
        self.preview_pGDRtsSelection:clear()
        for java_i_N67029, unit in require("allbinary_java").each(units) do
            do
            if unit:isDestroyed() then
                self.selected_pGDRtsSelection:remove(unit)
                goto continue_N67029
            end
            local anyType = unit.gdObject
            local centerX = (((anyType:CenterX() - unit:spriteOriginX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local centerY = (((anyType:CenterY() - unit:spriteOriginY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local contains = (function() if box then return centerX >= left and centerX <= right and centerY >= top and centerY <= bottom else return unit:pathContains(x, y) end end)()
            if contains then
                self.preview_pGDRtsSelection:add(unit)
            end
            end
            ::continue_N67029::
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

