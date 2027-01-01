-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPhysicsJoints = {}
package.loaded["org.allbinary.game.canvas.GDPhysicsJoints"] = GDPhysicsJoints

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

local Vec2 = java_lazy("org.jbox2d.common.Vec2")
local Body = java_lazy("org.jbox2d.dynamics.Body")
local DistanceJointDef = java_lazy("org.jbox2d.dynamics.joints.DistanceJointDef")
local FrictionJointDef = java_lazy("org.jbox2d.dynamics.joints.FrictionJointDef")
local JointDef = java_lazy("org.jbox2d.dynamics.joints.JointDef")
local PrismaticJointDef = java_lazy("org.jbox2d.dynamics.joints.PrismaticJointDef")
local PulleyJointDef = java_lazy("org.jbox2d.dynamics.joints.PulleyJointDef")
local RevoluteJointDef = java_lazy("org.jbox2d.dynamics.joints.RevoluteJointDef")
local RopeJointDef = java_lazy("org.jbox2d.dynamics.joints.RopeJointDef")
local WeldJointDef = java_lazy("org.jbox2d.dynamics.joints.WeldJointDef")
local WheelJointDef = java_lazy("org.jbox2d.dynamics.joints.WheelJointDef")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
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

-- Build a constraint from the two independent world-space anchors supplied by Physics2. 
-- class table GDPhysicsJoints is declared before the requires
GDPhysicsJoints.__index = GDPhysicsJoints
GDPhysicsJoints.className = "GDPhysicsJoints"
GDPhysicsJoints.javaClassName = "org.allbinary.game.canvas.GDPhysicsJoints"


function GDPhysicsJoints._jinit(self)
    return self
end

function GDPhysicsJoints.new(...)
    local self = setmetatable({}, GDPhysicsJoints)
    GDPhysicsJoints._jinit(self, ...)
    return self
end


function GDPhysicsJoints.enabled(value)
        return (string.lower(("yes")) == string.lower(value)) or (("1") == value) or (string.lower(tostring(value)) == "true")
end


function GDPhysicsJoints.angle(degrees)
        degrees = degrees + 0.0
        return math.rad(degrees)
end


function GDPhysicsJoints.axis(owner, degrees)
        degrees = degrees + 0.0
        local angle = math.rad(degrees) - owner:getAngle()
        return Vec2.of(math.cos(angle), math.sin(angle))
end


-- throws Exception
function GDPhysicsJoints.position(action, index, scale)
        scale = scale + 0.0
        return Vec2.of(action:n(index) / scale, action:n((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) / scale)
end


-- throws Exception
function GDPhysicsJoints.create(type, a, b, data, scale)
        scale = scale + 0.0
        local first = GDPhysicsJoints.position(data, 2, scale)
        local second = GDPhysicsJoints.position(data, 5, scale)
        local localA = a:getLocalPoint(first)
        local localB = b:getLocalPoint(second)
        local result = nil
        if (("Physics2::AddDistanceJoint") == type) then
            local distance = DistanceJointDef.new()
            distance:initialize(a, b, first, second)
            if data:n(7) > 0.0 then
                distance.length = java_int(data:n(7) / scale)
            end
            distance.frequencyHz = java_fmax(0, data:n(8))
            distance.dampingRatio = (function() if rawequal(#data:p(9), 0) then return 1 else return java_fmax(0, data:n(9)) end end)()
            result = distance
        elseif (("Physics2::AddRevoluteJointBetweenTwoBodies") == type) then
            local pivot = RevoluteJointDef.new()
            pivot.localAnchorA:set(localA)
            pivot.localAnchorB:set(localB)
            pivot.enableLimit = GDPhysicsJoints.enabled(data:p(7))
            pivot.referenceAngle = GDPhysicsJoints.angle(data:n(8))
            pivot.lowerAngle = GDPhysicsJoints.angle(data:n(9))
            pivot.upperAngle = GDPhysicsJoints.angle(data:n(10))
            pivot.enableMotor = GDPhysicsJoints.enabled(data:p(11))
            pivot.motorSpeed = GDPhysicsJoints.angle(data:n(12))
            pivot.maxMotorTorque = java_fmax(0, data:n(13))
            result = pivot
        elseif (("Physics2::AddPrismaticJoint") == type) then
            local slider = PrismaticJointDef.new()
            slider.localAnchorA:set(localA)
            slider.localAnchorB:set(localB)
            slider.localAxisA:set(GDPhysicsJoints.axis(a, data:n(7)))
            slider.referenceAngle = GDPhysicsJoints.angle(data:n(8))
            slider.enableLimit = GDPhysicsJoints.enabled(data:p(9))
            slider.lowerTranslation = data:n(10) / scale
            slider.upperTranslation = data:n(11) / scale
            slider.enableMotor = GDPhysicsJoints.enabled(data:p(12))
            slider.motorSpeed = data:n(13) / scale
            slider.maxMotorForce = java_fmax(0, data:n(14))
            result = slider
        elseif (("Physics2::AddPulleyJoint") == type) then
            local pulley = PulleyJointDef.new()
            local ratio = data:n(13)
            pulley:initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (function() if ratio > 0.0 then return ratio else return 1 end end)())
            if data:n(11) > 0.0 then
                pulley.lengthA = data:n(11) / scale
            end
            if data:n(12) > 0.0 then
                pulley.lengthB = data:n(12) / scale
            end
            result = pulley
        elseif (("Physics2::AddWheelJoint") == type) then
            local wheel = WheelJointDef.new()
            wheel.localAnchorA:set(localA)
            wheel.localAnchorB:set(localB)
            wheel.localAxisA:set(GDPhysicsJoints.axis(a, data:n(7)))
            wheel.frequencyHz = (function() if data:n(8) > 0.0 then return data:n(8) else return 1 end end)()
            wheel.dampingRatio = java_fmax(0, data:n(9))
            wheel.enableMotor = GDPhysicsJoints.enabled(data:p(10))
            wheel.motorSpeed = GDPhysicsJoints.angle(data:n(11))
            wheel.maxMotorTorque = java_fmax(0, data:n(12))
            result = wheel
        elseif (("Physics2::AddWeldJoint") == type) then
            local weld = WeldJointDef.new()
            weld.localAnchorA:set(localA)
            weld.localAnchorB:set(localB)
            weld.referenceAngle = GDPhysicsJoints.angle(data:n(7))
            weld.frequencyHz = (function() if data:n(8) > 0.0 then return data:n(8) else return 1 end end)()
            weld.dampingRatio = java_fmax(0, data:n(9))
            result = weld
        elseif (("Physics2::AddRopeJoint") == type) then
            local rope = RopeJointDef.new()
            rope.localAnchorA:set(localA)
            rope.localAnchorB:set(localB)
            rope.maxLength = (function() if data:n(7) > 0.0 then return data:n(7) / scale else return second:sub(first):length() end end)()
            result = rope
        elseif (("Physics2::AddFrictionJoint") == type) then
            local friction = FrictionJointDef.new()
            friction.localAnchorA:set(localA)
            friction.localAnchorB:set(localB)
            friction.maxForce = java_fmax(0, data:n(7))
            friction.maxTorque = java_fmax(0, data:n(8))
            result = friction
        else
            error(require("java.lang.IllegalArgumentException").new(type), 0)
        end
        result.bodyA = a
        result.bodyB = b
        result.collideConnected = GDPhysicsJoints.enabled(data:p((((data:parameterCount() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        return result
end

return GDPhysicsJoints

