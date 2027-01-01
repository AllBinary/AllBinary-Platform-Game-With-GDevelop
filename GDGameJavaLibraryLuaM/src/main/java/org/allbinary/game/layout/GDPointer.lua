-- Generated Code Do Not Modify
-- package org.allbinary.game.layout

local GDPointer = {}
package.loaded["org.allbinary.game.layout.GDPointer"] = GDPointer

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

-- class table GDPointer is declared before the requires
GDPointer.__index = GDPointer
GDPointer.className = "GDPointer"
GDPointer.javaClassName = "org.allbinary.game.layout.GDPointer"

function GDPointer:_init_fields()
    self.visible_pGDPointer = true
    self.latestButton_f_pGDPointer = 1
    if self.rightPresses_f_pGDPointer == nil then self.rightPresses_f_pGDPointer = 0 end
end

function GDPointer._jinit(self)
    GDPointer._init_fields(self)
    return self
end

function GDPointer.new()
    return GDPointer._jinit(setmetatable({}, GDPointer))
end


function GDPointer:watchButtons()
end


function GDPointer:recordButton(button)
        if rawequal(button, 3) then
            self.rightPresses_f_pGDPointer = (((self.rightPresses_f_pGDPointer + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        self.latestButton_f_pGDPointer = button
end


function GDPointer:rightPresses()
        return self.rightPresses_f_pGDPointer
end


function GDPointer:latestButton()
        return self.latestButton_f_pGDPointer
end


function GDPointer.getInstance()
        return GDPointer.instance_f
end


function GDPointer.install(pointer)
        GDPointer.instance_f = pointer
end


function GDPointer:setVisible(show)
        if not rawequal(self.visible_pGDPointer, show) then
            self.visible_pGDPointer = show
            self:updateCursor(show)
        end
end


function GDPointer:updateCursor(show)
end

GDPointer.instance_f = GDPointer.new()

return GDPointer

