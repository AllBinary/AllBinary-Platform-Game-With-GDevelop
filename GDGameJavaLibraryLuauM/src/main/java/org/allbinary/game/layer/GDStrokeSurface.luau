--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDStrokeSurface = {}
JR.loaded["org.allbinary.game.layer.GDStrokeSurface"] = GDStrokeSurface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Math = JR.java_lazy("java.lang.Math")
local System = JR.java_lazy("java.lang.System")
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
        self.pixels_pGDStrokeSurface = java_typed_array("I", java_new_array(0, luau_imul(width, height)))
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
        return math.max(0, (((self.right_pGDStrokeSurface - self.left_f_pGDStrokeSurface) + 2147483648) % 4294967296 - 2147483648))
end


function GDStrokeSurface:height()
        return math.max(0, (((self.bottom_pGDStrokeSurface - self.top_f_pGDStrokeSurface) + 2147483648) % 4294967296 - 2147483648))
end


function GDStrokeSurface:left()
        return self.left_f_pGDStrokeSurface
end


function GDStrokeSurface:top()
        return self.top_f_pGDStrokeSurface
end


function GDStrokeSurface:setColor(rgb)
        if not rawequal(self, GDStrokeSurface.EMPTY) then
            self.color_pGDStrokeSurface = JR.bor((0xff000000 - 0x100000000), rgb)
        end
end


function GDStrokeSurface:clear()
        if self:width() == 0 then
            return
        end
        do
            local y = self.top_f_pGDStrokeSurface
            while y < self.bottom_pGDStrokeSurface do
            Arrays.fill(self.pixels_pGDStrokeSurface, (((luau_imul(y, self.stride_pGDStrokeSurface) + self.left_f_pGDStrokeSurface) + 2147483648) % 4294967296 - 2147483648), (((luau_imul(y, self.stride_pGDStrokeSurface) + self.right_pGDStrokeSurface) + 2147483648) % 4294967296 - 2147483648), 0)
            y = y + (1)
            end
        end
        self.left_f_pGDStrokeSurface = self.stride_pGDStrokeSurface
        self.right_pGDStrokeSurface = 0
        self.top_f_pGDStrokeSurface = self.rows_pGDStrokeSurface
        self.bottom_pGDStrokeSurface = 0
end


function GDStrokeSurface:stroke(x1, y1, x2, y2, diameter)
        if diameter <= 0.0 or rawequal(self, GDStrokeSurface.EMPTY) then
            return
        end
        local radius = math.max(0.5, diameter / 2.0)
        local minX = math.max(0, JR.d2i(math.floor(math.min(x1, x2) - radius)))
        local minY = math.max(0, JR.d2i(math.floor(math.min(y1, y2) - radius)))
        local maxX = math.min((((self.stride_pGDStrokeSurface - 1) + 2147483648) % 4294967296 - 2147483648), JR.d2i(math.ceil(JR.add(math.max(x1, x2), radius))))
        local maxY = math.min((((self.rows_pGDStrokeSurface - 1) + 2147483648) % 4294967296 - 2147483648), JR.d2i(math.ceil(JR.add(math.max(y1, y2), radius))))
        local dx = x2 - x1
        local dy = y2 - y1
        local squared = dx * dx + dy * dy
        for y = minY, maxY do
            for x = minX, maxX do
                local t = (function() if squared == 0.0 then return 0 else return math.max(0, math.min(1, (((x + 0.0) - x1) * dx + ((y + 0.0) - y1) * dy) / squared)) end end)()
                local rx = (x + 0.0) - x1 - t * dx
                local ry = (y + 0.0) - y1 - t * dy
                if rx * rx + ry * ry <= radius * radius then
                    self.pixels_pGDStrokeSurface[luau_imul(y, self.stride_pGDStrokeSurface) + x + 1] = self.color_pGDStrokeSurface
                    self.left_f_pGDStrokeSurface = math.min(self.left_f_pGDStrokeSurface, x)
                    self.top_f_pGDStrokeSurface = math.min(self.top_f_pGDStrokeSurface, y)
                    self.right_pGDStrokeSurface = math.max(self.right_pGDStrokeSurface, (((x + 1) + 2147483648) % 4294967296 - 2147483648))
                    self.bottom_pGDStrokeSurface = math.max(self.bottom_pGDStrokeSurface, (((y + 1) + 2147483648) % 4294967296 - 2147483648))
                end
            end
        end
end


function GDStrokeSurface:pixel(x, y)
        if x < self.left_f_pGDStrokeSurface or x >= self.right_pGDStrokeSurface or y < self.top_f_pGDStrokeSurface or y >= self.bottom_pGDStrokeSurface then
            return 0
        end
        return self.pixels_pGDStrokeSurface[luau_imul(y, self.stride_pGDStrokeSurface) + x + 1]
end


function GDStrokeSurface:snapshot()
        if self:width() == 0 then
            return GDStrokeSurface.EMPTY
        end
        local image = GDStrokeSurface.new(self:width(), self:height())
        image.left_f_pGDStrokeSurface = 0
        image.top_f_pGDStrokeSurface = 0
        image.right_pGDStrokeSurface = image.stride_pGDStrokeSurface
        image.bottom_pGDStrokeSurface = image.rows_pGDStrokeSurface
        for row = 0, image.rows_pGDStrokeSurface - 1 do
            table.move(self.pixels_pGDStrokeSurface, ((((luau_imul((row + self.top_f_pGDStrokeSurface), self.stride_pGDStrokeSurface) + self.left_f_pGDStrokeSurface) + 2147483648) % 4294967296 - 2147483648)) + 1, ((((luau_imul((row + self.top_f_pGDStrokeSurface), self.stride_pGDStrokeSurface) + self.left_f_pGDStrokeSurface) + 2147483648) % 4294967296 - 2147483648)) + (image.stride_pGDStrokeSurface), (luau_imul(row, image.stride_pGDStrokeSurface)) + 1, image.pixels_pGDStrokeSurface)
        end
        return image
end


function GDStrokeSurface:paint(graphics, x, y)
        if self:width() > 0 and self:height() > 0 then
            graphics:drawRGB(self.pixels_pGDStrokeSurface, (((luau_imul(self.top_f_pGDStrokeSurface, self.stride_pGDStrokeSurface) + self.left_f_pGDStrokeSurface) + 2147483648) % 4294967296 - 2147483648), self.stride_pGDStrokeSurface, (((x + self.left_f_pGDStrokeSurface) + 2147483648) % 4294967296 - 2147483648), (((y + self.top_f_pGDStrokeSurface) + 2147483648) % 4294967296 - 2147483648), self:width(), self:height(), true)
        end
end

GDStrokeSurface.EMPTY = GDStrokeSurface.new(0, 0)

return GDStrokeSurface

