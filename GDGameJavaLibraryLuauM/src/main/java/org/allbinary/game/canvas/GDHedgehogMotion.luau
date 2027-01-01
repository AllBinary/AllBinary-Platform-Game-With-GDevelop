--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDHedgehogMotion = {}
JR.loaded["org.allbinary.game.canvas.GDHedgehogMotion"] = GDHedgehogMotion

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Double = JR.java_lazy("java.lang.Double")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local IdentityHashMap = java_lazy("java.util.IdentityHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local Body, Profile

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

-- Fixed-step ground and air motion on a Tiled polygon profile. 
-- class table GDHedgehogMotion is declared before the requires
GDHedgehogMotion.__index = GDHedgehogMotion
GDHedgehogMotion.className = "GDHedgehogMotion"
GDHedgehogMotion.javaClassName = "org.allbinary.game.canvas.GDHedgehogMotion"
Body = {}
    Body.__index = Body
    Body.className = "Body"
    Body.javaClassName = "org.allbinary.game.canvas.GDHedgehogMotion$Body"
    GDHedgehogMotion.Body = Body

    function Body:_init_fields()
        if self.x == nil then self.x = 0.0 end
        if self.y == nil then self.y = 0.0 end
        if self.vx == nil then self.vx = 0.0 end
        if self.vy == nil then self.vy = 0.0 end
        if self.grounded == nil then self.grounded = false end
        if self.placed == nil then self.placed = false end
        if self.left == nil then self.left = false end
        if self.right == nil then self.right = false end
        if self.jump == nil then self.jump = false end
        if self.previousJump == nil then self.previousJump = false end
    end
    

    function Body._jinit(self, layer)
        Body._init_fields(self)
            self.x = (layer:getXP() + 0.0)
            self.y = (layer:getYP() + 0.0)
        return self
    end

    function Body.new(...)
        local self = setmetatable({}, Body)
        Body._jinit(self, ...)
        return self
    end

Profile = {}
    Profile.__index = Profile
    Profile.className = "Profile"
    Profile.javaClassName = "org.allbinary.game.canvas.GDHedgehogMotion$Profile"
    GDHedgehogMotion.Profile = Profile

    function Profile:_init_fields()
        self.edges_pProfile = ArrayList.new()
    end
    

    function Profile._jinit(self, encoded)
        Profile._init_fields(self)
            local index = 0
            while index < #encoded do
                local edge = java_typed_array("I", java_new_array(0, 4))
                for i = 0, (edge.n or #edge) - 1 do
                    local end_ = ((string.find(encoded, ",", (index) + 1, true) or 0) - 1)
                    edge[i + 1] = JR.parse_int(JR.parse_args(string.sub(encoded, (index) + 1, end_)))
                    index = (((end_ + 1) + 2147483648) % 4294967296 - 2147483648)
                end
                self.edges_pProfile:add(edge)
            end
        return self
    end

    function Profile.new(...)
        local self = setmetatable({}, Profile)
        Profile._jinit(self, ...)
        return self
    end
    

    function Profile:support(x, bottom, above, below)
            local nearest = require("java.lang.Double").POSITIVE_INFINITY
            do
                local i = 0
                while i < self.edges_pProfile:size() do
                local edge = self.edges_pProfile:get(i)
                if x < (edge[1] + 0.0) or x >= (edge[3] + 0.0) then
                    i = i + (1); continue
                end
                local y = (edge[2] + 0.0) + (x - (edge[1] + 0.0)) * (((((edge[4] - edge[2]) + 2147483648) % 4294967296 - 2147483648)) + 0.0) / (((((edge[3] - edge[1]) + 2147483648) % 4294967296 - 2147483648)) + 0.0)
                if bottom - above <= y and y <= bottom + below then
                    nearest = math.min(nearest, y)
                end
                i = i + (1)
                end
            end
            return nearest
    end


function GDHedgehogMotion:_init_fields()
    self.bodies_pGDHedgehogMotion = IdentityHashMap.new()
end

function GDHedgehogMotion._jinit(self)
    GDHedgehogMotion._init_fields(self)
    return self
end

function GDHedgehogMotion.new()
    return GDHedgehogMotion._jinit(setmetatable({}, GDHedgehogMotion))
end


function GDHedgehogMotion:body(layer)
        if not (self.bodies_pGDHedgehogMotion:containsKey(layer)) then
            self.bodies_pGDHedgehogMotion:put(layer, Body.new(layer))
        end
        return self.bodies_pGDHedgehogMotion:get(layer)
end


function GDHedgehogMotion:reset()
        self.bodies_pGDHedgehogMotion:clear()
end


function GDHedgehogMotion:control(layer, control)
        local body = self:body(layer)
        if (("Left") == control) then
            body.left = true
        elseif (("Right") == control) then
            body.right = true
        elseif (("Jump") == control) then
            body.jump = true
        end
end


function GDHedgehogMotion.approach(value, target, change)
        return (function() if value < target then return math.min(target, value + change) else return math.max(target, value - change) end end)()
end


-- throws Exception
function GDHedgehogMotion:step(layer, state, profile, milliseconds, name, controls, gravity, jump, maxSpeed, fallLimit, acceleration, airAcceleration, friction, braking, jumpReducer, originToFoot, sensor)
        local body = self:body(layer)
        local anyType = layer.gdObject
        local foot = (anyType.height + 0.0)
        if controls then
            body.left = JR.bor(body.left, (state:held("Left")))
            body.right = JR.bor(body.right, (state:held("Right")))
            body.jump = JR.bor(body.jump, (state:held("Space")))
        end
        if math.floor(body.x + 0.5) ~= layer:getXP() or math.floor(body.y + 0.5) ~= layer:getYP() then
            body.x = (layer:getXP() + 0.0)
            body.y = (layer:getYP() + 0.0)
            body.grounded = false
        end
        if not (body.placed) then
            body.y = body.y - (foot - originToFoot)
            body.placed = true
        end
        local direction = ((function() if body.right then return 1 else return 0 end end)()) - ((function() if body.left then return 1 else return 0 end end)())
        if not (body.jump) and body.previousJump and body.vy < -(jump) * jumpReducer then
            body.vy = -(jump) * jumpReducer
        end
        local steps = math.max(1, JR.d2i(math.ceil(math.min(100, milliseconds) / 8.0)))
        local dt = luau_ldiv(math.min(100, milliseconds) * 0.001, steps)
        for i = 0, steps - 1 do
            local bottom = body.y + foot
            local rate = (function() if body.grounded then return ((function() if direction == 0 then return friction else return ((function() if body.vx * (direction + 0.0) < 0.0 then return braking else return acceleration end end)()) end end)()) else return airAcceleration end end)()
            if direction ~= 0 or body.grounded then
                body.vx = GDHedgehogMotion.approach(body.vx, (direction + 0.0) * maxSpeed, rate * dt)
            end
            if body.grounded and body.jump and not (body.previousJump) then
                body.vy = -(jump)
                body.grounded = false
            end
            local dx = body.vx * dt
            body.x = body.x + (dx)
            body.vy = math.min(fallLimit, body.vy + gravity * dt)
            local dy = body.vy * dt
            local snap = (function() if body.grounded then return math.max(3, JR.add(math.abs(dx), 1)) else return 1 end end)()
            local surface = profile:support(body.x + sensor, bottom, snap, math.max(snap, dy))
            if body.vy >= 0.0 and require("java.lang.Double").isFinite(surface) then
                body.y = surface - foot
                body.vy = 0.0
                body.grounded = true
            else
                body.grounded = false
                body.y = body.y + (dy)
            end
        end
        anyType:setX(JR.toint(math.floor(body.x + 0.5)))
        anyType:setY(JR.toint(math.floor(body.y + 0.5)))
        layer:updatePosition()
        local prefix = "__behavior." .. JR.to_string(name) .. "."
        state.variables:set(anyType, JR.to_string(prefix) .. "GroundSpeed", body.vx)
        state.variables:set(anyType, JR.to_string(prefix) .. "SpeedX", body.vx)
        state.variables:set(anyType, JR.to_string(prefix) .. "SpeedY", body.vy)
        state.variables:set(anyType, JR.to_string(prefix) .. "IsOnFloor", body.grounded)
        state.variables:set(anyType, JR.to_string(prefix) .. "IsJumping", not (body.grounded) and body.vy < 0.0)
        state.variables:set(anyType, JR.to_string(prefix) .. "IsLeftKeyPressed", body.left)
        state.variables:set(anyType, JR.to_string(prefix) .. "IsRightKeyPressed", body.right)
        body.previousJump = body.jump
        body.left = false
        body.right = false
        body.jump = false
end

return GDHedgehogMotion

