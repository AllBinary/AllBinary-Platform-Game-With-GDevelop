-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDAbsorbus = {}
package.loaded["org.allbinary.game.canvas.GDAbsorbus"] = GDAbsorbus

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

local ArrayList = java_lazy("java.util.ArrayList")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
local GDPhysicsWorld = java_lazy("org.allbinary.game.canvas.GDPhysicsWorld")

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

local function java_round_i(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    return (value // 1) | 0
end

local function java_round_l(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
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
        for java_i_N65861, candidate in require("allbinary_java").each(picked) do
            if not rawequal(candidate, nil) and candidates:contains(candidate) then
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
            for java_i_N66766, image in require("allbinary_java").each(targets) do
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
        local dx = ((((second.gdObject:CenterX() - first.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
        local dy = ((((second.gdObject:CenterY() - first.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
        local vx = (physics:velocity(first, true) + 0.0)
        local vy = (physics:velocity(first, false) + 0.0)
        local otherX = (physics:velocity(second, true) + 0.0)
        local otherY = (physics:velocity(second, false) + 0.0)
        if (action == "Absorbus::AreGoingNearer") then
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0
        end
        local diameter = (first.gdObject.width + 0.0)
        local other = (second.gdObject.width + 0.0)
        local reduced = java_fmax(0, 2.0 * require("java.lang.Math").hypot(dx, dy) - diameter)
        if reduced >= other or diameter <= 0.0 then
            return false
        end
        local original = diameter * diameter
        local transferred = other * other - reduced * reduced
        local total = original + transferred
        GDAbsorbus.resize(physics, first, (((java_round_l(math.sqrt(total))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        GDAbsorbus.resize(physics, second, (((java_round_l(reduced)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        physics:velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total)
        return true
end


-- throws Exception
function GDAbsorbus.center(layer, x, y)
        layer:setPosition((((layer:getXP() + x - layer.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((layer:getYP() + y - layer.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
        layer:updateGDObject(0)
end


-- throws Exception
function GDAbsorbus.resize(physics, layer, size)
        local anyType = layer.gdObject
        local x = anyType:CenterX()
        local y = anyType:CenterY()
        anyType.scaleX = anyType.scaleX * ((size + 0.0) / (math.max(1, anyType.width) + 0.0))
        anyType.scaleY = anyType.scaleY * ((size + 0.0) / (math.max(1, anyType.height) + 0.0))
        anyType:updateSize(size, size)
        layer:updateSize()
        layer:setScalable()
        GDAbsorbus.center(layer, x, y)
        physics:resizeCircle(layer, size)
end

GDAbsorbus.REFERENCE_DIAMETER = 124.0

return GDAbsorbus

