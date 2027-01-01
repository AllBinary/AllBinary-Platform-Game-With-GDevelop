-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDNoise2D = {}
package.loaded["org.allbinary.game.canvas.GDNoise2D"] = GDNoise2D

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

local Random = java_lazy("java.util.Random")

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

-- Scene-local 2D simplex noise for procedural terrain expressions. 
-- class table GDNoise2D is declared before the requires
GDNoise2D.__index = GDNoise2D
GDNoise2D.className = "GDNoise2D"
GDNoise2D.javaClassName = "org.allbinary.game.canvas.GDNoise2D"

function GDNoise2D:_init_fields()
    self.permutation_pGDNoise2D = java_typed_array("I", java_new_array(0, 256))
    if self.seed_f_pGDNoise2D == nil then self.seed_f_pGDNoise2D = 0 end
end


function GDNoise2D._jinit(self)
    GDNoise2D._init_fields(self)
        self:setSeed(0)
    return self
end

function GDNoise2D.new(...)
    local self = setmetatable({}, GDNoise2D)
    GDNoise2D._jinit(self, ...)
    return self
end


function GDNoise2D:seed()
        return self.seed_f_pGDNoise2D
end


function GDNoise2D:setSeed(seed)
        self.seed_f_pGDNoise2D = seed
        local random = Random.new(seed)
        for i = 0, (self.permutation_pGDNoise2D.n or #self.permutation_pGDNoise2D) - 1 do
            local j = random:nextInt(i + 1)
            self.permutation_pGDNoise2D[i + 1] = self.permutation_pGDNoise2D[j + 1]
            self.permutation_pGDNoise2D[j + 1] = i
        end
end


function GDNoise2D:contribution(i, j, x, y)
        x = x + 0.0
        y = y + 0.0
        local weight = 0.5 - x * x - y * y
        if weight <= 0.0 then
            return 0.0
        end
        local gradient = java_irem(self.permutation_pGDNoise2D[((i + self.permutation_pGDNoise2D[(j & 255) + 1]) & 255) + 1], (GDNoise2D.X.n or #GDNoise2D.X))
        local square = weight * weight
        return square * square * (x * (GDNoise2D.X[gradient + 1] + 0.0) + y * (GDNoise2D.Y[gradient + 1] + 0.0))
end


function GDNoise2D:value(x, y)
        x = x + 0.0
        y = y + 0.0
        local skew = (x + y) * GDNoise2D.SKEW
        local i = java_int(math.floor(x + skew))
        local j = java_int(math.floor(y + skew))
        local unskew = (((((i + j) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * GDNoise2D.UNSKEW
        local a = x - (i + 0.0) + unskew
        local b = y - (j + 0.0) + unskew
        local stepX = (function() if a > b then return 1 else return 0 end end)()
        local stepY = 1 - stepX
        local far = 2.0 * GDNoise2D.UNSKEW - 1.0
        local total = self:contribution(i, j, a, b) + self:contribution((((i + stepX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((j + stepY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), a - (stepX + 0.0) + GDNoise2D.UNSKEW, b - (stepY + 0.0) + GDNoise2D.UNSKEW) + self:contribution((((i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((j + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), a + far, b + far)
        return java_fmax(-(1.0), java_fmin(1.0, 70.0 * total))
end

GDNoise2D.SKEW = (math.sqrt(3) - 1.0) / 2.0
GDNoise2D.UNSKEW = (3.0 - math.sqrt(3)) / 6.0
GDNoise2D.X = {jt = "I", 1, -(1), 1, -(1), 1, -(1), 1, -(1), 0, 0, 0, 0}
GDNoise2D.Y = {jt = "I", 1, 1, -(1), -(1), 0, 0, 0, 0, 1, -(1), 1, -(1)}

return GDNoise2D

