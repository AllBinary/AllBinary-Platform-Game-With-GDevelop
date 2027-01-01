--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout

local GDTurret = {}
JR.loaded["org.allbinary.game.layout.GDTurret"] = GDTurret

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")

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

-- Per-instance aiming and post-event movement from the Turret behavior. 
-- class table GDTurret is declared before the requires
GDTurret.__index = GDTurret
GDTurret.className = "GDTurret"
GDTurret.javaClassName = "org.allbinary.game.layout.GDTurret"

function GDTurret:_init_fields()
    if self.name_f == nil then self.name_f = nil end
    if self.minimum_pGDTurret == nil then self.minimum_pGDTurret = 0.0 end
    if self.maximum_pGDTurret == nil then self.maximum_pGDTurret = 0.0 end
    if self.speedMax_pGDTurret == nil then self.speedMax_pGDTurret = 0.0 end
    if self.acceleration_pGDTurret == nil then self.acceleration_pGDTurret = 0.0 end
    if self.deceleration_pGDTurret == nil then self.deceleration_pGDTurret = 0.0 end
    if self.rotate_pGDTurret == nil then self.rotate_pGDTurret = false end
    if self.origin_pGDTurret == nil then self.origin_pGDTurret = 0.0 end
    if self.angle_f_pGDTurret == nil then self.angle_f_pGDTurret = 0.0 end
    if self.speed_pGDTurret == nil then self.speed_pGDTurret = 0.0 end
    if self.clockwise_pGDTurret == nil then self.clockwise_pGDTurret = false end
    if self.counterClockwise_pGDTurret == nil then self.counterClockwise_pGDTurret = false end
    if self.moved_pGDTurret == nil then self.moved_pGDTurret = false end
end


function GDTurret._jinit(self, name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
    GDTurret._init_fields(self)
        self.name_f = name
        self.minimum_pGDTurret = minimum
        self.maximum_pGDTurret = maximum
        self.speedMax_pGDTurret = speedMax
        self.acceleration_pGDTurret = acceleration
        self.deceleration_pGDTurret = deceleration
        self.rotate_pGDTurret = rotate
        self.angle_f_pGDTurret = self:limit((minimum + maximum) / 2.0)
        self.origin_pGDTurret = (minimum + maximum) / 2.0 - 180.0
    return self
end

function GDTurret.new(...)
    local self = setmetatable({}, GDTurret)
    GDTurret._jinit(self, ...)
    return self
end


function GDTurret.degrees(value)
        return value - 360.0 * math.floor(value / 360.0)
end


function GDTurret:limit(value)
        if self.minimum_pGDTurret == self.maximum_pGDTurret then
            return GDTurret.degrees(value)
        end
        if self.minimum_pGDTurret < self.maximum_pGDTurret then
            return math.max(self.minimum_pGDTurret, math.min(self.maximum_pGDTurret, value))
        end
        return value
end


function GDTurret:target(anyType, x, y)
        local direction = math.deg(math.atan(y - (anyType:Y() + 0.0), x - (anyType:X() + 0.0)))
        return JR.add(self.origin_pGDTurret, GDTurret.degrees(direction - self.origin_pGDTurret))
end


function GDTurret:angle()
        return self.angle_f_pGDTurret
end


function GDTurret:moving()
        return self.moved_pGDTurret
end


function GDTurret:moveClockwise()
        self.clockwise_pGDTurret = true
end


function GDTurret:moveCounterClockwise()
        self.counterClockwise_pGDTurret = true
end


function GDTurret:moveToward(anyType, x, y, margin)
        local target = self:target(anyType, x, y)
        if self.minimum_pGDTurret < self.maximum_pGDTurret then
            if self.angle_f_pGDTurret > target + margin then
                self:moveCounterClockwise()
            end
            if self.angle_f_pGDTurret < target - margin then
                self:moveClockwise()
            end
        elseif self.minimum_pGDTurret == self.maximum_pGDTurret then
            if GDTurret.degrees(180.0 + target - self.angle_f_pGDTurret) < 180.0 - margin then
                self:moveCounterClockwise()
            end
            if GDTurret.degrees(180.0 + self.angle_f_pGDTurret - target) < 180.0 - margin then
                self:moveClockwise()
            end
        end
end


function GDTurret:aimToward(layer, x, y)
        self:aim(layer, self:target(layer.gdObject, x, y))
end


function GDTurret:aim(layer, value)
        self.angle_f_pGDTurret = self:limit(value)
        if self.rotate_pGDTurret then
            layer.gdObject:setAngle((JR.band(JR.d2i(self.angle_f_pGDTurret) + 0x8000, 0xFFFF) - 0x8000), layer)
        end
end


function GDTurret:step(layer, elapsedMillis)
        local seconds = (elapsedMillis + 0.0) / 1000.0
        if self.clockwise_pGDTurret == self.counterClockwise_pGDTurret then
            if self.speed_pGDTurret > 0.0 then
                self.speed_pGDTurret = math.max(0, self.speed_pGDTurret - self.deceleration_pGDTurret * seconds)
            elseif self.speed_pGDTurret < 0.0 then
                self.speed_pGDTurret = math.min(0, self.speed_pGDTurret + self.deceleration_pGDTurret * seconds)
            end
        else
            self.speed_pGDTurret = self.speed_pGDTurret + (((function() if self.clockwise_pGDTurret then return self.acceleration_pGDTurret else return -(self.acceleration_pGDTurret) end end)()) * seconds)
            self.speed_pGDTurret = math.max(-(self.speedMax_pGDTurret), math.min(self.speedMax_pGDTurret, self.speed_pGDTurret))
        end
        self:aim(layer, self.angle_f_pGDTurret + self.speed_pGDTurret * seconds)
        self.moved_pGDTurret = self.speed_pGDTurret ~= 0.0
        self.clockwise_pGDTurret = false
        self.counterClockwise_pGDTurret = false
end

return GDTurret

