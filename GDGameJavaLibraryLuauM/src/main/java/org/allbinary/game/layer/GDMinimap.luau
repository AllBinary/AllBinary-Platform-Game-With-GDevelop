--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDMinimap = {}
JR.loaded["org.allbinary.game.layer.GDMinimap"] = GDMinimap

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local Arrays = java_lazy("java.util.Arrays")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")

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

-- Projects live layer positions into a fixed map or a player-relative radar. 
-- class table GDMinimap is declared before the requires
GDMinimap.__index = GDMinimap
GDMinimap.className = "GDMinimap"
GDMinimap.javaClassName = "org.allbinary.game.layer.GDMinimap"

function GDMinimap:_init_fields()
    self.dots_pGDMinimap = ArrayList.new()
    self.pixels_pGDMinimap = java_typed_array("I", java_new_array(0, 0))
    if self.used_pGDMinimap == nil then self.used_pGDMinimap = 0 end
    if self.count_pGDMinimap == nil then self.count_pGDMinimap = 0 end
    if self.width_pGDMinimap == nil then self.width_pGDMinimap = 0 end
    if self.height_pGDMinimap == nil then self.height_pGDMinimap = 0 end
    if self.shiftX_pGDMinimap == nil then self.shiftX_pGDMinimap = 0 end
    if self.shiftY_pGDMinimap == nil then self.shiftY_pGDMinimap = 0 end
    if self.follow_pGDMinimap == nil then self.follow_pGDMinimap = false end
    if self.round_pGDMinimap == nil then self.round_pGDMinimap = false end
    if self.rotate_pGDMinimap == nil then self.rotate_pGDMinimap = false end
    if self.sweep_pGDMinimap == nil then self.sweep_pGDMinimap = 0.0 end
    if self.speed_pGDMinimap == nil then self.speed_pGDMinimap = 0.0 end
    if self.focusX_pGDMinimap == nil then self.focusX_pGDMinimap = 0.0 end
    if self.focusY_pGDMinimap == nil then self.focusY_pGDMinimap = 0.0 end
    if self.angle_pGDMinimap == nil then self.angle_pGDMinimap = 0.0 end
    if self.radiusX_pGDMinimap == nil then self.radiusX_pGDMinimap = 0.0 end
    if self.radiusY_pGDMinimap == nil then self.radiusY_pGDMinimap = 0.0 end
    if self.scaleX_pGDMinimap == nil then self.scaleX_pGDMinimap = 0.0 end
    if self.scaleY_pGDMinimap == nil then self.scaleY_pGDMinimap = 0.0 end
end

function GDMinimap._jinit(self)
    GDMinimap._init_fields(self)
    return self
end

function GDMinimap.new()
    return GDMinimap._jinit(setmetatable({}, GDMinimap))
end


