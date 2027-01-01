--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDInstanceSelection = {}
JR.loaded["org.allbinary.game.canvas.GDInstanceSelection"] = GDInstanceSelection

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Boolean = JR.java_lazy("java.lang.Boolean")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local IdentityHashMap = java_lazy("java.util.IdentityHashMap")
local Random = java_lazy("java.util.Random")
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
        for java_i_N66496, layer in JR.each(layers) do
            self:consider(layer)
            if not (layer:isDestroyed()) then
                live = (((live + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
        if live == 0 then
            return false
        end
        local index = random:nextInt(live)
        for java_i_N66706, layer in JR.each(layers) do
            if not (layer:isDestroyed()) and (function() local java_v = index index = (((java_v - (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() == 0 then
                self:include(layer)
                return true
            end
        end
        return false
end


-- throws Exception
function GDInstanceSelection:facing(subjects, targets, tolerance, inverted)
        local matched = false
        if not (inverted) then
            for java_i_N66996, layer in JR.each(targets) do
                self:consider(layer)
            end
        end
        for java_i_N67074, first in JR.each(subjects) do
            self:consider(first)
            if first:isDestroyed() then
                continue
            end
            local subject = first.gdObject
            local x = (subject:X() + 0.0) + (subject.width + 0.0) * 0.5
            local y = (subject:Y() + 0.0) + (subject.height + 0.0) * 0.5
            local any = false
            for java_i_N67367, second in JR.each(targets) do
                if rawequal(first, second) or second:isDestroyed() then
                    continue
                end
                local target = second.gdObject
                local dx = (target:X() + 0.0) + (target.width + 0.0) * 0.5 - x
                local dy = (target:Y() + 0.0) + (target.height + 0.0) * 0.5 - y
                local angle = math.deg(math.atan(dy, dx))
                local delta = require("java.lang.Math").IEEEremainder((subject:Angle() + 0.0) - angle, 360.0)
                if math.abs(delta) <= tolerance * 0.5 then
                    any = true
                    if not (inverted) then
                        self:include(second)
                    end
                end
            end
            if any ~= inverted then
                self:include(first)
                matched = true
            end
        end
        return matched
end

return GDInstanceSelection

