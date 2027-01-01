--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPhysicsJointSettings = {}
JR.loaded["org.allbinary.game.canvas.GDPhysicsJointSettings"] = GDPhysicsJointSettings

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Double = JR.java_lazy("java.lang.Double")
local Math = JR.java_lazy("java.lang.Math")
local HashMap = java_lazy("java.util.HashMap")
local Vec2 = java_lazy("org.jbox2d.common.Vec2")
local Joint = java_lazy("org.jbox2d.dynamics.joints.Joint")
local DistanceJoint = java_lazy("org.jbox2d.dynamics.joints.DistanceJoint")
local FrictionJoint = java_lazy("org.jbox2d.dynamics.joints.FrictionJoint")
local GearJoint = java_lazy("org.jbox2d.dynamics.joints.GearJoint")
local MouseJoint = java_lazy("org.jbox2d.dynamics.joints.MouseJoint")
local PrismaticJoint = java_lazy("org.jbox2d.dynamics.joints.PrismaticJoint")
local PulleyJoint = java_lazy("org.jbox2d.dynamics.joints.PulleyJoint")
local RevoluteJoint = java_lazy("org.jbox2d.dynamics.joints.RevoluteJoint")
local RopeJoint = java_lazy("org.jbox2d.dynamics.joints.RopeJoint")
local WeldJoint = java_lazy("org.jbox2d.dynamics.joints.WeldJoint")
local WheelJoint = java_lazy("org.jbox2d.dynamics.joints.WheelJoint")

local function java_instanceof_interface(interface, wanted, depth)
    interface = java_real(interface)
    if interface == wanted then return true end
    if type(interface) ~= "table" or depth > 32 then return false end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_instanceof_interface(each, wanted, depth + 1) then return true end end
    end
    return false
