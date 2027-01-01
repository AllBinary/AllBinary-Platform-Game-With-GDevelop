--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDJointConnector = {}
JR.loaded["org.allbinary.game.canvas.GDJointConnector"] = GDJointConnector

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Double = JR.java_lazy("java.lang.Double")
local Boolean = JR.java_lazy("java.lang.Boolean")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
local GDPhysicsJoints = java_lazy("org.allbinary.game.canvas.GDPhysicsJoints")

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

-- Converts the JointConnector extension's marker sprites into Physics2 constraints. 
-- class table GDJointConnector is declared before the requires
GDJointConnector.__index = GDJointConnector
GDJointConnector.className = "GDJointConnector"
GDJointConnector.javaClassName = "org.allbinary.game.canvas.GDJointConnector"

function GDJointConnector:_init_fields()
    if self.joint_pGDJointConnector == nil then self.joint_pGDJointConnector = 0 end
    if self.distance_pGDJointConnector == nil then self.distance_pGDJointConnector = 0.0 end
    if self.frequency_pGDJointConnector == nil then self.frequency_pGDJointConnector = 0.0 end
    if self.damping_pGDJointConnector == nil then self.damping_pGDJointConnector = 0.0 end
    if self.breakingForce_pGDJointConnector == nil then self.breakingForce_pGDJointConnector = 0.0 end
    if self.motor_pGDJointConnector == nil then self.motor_pGDJointConnector = false end
    if self.speed_pGDJointConnector == nil then self.speed_pGDJointConnector = 0.0 end
    if self.torque_pGDJointConnector == nil then self.torque_pGDJointConnector = 0.0 end
    if self.limits_pGDJointConnector == nil then self.limits_pGDJointConnector = false end
    if self.lower_pGDJointConnector == nil then self.lower_pGDJointConnector = 0.0 end
    if self.upper_pGDJointConnector == nil then self.upper_pGDJointConnector = 0.0 end
end

function GDJointConnector._jinit(self)
    GDJointConnector._init_fields(self)
    return self
end

function GDJointConnector.new()
    return GDJointConnector._jinit(setmetatable({}, GDJointConnector))
end


function GDJointConnector:configure(distance, frequency, damping, breakingForce, motor, speed, torque, limits, lower, upper)
        self.distance_pGDJointConnector = distance
        self.frequency_pGDJointConnector = frequency
        self.damping_pGDJointConnector = damping
        self.breakingForce_pGDJointConnector = breakingForce
        self.motor_pGDJointConnector = motor
        self.speed_pGDJointConnector = speed
        self.torque_pGDJointConnector = torque
        self.limits_pGDJointConnector = limits
        self.lower_pGDJointConnector = lower
        self.upper_pGDJointConnector = upper
end


function GDJointConnector.contains(area, point)
        local angle = math.rad(area:Angle())
        local cos = math.cos(angle)
        local sin = math.sin(angle)
        local dx = ((((point:CenterX() - area:CenterX()) + 2147483648) % 4294967296 - 2147483648) + 0.0)
        local dy = ((((point:CenterY() - area:CenterY()) + 2147483648) % 4294967296 - 2147483648) + 0.0)
        return math.abs(dx * cos + dy * sin) <= (area.width + 0.0) * 0.5 and math.abs(dy * cos - dx * sin) <= (area.height + 0.0) * 0.5
end


function GDJointConnector.number(value)
        return tostring(value)
end


-- throws Exception
function GDJointConnector:create(data, operation, marker, first, second, commonAnchor)
        local a = (function() if commonAnchor then return marker.gdObject else return first.gdObject end end)()
        local b = (function() if commonAnchor then return marker.gdObject else return second.gdObject end end)()
        local x1 = tostring(a:CenterX())
        local y1 = tostring(a:CenterY())
        local x2 = tostring(b:CenterX())
        local y2 = tostring(b:CenterY())
        local angle = tostring(second.gdObject:Angle() - first.gdObject:Angle())
        local args = nil
        local type = nil
        do
            local switch_value = operation
            if switch_value == "CreateRevoluteJoints" then
                type = "Physics2::AddRevoluteJointBetweenTwoBodies"
                args = {"", "", x1, y1, "", x2, y2, tostring(self.limits_pGDJointConnector), angle, GDJointConnector.number(self.lower_pGDJointConnector), GDJointConnector.number(self.upper_pGDJointConnector), tostring(self.motor_pGDJointConnector), GDJointConnector.number(self.speed_pGDJointConnector), GDJointConnector.number(self.torque_pGDJointConnector), "no", ""}
                
            elseif switch_value == "CreateWeldJoints" then
                type = "Physics2::AddWeldJoint"
                args = {"", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(GDJointConnector.WELD_FREQUENCY), GDJointConnector.number(GDJointConnector.WELD_DAMPING), "no", ""}
                
            elseif switch_value == "CreateDistanceJoints" then
                type = "Physics2::AddDistanceJoint"
                args = {"", "", x1, y1, "", x2, y2, GDJointConnector.number(self.distance_pGDJointConnector), GDJointConnector.number(self.frequency_pGDJointConnector), GDJointConnector.number(self.damping_pGDJointConnector), "no", ""}
                
            elseif switch_value == "CreateRopeJoints" then
                type = "Physics2::AddRopeJoint"
                args = {"", "", x1, y1, "", x2, y2, GDJointConnector.number(self.distance_pGDJointConnector), "no", ""}
                
            else
                return 0
            end
        end
        local action = GDInstruction.new(data.scene, data.game, java_new_array(nil, 0), type, false, args)
        return data.state:physics():connect(type, first, second, action)
