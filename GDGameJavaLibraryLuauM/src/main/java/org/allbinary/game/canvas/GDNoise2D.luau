--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDNoise2D = {}
JR.loaded["org.allbinary.game.canvas.GDNoise2D"] = GDNoise2D

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Math = JR.java_lazy("java.lang.Math")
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
        local weight = 0.5 - x * x - y * y
        if weight <= 0.0 then
            return 0.0
        end
        local gradient = luau_irem(self.permutation_pGDNoise2D[JR.band((i + self.permutation_pGDNoise2D[JR.band(j, 255) + 1]), 255) + 1], (GDNoise2D.X.n or #GDNoise2D.X))
        local square = weight * weight
        return square * square * (x * (GDNoise2D.X[gradient + 1] + 0.0) + y * (GDNoise2D.Y[gradient + 1] + 0.0))
end


function GDNoise2D:value(x, y)
        local skew = (x + y) * GDNoise2D.SKEW
        local i = JR.d2i(math.floor(x + skew))
        local j = JR.d2i(math.floor(y + skew))
        local unskew = (((((i + j) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * GDNoise2D.UNSKEW
        local a = x - (i + 0.0) + unskew
        local b = y - (j + 0.0) + unskew
        local stepX = (function() if a > b then return 1 else return 0 end end)()
        local stepY = (((1 - stepX) + 2147483648) % 4294967296 - 2147483648)
        local far = 2.0 * GDNoise2D.UNSKEW - 1.0
        local total = self:contribution(i, j, a, b) + self:contribution((((i + stepX) + 2147483648) % 4294967296 - 2147483648), (((j + stepY) + 2147483648) % 4294967296 - 2147483648), a - (stepX + 0.0) + GDNoise2D.UNSKEW, b - (stepY + 0.0) + GDNoise2D.UNSKEW) + self:contribution((((i + 1) + 2147483648) % 4294967296 - 2147483648), (((j + 1) + 2147483648) % 4294967296 - 2147483648), a + far, b + far)
        return math.max(-(1.0), math.min(1.0, 70.0 * total))
end

GDNoise2D.SKEW = (math.sqrt(3) - 1.0) / 2.0
GDNoise2D.UNSKEW = (3.0 - math.sqrt(3)) / 6.0
GDNoise2D.X = {jt = "I", 1, -(1), 1, -(1), 1, -(1), 1, -(1), 0, 0, 0, 0}
GDNoise2D.Y = {jt = "I", 1, 1, -(1), -(1), 0, 0, 0, 0, 1, -(1), 1, -(1)}

return GDNoise2D

