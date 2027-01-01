-- Generated Code Do Not Modify
-- package org.allbinary.game.layout

local GDTurret = {}
package.loaded["org.allbinary.game.layout.GDTurret"] = GDTurret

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
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")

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
        minimum = minimum + 0.0
        maximum = maximum + 0.0
        speedMax = speedMax + 0.0
        acceleration = acceleration + 0.0
        deceleration = deceleration + 0.0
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
        value = value + 0.0
        return value - 360.0 * math.floor(value / 360.0)
end


function GDTurret:limit(value)
        value = value + 0.0
        if rawequal(self.minimum_pGDTurret, self.maximum_pGDTurret) then
            return GDTurret.degrees(value)
        end
        if self.minimum_pGDTurret < self.maximum_pGDTurret then
            return java_fmax(self.minimum_pGDTurret, java_fmin(self.maximum_pGDTurret, value))
        end
        return value
end


function GDTurret:target(anyType, x, y)
        x = x + 0.0
        y = y + 0.0
        local direction = math.deg(math.atan(y - (anyType:Y() + 0.0), x - (anyType:X() + 0.0)))
        return self.origin_pGDTurret + GDTurret.degrees(direction - self.origin_pGDTurret)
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
        x = x + 0.0
        y = y + 0.0
        margin = margin + 0.0
        local target = self:target(anyType, x, y)
        if self.minimum_pGDTurret < self.maximum_pGDTurret then
            if self.angle_f_pGDTurret > target + margin then
                self:moveCounterClockwise()
            end
            if self.angle_f_pGDTurret < target - margin then
                self:moveClockwise()
            end
        elseif rawequal(self.minimum_pGDTurret, self.maximum_pGDTurret) then
            if GDTurret.degrees(180.0 + target - self.angle_f_pGDTurret) < 180.0 - margin then
                self:moveCounterClockwise()
            end
            if GDTurret.degrees(180.0 + self.angle_f_pGDTurret - target) < 180.0 - margin then
                self:moveClockwise()
            end
        end
end


function GDTurret:aimToward(layer, x, y)
        x = x + 0.0
        y = y + 0.0
        self:aim(layer, self:target(layer.gdObject, x, y))
end


function GDTurret:aim(layer, value)
        value = value + 0.0
        self.angle_f_pGDTurret = self:limit(value)
        if self.rotate_pGDTurret then
            layer.gdObject:setAngle(((java_int(self.angle_f_pGDTurret) + 0x8000 & 0xFFFF) - 0x8000), layer)
        end
end


function GDTurret:step(layer, elapsedMillis)
        local seconds = (elapsedMillis + 0.0) / 1000.0
        if rawequal(self.clockwise_pGDTurret, self.counterClockwise_pGDTurret) then
            if self.speed_pGDTurret > 0.0 then
                self.speed_pGDTurret = java_fmax(0, self.speed_pGDTurret - self.deceleration_pGDTurret * seconds)
            elseif self.speed_pGDTurret < 0.0 then
                self.speed_pGDTurret = java_fmin(0, self.speed_pGDTurret + self.deceleration_pGDTurret * seconds)
            end
        else
            self.speed_pGDTurret = self.speed_pGDTurret + (((function() if self.clockwise_pGDTurret then return self.acceleration_pGDTurret else return -(self.acceleration_pGDTurret) end end)()) * seconds)
            self.speed_pGDTurret = java_fmax(-(self.speedMax_pGDTurret), java_fmin(self.speedMax_pGDTurret, self.speed_pGDTurret))
        end
        self:aim(layer, self.angle_f_pGDTurret + self.speed_pGDTurret * seconds)
        self.moved_pGDTurret = not rawequal(self.speed_pGDTurret, 0.0)
        self.clockwise_pGDTurret = false
        self.counterClockwise_pGDTurret = false
end

return GDTurret

