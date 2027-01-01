--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDAbsorbus = {}
JR.loaded["org.allbinary.game.canvas.GDAbsorbus"] = GDAbsorbus

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
local GDPhysicsWorld = java_lazy("org.allbinary.game.canvas.GDPhysicsWorld")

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

-- Native implementation of the supplied Absorbus event functions. 
-- class table GDAbsorbus is declared before the requires
GDAbsorbus.__index = GDAbsorbus
GDAbsorbus.className = "GDAbsorbus"
GDAbsorbus.javaClassName = "org.allbinary.game.canvas.GDAbsorbus"


function GDAbsorbus._jinit(self)
    return self
end

function GDAbsorbus.new(...)
    local self = setmetatable({}, GDAbsorbus)
    GDAbsorbus._jinit(self, ...)
    return self
end


function GDAbsorbus.selected(candidates, picked, slot, newest)
        if slot >= 0 and slot < (picked.n or #picked) and candidates:contains(picked[slot + 1]) then
            return picked[slot + 1]
        end
        for java_i_N65861, candidate in JR.each(picked) do
            if candidate ~= nil and candidates:contains(candidate) then
                return candidate
            end
        end
        return candidates:get((function() if newest then return candidates:size() - 1 else return 0 end end)())
end


-- throws Exception
function GDAbsorbus.execute(data, action, picked, sourceSlot, targetSlot)
        local place = (action == "Absorbus::PlaceImage")
        local remove = (action == "Absorbus::RemoveWithImage")
        local sources = ArrayList.new()
        local targets = ArrayList.new()
        data:collect(data:p(1), sources)
        data:collect(data:p((function() if place or remove then return 2 else return 3 end end)()), targets)
        if sources:isEmpty() or targets:isEmpty() then
            return false
        end
        local first = GDAbsorbus.selected(sources, picked, sourceSlot, place)
        if first:isDestroyed() then
            return false
        end
        if remove then
            local attached = false
            for java_i_N66766, image in JR.each(targets) do
                if not (image:isDestroyed()) and data.state:attached(image, first) then
                    image:setDestroyed(true)
                    attached = true
                end
            end
            if attached then
                first:setDestroyed(true)
            end
            return attached
        end
        local second = GDAbsorbus.selected(targets, picked, targetSlot, place)
        if rawequal(second, first) or second:isDestroyed() then
            return false
        end
        if place then
            local scale = (first.gdObject.width + 0.0) / GDAbsorbus.REFERENCE_DIAMETER
            second.gdObject.scaleX = scale
            second.gdObject.scaleY = scale
            second:setScalable()
            GDAbsorbus.center(second, first.gdObject:CenterX(), first.gdObject:CenterY())
            return true
        end
        local physics = data.state:physics()
        if not (physics:ready()) then
            return false
        end
        local dx = ((((second.gdObject:CenterX() - first.gdObject:CenterX()) + 2147483648) % 4294967296 - 2147483648) + 0.0)
        local dy = ((((second.gdObject:CenterY() - first.gdObject:CenterY()) + 2147483648) % 4294967296 - 2147483648) + 0.0)
        local vx = physics:velocity(first, true)
        local vy = physics:velocity(first, false)
        local otherX = physics:velocity(second, true)
        local otherY = physics:velocity(second, false)
        if (action == "Absorbus::AreGoingNearer") then
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0
        end
        local diameter = (first.gdObject.width + 0.0)
        local other = (second.gdObject.width + 0.0)
        local reduced = math.max(0, 2.0 * require("java.lang.Math").hypot(dx, dy) - diameter)
        if reduced >= other or diameter <= 0.0 then
            return false
        end
        local original = diameter * diameter
        local transferred = other * other - reduced * reduced
        local total = original + transferred
        GDAbsorbus.resize(physics, first, JR.toint(math.floor(math.sqrt(total) + 0.5)))
        GDAbsorbus.resize(physics, second, JR.toint(math.floor(reduced + 0.5)))
        physics:velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total)
        return true
end


-- throws Exception
function GDAbsorbus.center(layer, x, y)
        layer:setPosition((((layer:getXP() + x - layer.gdObject:CenterX()) + 2147483648) % 4294967296 - 2147483648), (((layer:getYP() + y - layer.gdObject:CenterY()) + 2147483648) % 4294967296 - 2147483648), layer:getZP())
        layer:updateGDObject(0)
end


-- throws Exception
function GDAbsorbus.resize(physics, layer, size)
        local anyType = layer.gdObject
        local x = anyType:CenterX()
        local y = anyType:CenterY()
        anyType.scaleX = anyType.scaleX * ((size + 0.0) / math.max(1, anyType.width))
        anyType.scaleY = anyType.scaleY * ((size + 0.0) / math.max(1, anyType.height))
        anyType:updateSize(size, size)
        layer:updateSize()
        layer:setScalable()
        GDAbsorbus.center(layer, x, y)
        physics:resizeCircle(layer, size)
end

GDAbsorbus.REFERENCE_DIAMETER = 124.0

return GDAbsorbus

