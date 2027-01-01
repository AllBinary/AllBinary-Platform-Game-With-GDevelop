-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPlatformerTrajectory = {}
package.loaded["org.allbinary.game.canvas.GDPlatformerTrajectory"] = GDPlatformerTrajectory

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

-- PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
-- class table GDPlatformerTrajectory is declared before the requires
GDPlatformerTrajectory.__index = GDPlatformerTrajectory
GDPlatformerTrajectory.className = "GDPlatformerTrajectory"
GDPlatformerTrajectory.javaClassName = "org.allbinary.game.canvas.GDPlatformerTrajectory"


function GDPlatformerTrajectory._jinit(self)
    return self
end

function GDPlatformerTrajectory.new(...)
    local self = setmetatable({}, GDPlatformerTrajectory)
    GDPlatformerTrajectory._jinit(self, ...)
    return self
end


function GDPlatformerTrajectory.jumpY(time, sustain, speed, gravity, maxFall)
        time = time + 0.0
        sustain = sustain + 0.0
        speed = speed + 0.0
        gravity = gravity + 0.0
        maxFall = maxFall + 0.0
        if gravity <= 0.0 then
            return -(speed) * time
        end
        local fallTime = java_fmin(time, maxFall / gravity)
        local falling = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime)
        local held = java_fmin(time, sustain)
        local decay = java_fmin(time - held, speed / gravity)
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0
end


function GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)
        sustain = sustain + 0.0
        speed = speed + 0.0
        gravity = gravity + 0.0
        maxFall = maxFall + 0.0
        if gravity <= 0.0 then
            return 0.0
        end
        if speed <= java_fmin(maxFall, gravity * sustain) then
            return speed / gravity
        end
        local peak = (sustain + speed / gravity) / 2.0
        if peak <= maxFall / gravity then
            return peak
        end
        return sustain + (speed - maxFall) / gravity
end


function GDPlatformerTrajectory.speedForHeight(height, sustain, gravity, maxFall)
        height = height + 0.0
        sustain = sustain + 0.0
        gravity = gravity + 0.0
        maxFall = maxFall + 0.0
        if gravity <= 0.0 then
            return 0.0
        end
        local energy = 2.0 * math.abs(height) * gravity
        local heldSpeed = math.sqrt(energy)
        local change = gravity * sustain
        if heldSpeed <= java_fmin(change, maxFall) then
            return heldSpeed
        end
        local common = math.sqrt(2.0 * (change * change + energy))
        if common <= 2.0 * maxFall then
            return common - change
        end
        return maxFall - change + math.sqrt(java_fmax(0, change * change + energy - maxFall * maxFall))
end


function GDPlatformerTrajectory.crossingTime(y, descending, sustain, speed, gravity, maxFall)
        y = y + 0.0
        sustain = sustain + 0.0
        speed = speed + 0.0
        gravity = gravity + 0.0
        maxFall = maxFall + 0.0
        if gravity <= 0.0 or maxFall <= 0.0 then
            return 0.0
        end
        local peak = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)
        if y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall) then
            return peak
        end
        if not (descending) and y >= 0.0 then
            return 0.0
        end
        local left = (function() if descending then return peak else return 0 end end)()
        local right = (function() if descending then return java_fmax(sustain + speed / gravity, maxFall / gravity) else return peak end end)()
        if descending then
            local terminalY = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall)
            if y >= terminalY then
                return right + (y - terminalY) / maxFall
            end
        end
        for i = 0, 48 - 1 do
            local middle = (left + right) / 2.0
            if rawequal((GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y), descending) then
                left = middle
            else
                right = middle
            end
        end
        return (left + right) / 2.0
end

return GDPlatformerTrajectory

