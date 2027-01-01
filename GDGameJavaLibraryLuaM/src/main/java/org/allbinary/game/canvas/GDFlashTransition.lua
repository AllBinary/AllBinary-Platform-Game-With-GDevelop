-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDFlashTransition = {}
package.loaded["org.allbinary.game.canvas.GDFlashTransition"] = GDFlashTransition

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

local Arrays = java_lazy("java.util.Arrays")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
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

-- The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
-- class table GDFlashTransition is declared before the requires
GDFlashTransition.__index = GDFlashTransition
GDFlashTransition.className = "GDFlashTransition"
GDFlashTransition.javaClassName = "org.allbinary.game.canvas.GDFlashTransition"

function GDFlashTransition:_init_fields()
    if self.clock_pGDFlashTransition == nil then self.clock_pGDFlashTransition = nil end
    if self.start_pGDFlashTransition == nil then self.start_pGDFlashTransition = 0 end
    if self.duration_pGDFlashTransition == nil then self.duration_pGDFlashTransition = 0 end
    if self.color_pGDFlashTransition == nil then self.color_pGDFlashTransition = 0 end
    if self.opacity_pGDFlashTransition == nil then self.opacity_pGDFlashTransition = 0 end
    if self.type_pGDFlashTransition == nil then self.type_pGDFlashTransition = nil end
    if self.direction_pGDFlashTransition == nil then self.direction_pGDFlashTransition = nil end
    self.row_pGDFlashTransition = java_typed_array("I", java_new_array(0, 0))
end


function GDFlashTransition._jinit(self, clock, color, seconds, type, direction, opacity)
    GDFlashTransition._init_fields(self)
        seconds = seconds + 0.0
        self.clock_pGDFlashTransition = clock
        self.start_pGDFlashTransition = clock:sceneTime()
        self.duration_pGDFlashTransition = math.max(0, java_round_l(seconds * 1000.0))
        self.color_pGDFlashTransition = color & 0xffffff
        self.opacity_pGDFlashTransition = (function() if opacity <= 0 then return 255 else return math.min(255, opacity) end end)()
        self.type_pGDFlashTransition = (function() if (#type == 0) then return "Flash" else return type end end)()
        self.direction_pGDFlashTransition = direction
    return self
end

function GDFlashTransition.new(...)
    local self = setmetatable({}, GDFlashTransition)
    GDFlashTransition._jinit(self, ...)
    return self
end


function GDFlashTransition:ended()
        return self.clock_pGDFlashTransition:sceneTime() - self.start_pGDFlashTransition >= self.duration_pGDFlashTransition
end


function GDFlashTransition:progress()
        local elapsed = math.max(0, self.clock_pGDFlashTransition:sceneTime() - self.start_pGDFlashTransition)
        local t = (function() if rawequal(self.duration_pGDFlashTransition, 0) then return 1 else return java_fmin(1.0, (elapsed + 0.0) / (self.duration_pGDFlashTransition + 0.0)) end end)()
        if (self.direction_pGDFlashTransition == "Backward") then
            return 1.0 - t
        end
        if (self.direction_pGDFlashTransition == "Both") then
            return java_fmin(2.0 * t, 2.0 * (1.0 - t))
        end
        return t
end


function GDFlashTransition:paint(graphics)
        local progress = self:progress()
        if progress <= 0.0 then
            return
        end
        local left = graphics:getClipX()
        local top = graphics:getClipY()
        local width = graphics:getClipWidth()
        local height = graphics:getClipHeight()
        if width <= 0 or height <= 0 then
            return
        end
        local alpha = (function() if (self.type_pGDFlashTransition == "Flash") then return (((java_round_l(progress * (self.opacity_pGDFlashTransition + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return self.opacity_pGDFlashTransition end end)()
        if rawequal(alpha, 0) then
            return
        end
        local w = (function() if (self.type_pGDFlashTransition == "Horizontal") then return (((java_round_l(progress * (width + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return width end end)()
        local h = (function() if (self.type_pGDFlashTransition == "Vertical") then return (((java_round_l(progress * (height + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return height end end)()
        if rawequal(w, 0) or rawequal(h, 0) then
            return
        end
        local circle = (self.type_pGDFlashTransition == "Circular") and progress < 1.0
        local radius = java_int(math.ceil((require("java.lang.Math").hypot(width, height) * 0.5 + 1.0) * progress))
        if rawequal(alpha, 255) then
            local original = graphics:getColor()
            local try_ok, try_error, try_value = pcall(function()
                graphics:setColor((0xff000000 - 0x100000000) | self.color_pGDFlashTransition)
                if circle then
                    graphics:fillArc((((left + java_idiv(width, 2) - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + java_idiv(height, 2) - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((radius * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((radius * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, 360)
                else
                    graphics:fillRect(left, top, w, h)
                end
            end)
            do -- finally
                graphics:setColor(original)
            end
            if not try_ok then error(try_error, 0) end
            return
        end
        if (self.row_pGDFlashTransition.n or #self.row_pGDFlashTransition) < w then
            self.row_pGDFlashTransition = java_typed_array("I", java_new_array(0, w))
        end
        Arrays.fill(self.row_pGDFlashTransition, ((((((alpha) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | self.color_pGDFlashTransition)
        for y = 0, h - 1 do
            do
            local inset = 0
            if circle then
                local dy = (((y - java_idiv(height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                if (((math.abs(dy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= radius then
                    goto continue_N68441
                end
                local half = java_int(math.sqrt((radius + 0.0) * (radius + 0.0) - (dy + 0.0) * (dy + 0.0)))
                inset = math.max(0, (((java_idiv(width, 2) - half) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
            graphics:drawRGB(self.row_pGDFlashTransition, 0, w, (((left + inset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((w - 2 * inset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 1, true)
            end
            ::continue_N68441::
        end
end

GDFlashTransition.NONE = java_new_array(nil, 0)

return GDFlashTransition

