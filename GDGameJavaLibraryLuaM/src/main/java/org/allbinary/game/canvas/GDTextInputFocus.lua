-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDTextInputFocus = {}
package.loaded["org.allbinary.game.canvas.GDTextInputFocus"] = GDTextInputFocus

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

local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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

-- Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
-- class table GDTextInputFocus is declared before the requires
GDTextInputFocus.__index = GDTextInputFocus
GDTextInputFocus.className = "GDTextInputFocus"
GDTextInputFocus.javaClassName = "org.allbinary.game.canvas.GDTextInputFocus"

function GDTextInputFocus._jinit(self)
    return self
end

function GDTextInputFocus.new()
    return GDTextInputFocus._jinit(setmetatable({}, GDTextInputFocus))
end


function GDTextInputFocus.install(service)
        GDTextInputFocus.service = service
end


function GDTextInputFocus.getInstance()
        return GDTextInputFocus.service
end


function GDTextInputFocus:focus(layer)
        layer:getDimensionalBehavior():getAnimationBehavior():setFocus(true)
end


function GDTextInputFocus:click(layer, inside)
        layer:getDimensionalBehavior():getAnimationBehavior():setFocus(inside)
end


function GDTextInputFocus:submissions(layer)
        return 0
end


function GDTextInputFocus:press(layer, x)
end


function GDTextInputFocus:key(key, character, isShift, isControl)
        return false
end


function GDTextInputFocus:copy(isCut)
        return ""
end


function GDTextInputFocus:paste(text)
        return false
end

GDTextInputFocus.KEY_NONE = 0
GDTextInputFocus.KEY_BACKSPACE = 1
GDTextInputFocus.KEY_DELETE = 2
GDTextInputFocus.KEY_LEFT = 3
GDTextInputFocus.KEY_RIGHT = 4
GDTextInputFocus.KEY_HOME = 5
GDTextInputFocus.KEY_END = 6
GDTextInputFocus.KEY_ENTER = 7
GDTextInputFocus.KEY_ESCAPE = 8
GDTextInputFocus.service = GDTextInputFocus.new()

return GDTextInputFocus

