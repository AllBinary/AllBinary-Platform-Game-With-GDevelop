--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPhysicsJoints = {}
JR.loaded["org.allbinary.game.canvas.GDPhysicsJoints"] = GDPhysicsJoints

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Boolean = JR.java_lazy("java.lang.Boolean")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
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
        return math.rad(degrees)
end


function GDPhysicsJoints.axis(owner, degrees)
        local angle = math.rad(degrees) - owner:getAngle()
        return Vec2.of(math.cos(angle), math.sin(angle))
end


-- throws Exception
function GDPhysicsJoints.position(action, index, scale)
        return Vec2.of(action:n(index) / scale, action:n((((index + 1) + 2147483648) % 4294967296 - 2147483648)) / scale)
end


-- throws Exception
function GDPhysicsJoints.create(type, a, b, data, scale)
        local first = GDPhysicsJoints.position(data, 2, scale)
        local second = GDPhysicsJoints.position(data, 5, scale)
        local localA = a:getLocalPoint(first)
        local localB = b:getLocalPoint(second)
        local result = nil
        if (("Physics2::AddDistanceJoint") == type) then
            local distance = DistanceJointDef.new()
            distance:initialize(a, b, first, second)
            if data:n(7) > 0.0 then
                distance.length = JR.d2i(data:n(7) / scale)
            end
            distance.frequencyHz = (math.max(0, data:n(8)) + 0.0)
            distance.dampingRatio = (function() if data:p(9):length() == 0 then return 1 else return (math.max(0, data:n(9)) + 0.0) end end)()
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
            pivot.maxMotorTorque = (math.max(0, data:n(13)) + 0.0)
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
            slider.maxMotorForce = (math.max(0, data:n(14)) + 0.0)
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
            wheel.dampingRatio = (math.max(0, data:n(9)) + 0.0)
            wheel.enableMotor = GDPhysicsJoints.enabled(data:p(10))
            wheel.motorSpeed = GDPhysicsJoints.angle(data:n(11))
            wheel.maxMotorTorque = (math.max(0, data:n(12)) + 0.0)
            result = wheel
        elseif (("Physics2::AddWeldJoint") == type) then
            local weld = WeldJointDef.new()
            weld.localAnchorA:set(localA)
            weld.localAnchorB:set(localB)
            weld.referenceAngle = GDPhysicsJoints.angle(data:n(7))
            weld.frequencyHz = (function() if data:n(8) > 0.0 then return data:n(8) else return 1 end end)()
            weld.dampingRatio = (math.max(0, data:n(9)) + 0.0)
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
            friction.maxForce = (math.max(0, data:n(7)) + 0.0)
            friction.maxTorque = (math.max(0, data:n(8)) + 0.0)
            result = friction
        else
            error(require("java.lang.IllegalArgumentException").new(type), 0)
        end
        result.bodyA = a
        result.bodyB = b
        result.collideConnected = GDPhysicsJoints.enabled(data:p((((data:parameterCount() - 2) + 2147483648) % 4294967296 - 2147483648)))
        return result
end

return GDPhysicsJoints

