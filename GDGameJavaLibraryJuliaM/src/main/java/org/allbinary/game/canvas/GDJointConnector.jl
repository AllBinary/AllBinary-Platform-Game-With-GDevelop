# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.util.BasicArrayList

# Converts the JointConnector extension's marker sprites into Physics2 constraints. 
mutable struct GDJointConnector <: JObject
    joint_pGDJointConnector::Int32
    distance_pGDJointConnector::Float64
    frequency_pGDJointConnector::Float64
    damping_pGDJointConnector::Float64
    breakingForce_pGDJointConnector::Float64
    motor_pGDJointConnector::Bool
    speed_pGDJointConnector::Float64
    torque_pGDJointConnector::Float64
    limits_pGDJointConnector::Bool
    lower_pGDJointConnector::Float64
    upper_pGDJointConnector::Float64
    GDJointConnector() = new(Int32(0), 0.0, 0.0, 0.0, 0.0, false, 0.0, 0.0, false, 0.0, 0.0)
end

const GDJointConnector_IDValue = Ref{Any}(nothing)
const GDJointConnector_IDSet = Ref(false)
function staticGet_ID(::Type{GDJointConnector})
    if !GDJointConnector_IDSet[]
        GDJointConnector_IDSet[] = true
        GDJointConnector_IDValue[] = "JointID"
    end
    GDJointConnector_IDValue[]
end
function staticSet_ID(::Type{GDJointConnector}, value)
    GDJointConnector_IDSet[] = true
    GDJointConnector_IDValue[] = value
end
const GDJointConnector_WELD_FREQUENCYValue = Ref{Float64}(0.0)
const GDJointConnector_WELD_FREQUENCYSet = Ref(false)
function staticGet_WELD_FREQUENCY(::Type{GDJointConnector})
    if !GDJointConnector_WELD_FREQUENCYSet[]
        GDJointConnector_WELD_FREQUENCYSet[] = true
        GDJointConnector_WELD_FREQUENCYValue[] = 30.0
    end
    GDJointConnector_WELD_FREQUENCYValue[]
end
function staticSet_WELD_FREQUENCY(::Type{GDJointConnector}, value)
    GDJointConnector_WELD_FREQUENCYSet[] = true
    GDJointConnector_WELD_FREQUENCYValue[] = value
end
const GDJointConnector_WELD_DAMPINGValue = Ref{Float64}(0.0)
const GDJointConnector_WELD_DAMPINGSet = Ref(false)
function staticGet_WELD_DAMPING(::Type{GDJointConnector})
    if !GDJointConnector_WELD_DAMPINGSet[]
        GDJointConnector_WELD_DAMPINGSet[] = true
        GDJointConnector_WELD_DAMPINGValue[] = 1.0
    end
    GDJointConnector_WELD_DAMPINGValue[]
end
function staticSet_WELD_DAMPING(::Type{GDJointConnector}, value)
    GDJointConnector_WELD_DAMPINGSet[] = true
    GDJointConnector_WELD_DAMPINGValue[] = value
end

function initFieldsGDJointConnector(this::GDJointConnector)
    
    
    
    
    
    
    
    
    
    
    
    nothing
end

function initGDJointConnector(this::GDJointConnector)
    initFieldsGDJointConnector(this)
end

function newGDJointConnector()
    this = GDJointConnector()
    initGDJointConnector(this)
    this
end


function configure(this::GDJointConnector, distance, frequency, damping, breakingForce, motor, speed, torque, limits, lower, upper)
        distance = jAs(Float64, distance)
        frequency = jAs(Float64, frequency)
        damping = jAs(Float64, damping)
        breakingForce = jAs(Float64, breakingForce)
        speed = jAs(Float64, speed)
        torque = jAs(Float64, torque)
        lower = jAs(Float64, lower)
        upper = jAs(Float64, upper)
        this.distance_pGDJointConnector = distance
        this.frequency_pGDJointConnector = frequency
        this.damping_pGDJointConnector = damping
        this.breakingForce_pGDJointConnector = breakingForce
        this.motor_pGDJointConnector = motor
        this.speed_pGDJointConnector = speed
        this.torque_pGDJointConnector = torque
        this.limits_pGDJointConnector = limits
        this.lower_pGDJointConnector = lower
        this.upper_pGDJointConnector = upper
        nothing
end