end


-- throws Exception
function GDJointConnector:connect(data, operation, marker, bodies)
        if self.joint_pGDJointConnector ~= 0 or marker:isDestroyed() then
            return
        end
        local common = (operation == "CreateWeldJoints") or (operation == "CreateRevoluteJoints")
        local first = marker
        for java_i_N69402, candidate in JR.each(bodies) do
            if rawequal(candidate, first) or rawequal(candidate, marker) or candidate:isDestroyed() then
                continue
            end
            if not ((function() if common then return GDJointConnector.contains(candidate.gdObject, marker.gdObject) else return GDJointConnector.contains(marker.gdObject, candidate.gdObject) end end)()) then
                continue
            end
            if rawequal(first, marker) then
                first = candidate
                GDInstruction.link(first, marker)
            else
                self.joint_pGDJointConnector = self:create(data, operation, marker, first, candidate, common)
                if self.joint_pGDJointConnector ~= 0 then
                    GDInstruction.link(candidate, marker)
                    data.variables:set(marker.gdObject, GDJointConnector.ID, self.joint_pGDJointConnector)
                end
                break
            end
        end
end


-- throws Exception
function GDJointConnector:update(data, operation)
        do
            local switch_value = operation
            if switch_value == "SetBreakingForce" then
                self.breakingForce_pGDJointConnector = data:n(2)
                
            elseif switch_value == "SetEnableMotor" or switch_value == "SetMotorEnabled" then
                self.motor_pGDJointConnector = GDPhysicsJoints.enabled(data:p(2))
                
            elseif switch_value == "SetMotorStrength" then
                self.torque_pGDJointConnector = data:n(2)
                
            elseif switch_value == "SetMotorSpeed" then
                self.speed_pGDJointConnector = data:n(2)
                
            elseif switch_value == "SetEnableAngleLimits" then
                self.limits_pGDJointConnector = GDPhysicsJoints.enabled(data:p(2))
                
            elseif switch_value == "SetClockwiseAngleLimit" then
                self.upper_pGDJointConnector = data:n(2)
                
            elseif switch_value == "SetCounterClockwiseAngleLimit" then
                self.lower_pGDJointConnector = data:n(2)
                
            elseif switch_value == "SetFrequency" then
                self.frequency_pGDJointConnector = data:n(2)
                
            elseif switch_value == "SetDampingRatio" then
                self.damping_pGDJointConnector = data:n(2)
                
            elseif switch_value == "SetMaxDistance" then
                self.distance_pGDJointConnector = data:n(2)
                
            elseif switch_value == "BreakJointIfNeeded" then
                if self.joint_pGDJointConnector > 0 and data.state:physics():reactionForce(self.joint_pGDJointConnector) >= self.breakingForce_pGDJointConnector then
                    data.state:physics():remove(self.joint_pGDJointConnector)
                    self.joint_pGDJointConnector = -(1)
                end
                
            else
                return false
            end
        end
        return true
end


-- throws Exception
function GDJointConnector.execute(data, type, picked, index)
        local operation = string.sub(type, (JR.add(type:lastIndexOf("::"), 2)) + 1)
        if (string.sub(operation, 1, #"Create") == "Create") then
            local bodies = ArrayList.new()
            data:collect(data:p(1), bodies)
            data:collect(data:p(3), data.selection)
            for java_i_N71438, marker in JR.each(data.selection) do
                data.state:jointConnector(marker):connect(data, operation, marker, bodies)
            end
            return true
        end
        data:collect(data:p(0), data.selection)
        if index >= 0 then
            return index < data.selection:size() and data.state:jointConnector(data.selection:get(index)):update(data, operation)
        end
        for java_i_N71813, marker in JR.each(picked) do
            if marker ~= nil and data.selection:contains(marker) then
                return data.state:jointConnector(marker):update(data, operation)
            end
        end
        for java_i_N71995, marker in JR.each(data.selection) do
            if not (data.state:jointConnector(marker):update(data, operation)) then
                return false
            end
        end
        return true
end

GDJointConnector.ID = "JointID"
GDJointConnector.WELD_FREQUENCY = 30.0
GDJointConnector.WELD_DAMPING = 1.0

return GDJointConnector