function GDMinimap:begin(map, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
        self.used_pGDMinimap = 0
        self.width_pGDMinimap = map.gdObject.width
        self.height_pGDMinimap = map.gdObject.height
        self.shiftX_pGDMinimap = shiftX
        self.shiftY_pGDMinimap = shiftY
        self.follow_pGDMinimap = follow
        self.round_pGDMinimap = round
        self.rotate_pGDMinimap = rotate
        self.speed_pGDMinimap = speed
        self.sweep_pGDMinimap = math.fmod((self.sweep_pGDMinimap + (elapsed + 0.0) * speed * 0.001), 360.0)
        self.focusX_pGDMinimap = left + areaWidth / 2.0
        self.focusY_pGDMinimap = top + areaHeight / 2.0
        self.angle_pGDMinimap = 0.0
        self.radiusX_pGDMinimap = math.max(1, (self.width_pGDMinimap + 0.0) / 2.0 - padding)
        self.radiusY_pGDMinimap = math.max(1, (self.height_pGDMinimap + 0.0) / 2.0 - padding)
        self.scaleX_pGDMinimap = self.radiusX_pGDMinimap / math.max(1, (function() if follow then return range else return areaWidth / 2.0 end end)())
        self.scaleY_pGDMinimap = self.radiusY_pGDMinimap / math.max(1, (function() if follow then return range else return areaHeight / 2.0 end end)())
end


function GDMinimap:focus(candidates)
        if not (self.follow_pGDMinimap) or candidates:size() == 0 then
            return
        end
        local target = candidates:get(0)
        self.focusX_pGDMinimap = ((((target.gdObject:CenterX() + self.shiftX_pGDMinimap - target.viewOriginX) + 2147483648) % 4294967296 - 2147483648) + 0.0)
        self.focusY_pGDMinimap = ((((target.gdObject:CenterY() + self.shiftY_pGDMinimap - target.viewOriginY) + 2147483648) % 4294967296 - 2147483648) + 0.0)
        if self.rotate_pGDMinimap then
            self.angle_pGDMinimap = (-(target.gdObject:Angle()) + 0.0)
        end
end


-- throws Exception
function GDMinimap:mark(layers, color, shape, size, edge, rotateMarker)
        local rgb = GDRichText.rgb(color)
        local cos = math.cos(math.rad(self.angle_pGDMinimap))
        local sin = math.sin(math.rad(self.angle_pGDMinimap))
        do
            local i = 0
            while i < layers:size() do
            local layer = layers:get(i)
            if layer:isDestroyed() then
                i = i + (1); continue
            end
            local dx = ((((layer.gdObject:CenterX() + self.shiftX_pGDMinimap - layer.viewOriginX) + 2147483648) % 4294967296 - 2147483648) + 0.0) - self.focusX_pGDMinimap
            local dy = ((((layer.gdObject:CenterY() + self.shiftY_pGDMinimap - layer.viewOriginY) + 2147483648) % 4294967296 - 2147483648) + 0.0) - self.focusY_pGDMinimap
            local x = (dx * cos - dy * sin) * self.scaleX_pGDMinimap
            local y = (dy * cos + dx * sin) * self.scaleY_pGDMinimap
            local distance = (function() if self.round_pGDMinimap then return require("java.lang.Math").hypot(x / self.radiusX_pGDMinimap, y / self.radiusY_pGDMinimap) else return math.max(math.abs(x / self.radiusX_pGDMinimap), math.abs(y / self.radiusY_pGDMinimap)) end end)()
            if distance > 1.0 then
                if not (edge) then
                    i = i + (1); continue
                end
                x = x / (distance)
                y = y / (distance)
            end
            if self.used_pGDMinimap == self.dots_pGDMinimap:size() then
                self.dots_pGDMinimap:add(java_typed_array("I", java_new_array(0, 6)))
            end
            local dot = self.dots_pGDMinimap:get((function() local java_v = self.used_pGDMinimap self.used_pGDMinimap = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)())
            dot[1] = JR.toint(math.floor(x + 0.5))
            dot[2] = JR.toint(math.floor(y + 0.5))
            dot[3] = rgb
            dot[4] = math.max(1, JR.toint(math.floor(size / 2.0 + 0.5)))
            dot[5] = (function() if (("Square") == shape) then return 4 else return (function() if (("Triangle") == shape) then return 3 else return (function() if (("Star") == shape) then return 10 else return (function() if (("Diamond") == shape) then return 8 else return 0 end end)() end end)() end end)() end end)()
            dot[6] = (((JR.add(JR.d2i(self.angle_pGDMinimap), ((function() if rotateMarker then return layer.gdObject:Angle() else return 0 end end)()))) + 2147483648) % 4294967296 - 2147483648)
            i = i + (1)
            end
        end
end


function GDMinimap:finish()
        self.count_pGDMinimap = self.used_pGDMinimap
end


function GDMinimap:line(x1, y1, x2, y2, rgb)
        local length = math.max(1, math.max(((math.abs((((x2 - x1) + 2147483648) % 4294967296 - 2147483648)) + 2147483648) % 4294967296 - 2147483648), ((math.abs((((y2 - y1) + 2147483648) % 4294967296 - 2147483648)) + 2147483648) % 4294967296 - 2147483648)))
        for i = 0, length do
            local x = (((JR.add(x1, math.floor((((((x2 - x1) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * (i + 0.0) / (length + 0.0) + 0.5))) + 2147483648) % 4294967296 - 2147483648)
            local y = (((JR.add(y1, math.floor((((((y2 - y1) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * (i + 0.0) / (length + 0.0) + 0.5))) + 2147483648) % 4294967296 - 2147483648)
            if x >= 0 and x < self.width_pGDMinimap and y >= 0 and y < self.height_pGDMinimap then
                self.pixels_pGDMinimap[luau_imul(y, self.width_pGDMinimap) + x + 1] = JR.bor((0xff000000 - 0x100000000), rgb)
            end
        end
end


function GDMinimap:paint(graphics, left, top)
        if self.width_pGDMinimap <= 0 or self.height_pGDMinimap <= 0 then
            return
        end
        if (self.pixels_pGDMinimap.n or #self.pixels_pGDMinimap) ~= luau_imul(self.width_pGDMinimap, self.height_pGDMinimap) then
            self.pixels_pGDMinimap = java_typed_array("I", java_new_array(0, luau_imul(self.width_pGDMinimap, self.height_pGDMinimap)))
        else
            Arrays.fill(self.pixels_pGDMinimap, 0)
        end
        local cx = luau_idiv(self.width_pGDMinimap, 2)
        local cy = luau_idiv(self.height_pGDMinimap, 2)
        if self.speed_pGDMinimap ~= 0.0 then
            self:line(cx, cy, (((cx + JR.d2i((self.radiusX_pGDMinimap * math.cos(math.rad(self.sweep_pGDMinimap))))) + 2147483648) % 4294967296 - 2147483648), (((cy + JR.d2i((self.radiusY_pGDMinimap * math.sin(math.rad(self.sweep_pGDMinimap))))) + 2147483648) % 4294967296 - 2147483648), 0x55bb99)
        end
        do
            local i = 0
            while i < self.count_pGDMinimap do
            local dot = self.dots_pGDMinimap:get(i)
            local x = (((cx + dot[1]) + 2147483648) % 4294967296 - 2147483648)
            local y = (((cy + dot[2]) + 2147483648) % 4294967296 - 2147483648)
            local r = dot[4]
            if dot[5] == 0 or dot[5] == 4 then
                for row = (((-(r)) + 2147483648) % 4294967296 - 2147483648), r do
                    local extent = (function() if dot[5] == 4 then return r else return JR.d2i(math.sqrt((((luau_imul(r, r) - luau_imul(row, row)) + 2147483648) % 4294967296 - 2147483648))) end end)()
                    self:line((((x - extent) + 2147483648) % 4294967296 - 2147483648), (((y + row) + 2147483648) % 4294967296 - 2147483648), (((x + extent) + 2147483648) % 4294967296 - 2147483648), (((y + row) + 2147483648) % 4294967296 - 2147483648), dot[3])
                end
            else
                local sides = (function() if dot[5] == 8 then return 4 else return dot[5] end end)()
                local previousX = x
                local previousY = y
                for point = 0, sides do
                    local angle = math.rad((dot[6] + 0.0) + (point + 0.0) * 360.0 / (sides + 0.0))
                    local radius = (function() if sides == 10 and (math.fmod(point, 2) + 0) == 1 then return luau_idiv(r, 2) else return r end end)()
                    local nextX = (((x + JR.toint(math.floor((radius + 0.0) * math.cos(angle) + 0.5))) + 2147483648) % 4294967296 - 2147483648)
                    local nextY = (((y + JR.toint(math.floor((radius + 0.0) * math.sin(angle) + 0.5))) + 2147483648) % 4294967296 - 2147483648)
                    if point > 0 then
                        self:line(previousX, previousY, nextX, nextY, dot[3])
                    end
                    previousX = nextX
                    previousY = nextY
                end
            end
            i = i + (1)
            end
        end
        graphics:drawRGB(self.pixels_pGDMinimap, 0, self.width_pGDMinimap, left, top, self.width_pGDMinimap, self.height_pGDMinimap, true)
end

GDMinimap.NONE = GDMinimap.new()

return GDMinimap

