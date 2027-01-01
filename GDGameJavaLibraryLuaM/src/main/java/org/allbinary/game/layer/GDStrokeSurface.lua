-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDStrokeSurface = {}
package.loaded["org.allbinary.game.layer.GDStrokeSurface"] = GDStrokeSurface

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

-- Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
-- class table GDStrokeSurface is declared before the requires
GDStrokeSurface.__index = GDStrokeSurface
GDStrokeSurface.className = "GDStrokeSurface"
GDStrokeSurface.javaClassName = "org.allbinary.game.layer.GDStrokeSurface"

function GDStrokeSurface:_init_fields()
    if self.stride_pGDStrokeSurface == nil then self.stride_pGDStrokeSurface = 0 end
    if self.rows_pGDStrokeSurface == nil then self.rows_pGDStrokeSurface = 0 end
    if self.pixels_pGDStrokeSurface == nil then self.pixels_pGDStrokeSurface = nil end
    if self.left_f_pGDStrokeSurface == nil then self.left_f_pGDStrokeSurface = 0 end
    if self.top_f_pGDStrokeSurface == nil then self.top_f_pGDStrokeSurface = 0 end
    if self.right_pGDStrokeSurface == nil then self.right_pGDStrokeSurface = 0 end
    if self.bottom_pGDStrokeSurface == nil then self.bottom_pGDStrokeSurface = 0 end
    self.color_pGDStrokeSurface = (0xff000000 - 0x100000000)
end


function GDStrokeSurface._jinit(self, width, height)
    GDStrokeSurface._init_fields(self)
        self.stride_pGDStrokeSurface = width
        self.rows_pGDStrokeSurface = height
        self.pixels_pGDStrokeSurface = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        self.left_f_pGDStrokeSurface = width
        self.top_f_pGDStrokeSurface = height
    return self
end

function GDStrokeSurface.new(...)
    local self = setmetatable({}, GDStrokeSurface)
    GDStrokeSurface._jinit(self, ...)
    return self
end


function GDStrokeSurface:width()
        return math.max(0, (((self.right_pGDStrokeSurface - self.left_f_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end


function GDStrokeSurface:height()
        return math.max(0, (((self.bottom_pGDStrokeSurface - self.top_f_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end


function GDStrokeSurface:left()
        return self.left_f_pGDStrokeSurface
end


function GDStrokeSurface:top()
        return self.top_f_pGDStrokeSurface
end


function GDStrokeSurface:setColor(rgb)
        if not rawequal(self, GDStrokeSurface.EMPTY) then
            self.color_pGDStrokeSurface = (0xff000000 - 0x100000000) | rgb
        end
end


function GDStrokeSurface:clear()
        if rawequal(self:width(), 0) then
            return
        end
        for y = self.top_f_pGDStrokeSurface, self.bottom_pGDStrokeSurface - 1 do
            Arrays.fill(self.pixels_pGDStrokeSurface, (((y * self.stride_pGDStrokeSurface + self.left_f_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y * self.stride_pGDStrokeSurface + self.right_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
        end
        self.left_f_pGDStrokeSurface = self.stride_pGDStrokeSurface
        self.right_pGDStrokeSurface = 0
        self.top_f_pGDStrokeSurface = self.rows_pGDStrokeSurface
        self.bottom_pGDStrokeSurface = 0
end


function GDStrokeSurface:stroke(x1, y1, x2, y2, diameter)
        x1 = x1 + 0.0
        y1 = y1 + 0.0
        x2 = x2 + 0.0
        y2 = y2 + 0.0
        diameter = diameter + 0.0
        if diameter <= 0.0 or rawequal(self, GDStrokeSurface.EMPTY) then
            return
        end
        local radius = java_fmax(0.5, diameter / 2.0)
        local minX = math.max(0, java_int(math.floor(java_fmin(x1, x2) - radius)))
        local minY = math.max(0, java_int(math.floor(java_fmin(y1, y2) - radius)))
        local maxX = math.min((((self.stride_pGDStrokeSurface - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_int(math.ceil(java_fmax(x1, x2) + radius)))
        local maxY = math.min((((self.rows_pGDStrokeSurface - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_int(math.ceil(java_fmax(y1, y2) + radius)))
        local dx = x2 - x1
        local dy = y2 - y1
        local squared = dx * dx + dy * dy
        for y = minY, maxY do
            for x = minX, maxX do
                local t = (function() if rawequal(squared, 0.0) then return 0 else return java_fmax(0, java_fmin(1, (((x + 0.0) - x1) * dx + ((y + 0.0) - y1) * dy) / squared)) end end)()
                local rx = (x + 0.0) - x1 - t * dx
                local ry = (y + 0.0) - y1 - t * dy
                if rx * rx + ry * ry <= radius * radius then
                    self.pixels_pGDStrokeSurface[y * self.stride_pGDStrokeSurface + x + 1] = self.color_pGDStrokeSurface
                    self.left_f_pGDStrokeSurface = math.min(self.left_f_pGDStrokeSurface, x)
                    self.top_f_pGDStrokeSurface = math.min(self.top_f_pGDStrokeSurface, y)
                    self.right_pGDStrokeSurface = math.max(self.right_pGDStrokeSurface, (((x + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    self.bottom_pGDStrokeSurface = math.max(self.bottom_pGDStrokeSurface, (((y + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                end
            end
        end
end


function GDStrokeSurface:pixel(x, y)
        if x < self.left_f_pGDStrokeSurface or x >= self.right_pGDStrokeSurface or y < self.top_f_pGDStrokeSurface or y >= self.bottom_pGDStrokeSurface then
            return 0
        end
        return self.pixels_pGDStrokeSurface[y * self.stride_pGDStrokeSurface + x + 1]
end


function GDStrokeSurface:snapshot()
        if rawequal(self:width(), 0) then
            return GDStrokeSurface.EMPTY
        end
        local image = GDStrokeSurface.new(self:width(), self:height())
        image.left_f_pGDStrokeSurface = 0
        image.top_f_pGDStrokeSurface = 0
        image.right_pGDStrokeSurface = image.stride_pGDStrokeSurface
        image.bottom_pGDStrokeSurface = image.rows_pGDStrokeSurface
        for row = 0, image.rows_pGDStrokeSurface - 1 do
            table.move(self.pixels_pGDStrokeSurface, (((((row + self.top_f_pGDStrokeSurface) * self.stride_pGDStrokeSurface + self.left_f_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, (((((row + self.top_f_pGDStrokeSurface) * self.stride_pGDStrokeSurface + self.left_f_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + (image.stride_pGDStrokeSurface), ((((row * image.stride_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, image.pixels_pGDStrokeSurface)
        end
        return image
end


function GDStrokeSurface:paint(graphics, x, y)
        if self:width() > 0 and self:height() > 0 then
            graphics:drawRGB(self.pixels_pGDStrokeSurface, (((self.top_f_pGDStrokeSurface * self.stride_pGDStrokeSurface + self.left_f_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.stride_pGDStrokeSurface, (((x + self.left_f_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.top_f_pGDStrokeSurface) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self:width(), self:height(), true)
        end
end

GDStrokeSurface.EMPTY = GDStrokeSurface.new(0, 0)

return GDStrokeSurface

