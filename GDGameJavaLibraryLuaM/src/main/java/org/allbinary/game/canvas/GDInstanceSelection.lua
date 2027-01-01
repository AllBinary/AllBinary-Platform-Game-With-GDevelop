-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDInstanceSelection = {}
package.loaded["org.allbinary.game.canvas.GDInstanceSelection"] = GDInstanceSelection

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
local IdentityHashMap = java_lazy("java.util.IdentityHashMap")
local Random = java_lazy("java.util.Random")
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

-- Picks are scoped by the generated condition/action IDs, including parent event picks. 
-- class table GDInstanceSelection is declared before the requires
GDInstanceSelection.__index = GDInstanceSelection
GDInstanceSelection.className = "GDInstanceSelection"
GDInstanceSelection.javaClassName = "org.allbinary.game.canvas.GDInstanceSelection"

function GDInstanceSelection:_init_fields()
    self.members_pGDInstanceSelection = IdentityHashMap.new()
end

function GDInstanceSelection._jinit(self)
    GDInstanceSelection._init_fields(self)
    return self
end

function GDInstanceSelection.new()
    return GDInstanceSelection._jinit(setmetatable({}, GDInstanceSelection))
end


function GDInstanceSelection:reset()
        self.members_pGDInstanceSelection:clear()
end


function GDInstanceSelection:include(layer)
        self.members_pGDInstanceSelection:put(layer, true)
end


function GDInstanceSelection:includes(layer)
        return require("allbinary_java").equals(true, self.members_pGDInstanceSelection:get(layer))
end


function GDInstanceSelection:consider(layer)
        if not (self.members_pGDInstanceSelection:containsKey(layer)) then
            self.members_pGDInstanceSelection:put(layer, false)
        end
end


function GDInstanceSelection:restrict(layers)
        for i = layers:size() - 1, 0, -1 do
            local layer = layers:get(i)
            if require("allbinary_java").equals(false, self.members_pGDInstanceSelection:get(layer)) then
                layers:remove(i)
            end
        end
end


-- throws Exception
function GDInstanceSelection:choose(layers, random)
        local live = 0
        for java_i_N66496, layer in require("allbinary_java").each(layers) do
            self:consider(layer)
            if not (layer:isDestroyed()) then
                live = (((live + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        if rawequal(live, 0) then
            return false
        end
        local index = random:nextInt(live)
        for java_i_N66706, layer in require("allbinary_java").each(layers) do
            if not (layer:isDestroyed()) and rawequal((function() local java_v = index index = (((java_v - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)(), 0) then
                self:include(layer)
                return true
            end
        end
        return false
end


-- throws Exception
function GDInstanceSelection:facing(subjects, targets, tolerance, inverted)
        tolerance = tolerance + 0.0
        local matched = false
        if not (inverted) then
            for java_i_N66996, layer in require("allbinary_java").each(targets) do
                self:consider(layer)
            end
        end
        for java_i_N67074, first in require("allbinary_java").each(subjects) do
            do
            self:consider(first)
            if first:isDestroyed() then
                goto continue_N67074
            end
            local subject = first.gdObject
            local x = (subject:X() + 0.0) + (subject.width + 0.0) * 0.5
            local y = (subject:Y() + 0.0) + (subject.height + 0.0) * 0.5
            local any = false
            for java_i_N67367, second in require("allbinary_java").each(targets) do
                do
                if rawequal(first, second) or second:isDestroyed() then
                    goto continue_N67367
                end
                local target = second.gdObject
                local dx = (target:X() + 0.0) + (target.width + 0.0) * 0.5 - x
                local dy = (target:Y() + 0.0) + (target.height + 0.0) * 0.5 - y
                local angle = math.deg(math.atan(dy, dx))
                local delta = (require("java.lang.Math").IEEEremainder((subject:Angle() + 0.0) - angle, 360.0) + 0.0)
                if math.abs(delta) <= tolerance * 0.5 then
                    any = true
                    if not (inverted) then
                        self:include(second)
                    end
                end
                end
                ::continue_N67367::
            end
            if not rawequal(any, inverted) then
                self:include(first)
                matched = true
            end
            end
            ::continue_N67074::
        end
        return matched
end

return GDInstanceSelection

