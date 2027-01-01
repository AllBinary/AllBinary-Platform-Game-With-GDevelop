-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPhysicsJointSettings = {}
package.loaded["org.allbinary.game.canvas.GDPhysicsJointSettings"] = GDPhysicsJointSettings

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
        for java_i_N66097, key in require("allbinary_java").each(joints:keySet()) do
            if rawequal(joint, joints:get(key)) then
                return key
            end
        end
        return 0
end


function GDPhysicsJointSettings.read(joints, joint, property, scale, inverseDt)
        scale = scale + 0.0
        inverseDt = inverseDt + 0.0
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
                return (current:getMaxMotorTorque() + 0.0)
            end
            if (("RevoluteJointMotorTorque") == property) then
                return (current:getMotorTorque(inverseDt) + 0.0)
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
                return (current:getJointSpeed() * scale + 0.0)
            end
            if (("PrismaticJointTranslation") == property) then
                return (current:getJointTranslation() * scale + 0.0)
            end
            if (("PrismaticJointReferenceAngle") == property) then
                return math.deg(current:getReferenceAngle())
            end
            if (("PrismaticJointMinTranslation") == property) then
                return (current:getLowerLimit() * scale + 0.0)
            end
            if (("PrismaticJointMaxTranslation") == property) then
                return (current:getUpperLimit() * scale + 0.0)
            end
            if (("PrismaticJointMotorForce") == property) then
                return (current:getMotorForce(inverseDt) + 0.0)
            end
            if (("PrismaticJointMotorSpeed") == property) then
                return (current:getMotorSpeed() * scale + 0.0)
            end
            if (("PrismaticJointMaxMotorForce") == property) then
                return (current:getMaxMotorForce() + 0.0)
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
                return (current:getLengthA() * scale + 0.0)
            end
            if (("PulleyJointSecondLength") == property) then
                return (current:getLengthB() * scale + 0.0)
            end
            if (("PulleyJointFirstGroundAnchorX") == property) then
                return (current:getGroundAnchorA().x * scale + 0.0)
            end
            if (("PulleyJointFirstGroundAnchorY") == property) then
                return (current:getGroundAnchorA().y * scale + 0.0)
            end
            if (("PulleyJointSecondGroundAnchorX") == property) then
                return (current:getGroundAnchorB().x * scale + 0.0)
            end
            if (("PulleyJointSecondGroundAnchorY") == property) then
                return (current:getGroundAnchorB().y * scale + 0.0)
            end
            if (("PulleyJointRatio") == property) then
                return (current:getRatio() + 0.0)
            end
            return 0.0
        end
        if java_instanceof(joint, GearJoint) then
            local current = joint
            if (("GearJointRatio") == property) then
                return (current:getRatio() + 0.0)
            end
            if (("GearJointFirstJoint") == property) then
                return (GDPhysicsJointSettings.id(joints, current:getJoint1()) + 0.0)
            end
            if (("GearJointSecondJoint") == property) then
                return (GDPhysicsJointSettings.id(joints, current:getJoint2()) + 0.0)
            end
            return 0.0
        end
        if java_instanceof(joint, MouseJoint) then
            local current = joint
            if (("MouseJointTargetX") == property) then
                return (current:getTarget().x * scale + 0.0)
            end
            if (("MouseJointTargetY") == property) then
                return (current:getTarget().y * scale + 0.0)
            end
            if (("MouseJointMaxForce") == property) then
                return (current:getMaxForce() + 0.0)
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
                return (current:getJointTranslation() * scale + 0.0)
            end
            if (("WheelJointSpeed") == property) then
                return math.deg(current:getJointSpeed())
            end
            if (("WheelJointMaxMotorTorque") == property) then
                return (current:getMaxMotorTorque() + 0.0)
            end
            if (("WheelJointMotorTorque") == property) then
                return (current:getMotorTorque(inverseDt) + 0.0)
            end
            if (("WheelJointMotorSpeed") == property) then
                return math.deg(current:getMotorSpeed())
            end
            if (("WheelJointFrequency") == property) then
                return (current:getSpringFrequencyHz() + 0.0)
            end
            if (("WheelJointDampingRatio") == property) then
                return (current:getSpringDampingRatio() + 0.0)
            end
            if (("WheelJointMotorEnabled") == property) then
                return ((function() if current:isMotorEnabled() then return 1 else return 0 end end)() + 0.0)
            end
            return 0.0
        end
        if java_instanceof(joint, FrictionJoint) then
            local current = joint
            if (("FrictionJointMaxForce") == property) then
                return (current:getMaxForce() + 0.0)
            end
            if (("FrictionJointMaxTorque") == property) then
                return (current:getMaxTorque() + 0.0)
            end
            return 0.0
        end
        if java_instanceof(joint, RopeJoint) then
            local current = joint
            if (("RopeJointMaxLength") == property) then
                return (current:getMaxLength() * scale + 0.0)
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
        value = value + 0.0
        scale = scale + 0.0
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
            ;(joint):setRatio(v)
        elseif java_instanceof(joint, RopeJoint) and (property == "RopeJointMaxLength") and v > 0.0 then
            ;(joint):setMaxLength(v / scale)
        end
end

return GDPhysicsJointSettings