function contains(::Type{GDJointConnector}, area::jOverloadType(:GDObject), point::jOverloadType(:GDObject))
        local angle::Float64 = jMath_toRadians(AllBinary.Angle(area))
        local cos::Float64 = jMath_cos(angle)
        local sin::Float64 = jMath_sin(angle)
        local dx::Float64 = jSub(AllBinary.CenterX(point), AllBinary.CenterX(area))
        local dy::Float64 = jSub(AllBinary.CenterY(point), AllBinary.CenterY(area))
        return Base.abs(dx * cos + dy * sin) <= jMul(area.width, 0.5) && Base.abs(dy * cos - dx * sin) <= jMul(area.height, 0.5)
end


function number(::Type{GDJointConnector}, value)
        value = jAs(Float64, value)
        return jstr(value)
end


function create(this::GDJointConnector, data::jOverloadType(:GDInstruction), operation, marker::jOverloadType(:GDGameLayer), first::jOverloadType(:GDGameLayer), second::jOverloadType(:GDGameLayer), commonAnchor)
        local a = (commonAnchor ? jConditionalAs(marker.gdObject, jConditionalType(jFieldType(marker, :gdObject), jFieldType(first, :gdObject))) : jConditionalAs(first.gdObject, jConditionalType(jFieldType(marker, :gdObject), jFieldType(first, :gdObject))))
        local b = (commonAnchor ? jConditionalAs(marker.gdObject, jConditionalType(jFieldType(marker, :gdObject), jFieldType(second, :gdObject))) : jConditionalAs(second.gdObject, jConditionalType(jFieldType(marker, :gdObject), jFieldType(second, :gdObject))))
        local x1 = jstr(AllBinary.CenterX(a))
        local y1 = jstr(AllBinary.CenterY(a))
        local x2 = jstr(AllBinary.CenterX(b))
        local y2 = jstr(AllBinary.CenterY(b))
        local angle = jstr(jSub(AllBinary.Angle(second.gdObject), AllBinary.Angle(first.gdObject)))
        local args = nothing
        local type_ = nothing
        let selector = operation
            if selector == "CreateRevoluteJoints"
                type_ = "Physics2::AddRevoluteJointBetweenTwoBodies"
                args = Any["", "", x1, y1, "", x2, y2, jstr(this.limits_pGDJointConnector), angle, AllBinary.number(GDJointConnector, this.lower_pGDJointConnector), AllBinary.number(GDJointConnector, this.upper_pGDJointConnector), jstr(this.motor_pGDJointConnector), AllBinary.number(GDJointConnector, this.speed_pGDJointConnector), AllBinary.number(GDJointConnector, this.torque_pGDJointConnector), "no", ""]
                nothing
            elseif selector == "CreateWeldJoints"
                type_ = "Physics2::AddWeldJoint"
                args = Any["", "", x1, y1, "", x2, y2, angle, AllBinary.number(GDJointConnector, staticGet_WELD_FREQUENCY(GDJointConnector)), AllBinary.number(GDJointConnector, staticGet_WELD_DAMPING(GDJointConnector)), "no", ""]
                nothing
            elseif selector == "CreateDistanceJoints"
                type_ = "Physics2::AddDistanceJoint"
                args = Any["", "", x1, y1, "", x2, y2, AllBinary.number(GDJointConnector, this.distance_pGDJointConnector), AllBinary.number(GDJointConnector, this.frequency_pGDJointConnector), AllBinary.number(GDJointConnector, this.damping_pGDJointConnector), "no", ""]
                nothing
            elseif selector == "CreateRopeJoints"
                type_ = "Physics2::AddRopeJoint"
                args = Any["", "", x1, y1, "", x2, y2, AllBinary.number(GDJointConnector, this.distance_pGDJointConnector), "no", ""]
                nothing
            else
                return (0 % Int32)
            end
        end
        local action = AllBinary.newGDInstruction(data.scene, data.game, jNewArray(Any, (0 % Int32), nothing), type_, false, args)
        return jAs(Int32, AllBinary.connect(AllBinary.physics(data.state), type_, first, second, action))
end


