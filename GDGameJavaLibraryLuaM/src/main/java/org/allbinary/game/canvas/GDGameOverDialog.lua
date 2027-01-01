-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGameOverDialog = {}
package.loaded["org.allbinary.game.canvas.GDGameOverDialog"] = GDGameOverDialog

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

-- Score and retry controls for the GameOverDialog extension. 
-- class table GDGameOverDialog is declared before the requires
GDGameOverDialog.__index = GDGameOverDialog
GDGameOverDialog.className = "GDGameOverDialog"
GDGameOverDialog.javaClassName = "org.allbinary.game.canvas.GDGameOverDialog"

function GDGameOverDialog:_init_fields()
    if self.header_pGDGameOverDialog == nil then self.header_pGDGameOverDialog = nil end
    if self.highScore_pGDGameOverDialog == nil then self.highScore_pGDGameOverDialog = nil end
    if self.retry_pGDGameOverDialog == nil then self.retry_pGDGameOverDialog = nil end
    if self.maximum_pGDGameOverDialog == nil then self.maximum_pGDGameOverDialog = 0 end
    if self.bounds_pGDGameOverDialog == nil then self.bounds_pGDGameOverDialog = nil end
    if self.ready_pGDGameOverDialog == nil then self.ready_pGDGameOverDialog = false end
    self.scoreLabel_pGDGameOverDialog = ""
    self.challenge_pGDGameOverDialog = ""
end


function GDGameOverDialog._jinit(self, header, highScore, retry, maximum, bounds)
    GDGameOverDialog._init_fields(self)
        self.header_pGDGameOverDialog = header
        self.highScore_pGDGameOverDialog = highScore
        self.retry_pGDGameOverDialog = retry
        self.maximum_pGDGameOverDialog = maximum
        self.bounds_pGDGameOverDialog = bounds
    return self
end

function GDGameOverDialog.new(...)
    local self = setmetatable({}, GDGameOverDialog)
    GDGameOverDialog._jinit(self, ...)
    return self
end


function GDGameOverDialog:reset()
        self.ready_pGDGameOverDialog = false
end


function GDGameOverDialog:setScore(score)
        self.scoreLabel_pGDGameOverDialog = "You got " .. require("allbinary_java").to_string(score) .. " points!"
        self.challenge_pGDGameOverDialog = (function() if score < self.maximum_pGDGameOverDialog then return "Can you get " .. require("allbinary_java").to_string(self.maximum_pGDGameOverDialog) .. " points?" else return self.highScore_pGDGameOverDialog end end)()
        self.ready_pGDGameOverDialog = true
end


function GDGameOverDialog:retryClicked(state, layer)
        return self.ready_pGDGameOverDialog and layer:isVisible() and rawequal(state:titleHit(layer, self.bounds_pGDGameOverDialog), 0)
end


function GDGameOverDialog:paint(graphics, x, y, width, height)
        if not (self.ready_pGDGameOverDialog) or width <= 0 or height <= 0 or self.bounds_pGDGameOverDialog[1] <= 0 or self.bounds_pGDGameOverDialog[2] <= 0 then
            return
        end
        local font = graphics:getFont()
        local color = graphics:getColor()
        local try_ok, try_error, try_value = pcall(function()
            local center = (((x + java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b)
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, math.max(12, java_idiv(height, 11))))
            GDSettingsDialog.center(graphics, self.header_pGDGameOverDialog, center, (((y + java_idiv(height, 4)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, math.max(10, java_idiv(height, 16))))
            GDSettingsDialog.center(graphics, self.scoreLabel_pGDGameOverDialog, center, (((y + java_idiv((((height * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 5)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            GDSettingsDialog.center(graphics, self.challenge_pGDGameOverDialog, center, (((y + java_idiv((((height * 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 5)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local left = (((x + java_idiv((((self.bounds_pGDGameOverDialog[3] * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDGameOverDialog[1])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local top = (((y + java_idiv((((self.bounds_pGDGameOverDialog[4] * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDGameOverDialog[2])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local w = java_idiv((((self.bounds_pGDGameOverDialog[5] * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDGameOverDialog[1])
            local h = java_idiv((((self.bounds_pGDGameOverDialog[6] * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDGameOverDialog[2])
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2)
            GDSettingsDialog.center(graphics, self.retry_pGDGameOverDialog, (((left + java_idiv(w, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + java_idiv(h, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end)
        do -- finally
            graphics:setFont(font)
            graphics:setColor(color)
        end
        if not try_ok then error(try_error, 0) end
end

GDGameOverDialog.EMPTY = GDGameOverDialog.new("", "", "", 0, java_typed_array("I", java_new_array(0, 0)))

return GDGameOverDialog

