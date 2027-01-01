-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDHedgehogMotion = {}
package.loaded["org.allbinary.game.canvas.GDHedgehogMotion"] = GDHedgehogMotion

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
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- Fixed-step ground and air motion on a Tiled polygon profile. 
-- class table GDHedgehogMotion is declared before the requires
GDHedgehogMotion.__index = GDHedgehogMotion
GDHedgehogMotion.className = "GDHedgehogMotion"
GDHedgehogMotion.javaClassName = "org.allbinary.game.canvas.GDHedgehogMotion"
local Body = {}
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

local Profile = {}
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
                    edge[i + 1] = require("java.lang.Integer").parseInt(string.sub(encoded, (index) + 1, end_))
                    index = (((end_ + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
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
            x = x + 0.0
            bottom = bottom + 0.0
            above = above + 0.0
            below = below + 0.0
            local nearest = (require("java.lang.Double").POSITIVE_INFINITY + 0.0)
            for i = 0, self.edges_pProfile:size() - 1 do
                do
                local edge = self.edges_pProfile:get(i)
                if x < (edge[1] + 0.0) or x >= (edge[3] + 0.0) then
                    goto continue_N66595
                end
                local y = (edge[2] + 0.0) + (x - (edge[1] + 0.0)) * (((((edge[4] - edge[2]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) / (((((edge[3] - edge[1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0)
                if bottom - above <= y and y <= bottom + below then
                    nearest = java_fmin(nearest, y)
                end
                end
                ::continue_N66595::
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
        value = value + 0.0
        target = target + 0.0
        change = change + 0.0
        return (function() if value < target then return java_fmin(target, value + change) else return java_fmax(target, value - change) end end)()
end


-- throws Exception
function GDHedgehogMotion:step(layer, state, profile, milliseconds, name, controls, gravity, jump, maxSpeed, fallLimit, acceleration, airAcceleration, friction, braking, jumpReducer, originToFoot, sensor)
        gravity = gravity + 0.0
        jump = jump + 0.0
        maxSpeed = maxSpeed + 0.0
        fallLimit = fallLimit + 0.0
        acceleration = acceleration + 0.0
        airAcceleration = airAcceleration + 0.0
        friction = friction + 0.0
        braking = braking + 0.0
        jumpReducer = jumpReducer + 0.0
        originToFoot = originToFoot + 0.0
        sensor = sensor + 0.0
        local body = self:body(layer)
        local anyType = layer.gdObject
        local foot = (anyType.height + 0.0)
        if controls then
            body.left = (function(a, b) return a or b end)(body.left, (state:held("Left")))
            body.right = (function(a, b) return a or b end)(body.right, (state:held("Right")))
            body.jump = (function(a, b) return a or b end)(body.jump, (state:held("Space")))
        end
        if not rawequal(java_round_l(body.x), layer:getXP()) or not rawequal(java_round_l(body.y), layer:getYP()) then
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
        local steps = math.max(1, java_int(math.ceil((math.min(100, milliseconds) + 0.0) / 8.0)))
        local dt = (math.min(100, milliseconds) + 0.0) * 0.001 / (steps + 0.0)
        for i = 0, steps - 1 do
            local bottom = body.y + foot
            local rate = (function() if body.grounded then return ((function() if rawequal(direction, 0) then return friction else return ((function() if body.vx * (direction + 0.0) < 0.0 then return braking else return acceleration end end)()) end end)()) else return airAcceleration end end)()
            if not rawequal(direction, 0) or body.grounded then
                body.vx = GDHedgehogMotion.approach(body.vx, (direction + 0.0) * maxSpeed, rate * dt)
            end
            if body.grounded and body.jump and not (body.previousJump) then
                body.vy = -(jump)
                body.grounded = false
            end
            local dx = body.vx * dt
            body.x = body.x + (dx)
            body.vy = java_fmin(fallLimit, body.vy + gravity * dt)
            local dy = body.vy * dt
            local snap = (function() if body.grounded then return java_fmax(3, math.abs(dx) + 1.0) else return 1 end end)()
            local surface = profile:support(body.x + sensor, bottom, snap, java_fmax(snap, dy))
            if body.vy >= 0.0 and require("java.lang.Double").isFinite(surface) then
                body.y = surface - foot
                body.vy = 0.0
                body.grounded = true
            else
                body.grounded = false
                body.y = body.y + (dy)
            end
        end
        anyType:setX((((java_round_l(body.x)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        anyType:setY((((java_round_l(body.y)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        layer:updatePosition()
        local prefix = "__behavior." .. require("allbinary_java").to_string(name) .. "."
        state.variables:set(anyType, require("allbinary_java").to_string(prefix) .. "GroundSpeed", body.vx)
        state.variables:set(anyType, require("allbinary_java").to_string(prefix) .. "SpeedX", body.vx)
        state.variables:set(anyType, require("allbinary_java").to_string(prefix) .. "SpeedY", body.vy)
        state.variables:set(anyType, require("allbinary_java").to_string(prefix) .. "IsOnFloor", body.grounded)
        state.variables:set(anyType, require("allbinary_java").to_string(prefix) .. "IsJumping", not (body.grounded) and body.vy < 0.0)
        state.variables:set(anyType, require("allbinary_java").to_string(prefix) .. "IsLeftKeyPressed", body.left)
        state.variables:set(anyType, require("allbinary_java").to_string(prefix) .. "IsRightKeyPressed", body.right)
        body.previousJump = body.jump
        body.left = false
        body.right = false
        body.jump = false
end

return GDHedgehogMotion