function connect(this::GDJointConnector, data::jOverloadType(:GDInstruction), operation, marker::jOverloadType(:GDGameLayer), bodies::jOverloadType(:ArrayList))
        if this.joint_pGDJointConnector != (0 % Int32) || AllBinary.isDestroyed(marker)
            return
        end
        local common::Bool = (operation == "CreateWeldJoints") || (operation == "CreateRevoluteJoints")
        local first = marker
        for candidate in jIterable(bodies)
            if candidate === first || candidate === marker || AllBinary.isDestroyed(candidate)
                continue
            end
            if !((common ? AllBinary.contains(GDJointConnector, candidate.gdObject, marker.gdObject) : AllBinary.contains(GDJointConnector, marker.gdObject, candidate.gdObject)))
                continue
            end
            if first === marker
                first = candidate
                AllBinary.link(GDInstruction, first, marker)
            else
                this.joint_pGDJointConnector = AllBinary.create(this, data, operation, marker, first, candidate, common)
                if this.joint_pGDJointConnector != (0 % Int32)
                    AllBinary.link(GDInstruction, candidate, marker)
                    AllBinary.set(data.variables, marker.gdObject, staticGet_ID(GDJointConnector), this.joint_pGDJointConnector)
                end
                break
            end
        end
        nothing
end


function update(this::GDJointConnector, data::jOverloadType(:GDInstruction), operation)
        let selector = operation
            if selector == "SetBreakingForce"
                this.breakingForce_pGDJointConnector = AllBinary.n(data, (2 % Int32))
                nothing
            elseif selector == "SetEnableMotor" || selector == "SetMotorEnabled"
                this.motor_pGDJointConnector = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (2 % Int32)))
                nothing
            elseif selector == "SetMotorStrength"
                this.torque_pGDJointConnector = AllBinary.n(data, (2 % Int32))
                nothing
            elseif selector == "SetMotorSpeed"
                this.speed_pGDJointConnector = AllBinary.n(data, (2 % Int32))
                nothing
            elseif selector == "SetEnableAngleLimits"
                this.limits_pGDJointConnector = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (2 % Int32)))
                nothing
            elseif selector == "SetClockwiseAngleLimit"
                this.upper_pGDJointConnector = AllBinary.n(data, (2 % Int32))
                nothing
            elseif selector == "SetCounterClockwiseAngleLimit"
                this.lower_pGDJointConnector = AllBinary.n(data, (2 % Int32))
                nothing
            elseif selector == "SetFrequency"
                this.frequency_pGDJointConnector = AllBinary.n(data, (2 % Int32))
                nothing
            elseif selector == "SetDampingRatio"
                this.damping_pGDJointConnector = AllBinary.n(data, (2 % Int32))
                nothing
            elseif selector == "SetMaxDistance"
                this.distance_pGDJointConnector = AllBinary.n(data, (2 % Int32))
                nothing
            elseif selector == "BreakJointIfNeeded"
                if this.joint_pGDJointConnector > (0 % Int32) && AllBinary.reactionForce(AllBinary.physics(data.state), this.joint_pGDJointConnector) >= this.breakingForce_pGDJointConnector
                    AllBinary.remove(AllBinary.physics(data.state), this.joint_pGDJointConnector)
                    this.joint_pGDJointConnector = -(1 % Int32)
                end
                nothing
            else
                return false
            end
        end
        return true
end


function execute(::Type{GDJointConnector}, data::jOverloadType(:GDInstruction), type_, picked, index)
        index = jAs(Int32, index)
        local operation = jSubstring(type_, jAdd(jLastIndexOf(type_, "::"), (2 % Int32)))
        if jStartsWith(operation, "Create")
            local bodies = AllBinary.newArrayList()
            AllBinary.collect(data, AllBinary.p(data, (1 % Int32)), bodies)
            AllBinary.collect(data, AllBinary.p(data, (3 % Int32)), data.selection)
            for marker in jIterable(data.selection)
                AllBinary.connect(AllBinary.jointConnector(data.state, marker), data, operation, marker, bodies)
            end
            return true
        end
        AllBinary.collect(data, AllBinary.p(data, (0 % Int32)), data.selection)
        if index >= (0 % Int32)
            return index < AllBinary.size(data.selection) && AllBinary.update(AllBinary.jointConnector(data.state, AllBinary.get(data.selection, index)), data, operation)
        end
        for marker in jIterable(picked)
            if marker !== nothing && AllBinary.contains(data.selection, marker)
                return AllBinary.update(AllBinary.jointConnector(data.state, marker), data, operation)
            end
        end
        for marker in jIterable(data.selection)
            if !AllBinary.update(AllBinary.jointConnector(data.state, marker), data, operation)
                return false
            end
        end
        return true
end