end

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local interfaces = rawget(metatable, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_instanceof_interface(each, class, 0) then return true end end
        end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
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

-- Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
-- class table GDPhysicsJointSettings is declared before the requires
GDPhysicsJointSettings.__index = GDPhysicsJointSettings
GDPhysicsJointSettings.className = "GDPhysicsJointSettings"
GDPhysicsJointSettings.javaClassName = "org.allbinary.game.canvas.GDPhysicsJointSettings"

function GDPhysicsJointSettings._jinit(self)
    return self
end

function GDPhysicsJointSettings.new()
    return GDPhysicsJointSettings._jinit(setmetatable({}, GDPhysicsJointSettings))
end


function GDPhysicsJointSettings.axisAngle(axis)
        return math.deg(math.atan(axis.y, axis.x))
end


function GDPhysicsJointSettings.id(joints, joint)
        for java_i_N66097, key in JR.each(joints:keySet()) do
            if rawequal(joint, joints:get(key)) then
                return key
            end
        end
        return 0
end


function GDPhysicsJointSettings.read(joints, joint, property, scale, inverseDt)
        if java_instanceof(joint, DistanceJoint) then
            local current = joint
            if (("DistanceJointDampingRatio") == property) then
                return current:getDampingRatio()
            end
            if (("DistanceJointFrequency") == property) then
                return current:getFrequency()
            end
            if (("DistanceJointLength") == property) then
                return current:getLength() * scale
            end
            return 0.0
        end
        if java_instanceof(joint, RevoluteJoint) then
            local current = joint
            if (("RevoluteJointReferenceAngle") == property) then
                return math.deg(current:getReferenceAngle())
            end
            if (("RevoluteJointAngle") == property) then
                return math.deg(current:getJointAngle())
            end
            if (("RevoluteJointSpeed") == property) then
                return math.deg(current:getJointSpeed())
            end
            if (("RevoluteJointMinAngle") == property) then
                return math.deg(current:getLowerLimit())
            end
            if (("RevoluteJointMaxAngle") == property) then
                return math.deg(current:getUpperLimit())
            end
            if (("RevoluteJointMaxMotorTorque") == property) then
                return current:getMaxMotorTorque()
            end
            if (("RevoluteJointMotorTorque") == property) then
                return current:getMotorTorque(inverseDt)
            end
            if (("RevoluteJointMotorSpeed") == property) then
                return math.deg(current:getMotorSpeed())
            end
            if (("RevoluteJointMotorEnabled") == property) then
                return ((function() if current:isMotorEnabled() then return 1 else return 0 end end)() + 0.0)
            end
            if (("RevoluteJointLimitsEnabled") == property) then
                return ((function() if current:isLimitEnabled() then return 1 else return 0 end end)() + 0.0)
            end
            return 0.0
        end
        if java_instanceof(joint, PrismaticJoint) then
            local current = joint
            if (("PrismaticJointAxisAngle") == property) then
                return GDPhysicsJointSettings.axisAngle(current:getLocalAxisA())
            end
            if (("PrismaticJointSpeed") == property) then
                return current:getJointSpeed() * scale
            end
            if (("PrismaticJointTranslation") == property) then
                return current:getJointTranslation() * scale
            end
            if (("PrismaticJointReferenceAngle") == property) then
                return math.deg(current:getReferenceAngle())
            end
            if (("PrismaticJointMinTranslation") == property) then
                return current:getLowerLimit() * scale
            end
            if (("PrismaticJointMaxTranslation") == property) then
                return current:getUpperLimit() * scale
            end
            if (("PrismaticJointMotorForce") == property) then
                return current:getMotorForce(inverseDt)
            end
            if (("PrismaticJointMotorSpeed") == property) then
                return current:getMotorSpeed() * scale
            end
            if (("PrismaticJointMaxMotorForce") == property) then
                return current:getMaxMotorForce()
            end
            if (("PrismaticJointMotorEnabled") == property) then
                return ((function() if current:isMotorEnabled() then return 1 else return 0 end end)() + 0.0)
            end
            if (("PrismaticJointLimitsEnabled") == property) then
                return ((function() if current:isLimitEnabled() then return 1 else return 0 end end)() + 0.0)
            end
            return 0.0
        end
        if java_instanceof(joint, PulleyJoint) then
            local current = joint
            if (("PulleyJointFirstLength") == property) then
                return current:getLengthA() * scale
            end
            if (("PulleyJointSecondLength") == property) then
                return current:getLengthB() * scale
            end
            if (("PulleyJointFirstGroundAnchorX") == property) then
                return current:getGroundAnchorA().x * scale
            end
            if (("PulleyJointFirstGroundAnchorY") == property) then
                return current:getGroundAnchorA().y * scale
            end
            if (("PulleyJointSecondGroundAnchorX") == property) then
                return current:getGroundAnchorB().x * scale
            end
            if (("PulleyJointSecondGroundAnchorY") == property) then
                return current:getGroundAnchorB().y * scale
            end
            if (("PulleyJointRatio") == property) then
                return current:getRatio()
            end
            return 0.0
        end
        if java_instanceof(joint, GearJoint) then
            local current = joint
            if (("GearJointRatio") == property) then
                return current:getRatio()
            end
            if (("GearJointFirstJoint") == property) then
                return GDPhysicsJointSettings.id(joints, current:getJoint1())
            end
            if (("GearJointSecondJoint") == property) then
                return GDPhysicsJointSettings.id(joints, current:getJoint2())
            end
            return 0.0
        end
        if java_instanceof(joint, MouseJoint) then
            local current = joint
            if (("MouseJointTargetX") == property) then
                return current:getTarget().x * scale
            end
            if (("MouseJointTargetY") == property) then
                return current:getTarget().y * scale
            end
            if (("MouseJointMaxForce") == property) then
                return current:getMaxForce()
            end
            if (("MouseJointFrequency") == property) then
                return current:getFrequency()
            end
            if (("MouseJointDampingRatio") == property) then
                return current:getDampingRatio()
            end
            return 0.0
        end
        if java_instanceof(joint, WheelJoint) then
            local current = joint
            if (("WheelJointAxisAngle") == property) then
                return GDPhysicsJointSettings.axisAngle(current:getLocalAxisA())
            end
            if (("WheelJointTranslation") == property) then
                return current:getJointTranslation() * scale
            end
            if (("WheelJointSpeed") == property) then
                return math.deg(current:getJointSpeed())
            end
            if (("WheelJointMaxMotorTorque") == property) then
                return current:getMaxMotorTorque()
            end
            if (("WheelJointMotorTorque") == property) then
                return current:getMotorTorque(inverseDt)
            end
            if (("WheelJointMotorSpeed") == property) then
                return math.deg(current:getMotorSpeed())
            end
            if (("WheelJointFrequency") == property) then
                return current:getSpringFrequencyHz()
            end
            if (("WheelJointDampingRatio") == property) then
                return current:getSpringDampingRatio()
            end
            if (("WheelJointMotorEnabled") == property) then
                return ((function() if current:isMotorEnabled() then return 1 else return 0 end end)() + 0.0)
            end
            return 0.0
        end
        if java_instanceof(joint, FrictionJoint) then
            local current = joint
            if (("FrictionJointMaxForce") == property) then
                return current:getMaxForce()
            end
            if (("FrictionJointMaxTorque") == property) then
                return current:getMaxTorque()
            end
            return 0.0
        end
        if java_instanceof(joint, RopeJoint) then
            local current = joint
            if (("RopeJointMaxLength") == property) then
                return current:getMaxLength() * scale
            end
            return 0.0
        end
        if java_instanceof(joint, WeldJoint) then
            local current = joint
            if (("WeldJointReferenceAngle") == property) then
                return math.deg(current:getReferenceAngle())
            end
            if (("WeldJointFrequency") == property) then
                return current:getFrequency()
            end
            if (("WeldJointDampingRatio") == property) then
                return current:getDampingRatio()
            end
            return 0.0
        end
        return 0.0
end


function GDPhysicsJointSettings.update(joint, property, value, scale)
        if (value ~= value) or (math.abs(value) == math.huge) then
            return
        end
        local v = value
        if java_instanceof(joint, DistanceJoint) then
            local target = joint
            if (property == "DistanceJointLength") and v > 0.0 then
                target:setLength(v / scale)
            elseif (property == "DistanceJointFrequency") and v >= 0.0 then
                target:setFrequency(v)
            elseif (property == "DistanceJointDampingRatio") and v >= 0.0 then
                target:setDampingRatio(v)
            end
        elseif java_instanceof(joint, RevoluteJoint) then
            local target = joint
            if (property == "RevoluteJointMaxMotorTorque") and v >= 0.0 then
                target:setMaxMotorTorque(v)
            elseif (property == "RevoluteJointMotorSpeed") then
                target:setMotorSpeed(math.rad(value))
            end
        elseif java_instanceof(joint, PrismaticJoint) then
            local target = joint
            if (property == "PrismaticJointMaxMotorForce") and v >= 0.0 then
                target:setMaxMotorForce(v)
            elseif (property == "PrismaticJointMotorSpeed") then
                target:setMotorSpeed(v / scale)
            end
        elseif java_instanceof(joint, MouseJoint) then
            local target = joint
            if (property == "MouseJointFrequency") and v >= 0.0 then
                target:setFrequency(v)
            elseif (property == "MouseJointDampingRatio") and v >= 0.0 then
                target:setDampingRatio(v)
            elseif (property == "MouseJointMaxForce") and v >= 0.0 then
                target:setMaxForce(v)
            end
        elseif java_instanceof(joint, WheelJoint) then
            local target = joint
            if (property == "WheelJointFrequency") and v >= 0.0 then
                target:setSpringFrequencyHz(v)
            elseif (property == "WheelJointDampingRatio") and v >= 0.0 then
                target:setSpringDampingRatio(v)
            elseif (property == "WheelJointMaxMotorTorque") and v >= 0.0 then
                target:setMaxMotorTorque(v)
            elseif (property == "WheelJointMotorSpeed") then
                target:setMotorSpeed(math.rad(value))
            end
        elseif java_instanceof(joint, WeldJoint) then
            local target = joint
            if (property == "WeldJointFrequency") and v >= 0.0 then
                target:setFrequency(v)
            elseif (property == "WeldJointDampingRatio") and v >= 0.0 then
                target:setDampingRatio(v)
            end
        elseif java_instanceof(joint, FrictionJoint) then
            local target = joint
            if (property == "FrictionJointMaxTorque") and v >= 0.0 then
                target:setMaxTorque(v)
            elseif (property == "FrictionJointMaxForce") and v >= 0.0 then
                target:setMaxForce(v)
            end
        elseif java_instanceof(joint, GearJoint) and (property == "GearJointRatio") then
            local _ = (joint):setRatio(v)
        elseif java_instanceof(joint, RopeJoint) and (property == "RopeJointMaxLength") and v > 0.0 then
            local _ = (joint):setMaxLength(v / scale)
        end
end

return GDPhysicsJointSettings

