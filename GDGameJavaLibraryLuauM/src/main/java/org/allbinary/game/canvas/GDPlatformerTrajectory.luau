--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPlatformerTrajectory = {}
JR.loaded["org.allbinary.game.canvas.GDPlatformerTrajectory"] = GDPlatformerTrajectory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Math = JR.java_lazy("java.lang.Math")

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
        if gravity <= 0.0 then
            return -(speed) * time
        end
        local fallTime = math.min(time, maxFall / gravity)
        local falling = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime)
        local held = math.min(time, sustain)
        local decay = math.min(time - held, speed / gravity)
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0
end


function GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)
        if gravity <= 0.0 then
            return 0.0
        end
        if speed <= math.min(maxFall, gravity * sustain) then
            return speed / gravity
        end
        local peak = (sustain + speed / gravity) / 2.0
        if peak <= maxFall / gravity then
            return peak
        end
        return sustain + (speed - maxFall) / gravity
end


function GDPlatformerTrajectory.speedForHeight(height, sustain, gravity, maxFall)
        if gravity <= 0.0 then
            return 0.0
        end
        local energy = 2 * math.abs(height) * gravity
        local heldSpeed = math.sqrt(energy)
        local change = gravity * sustain
        if heldSpeed <= math.min(change, maxFall) then
            return heldSpeed
        end
        local common = math.sqrt(2.0 * (change * change + energy))
        if common <= 2.0 * maxFall then
            return common - change
        end
        return maxFall - change + math.sqrt(math.max(0, change * change + energy - maxFall * maxFall))
end


function GDPlatformerTrajectory.crossingTime(y, descending, sustain, speed, gravity, maxFall)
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
        local right = (function() if descending then return math.max(sustain + speed / gravity, maxFall / gravity) else return peak end end)()
        if descending then
            local terminalY = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall)
            if y >= terminalY then
                return right + (y - terminalY) / maxFall
            end
        end
        for i = 0, 48 - 1 do
            local middle = (left + right) / 2.0
            if (GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending then
                left = middle
            else
                right = middle
            end
        end
        return (left + right) / 2.0
end

return GDPlatformerTrajectory

