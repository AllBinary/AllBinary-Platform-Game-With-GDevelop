# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.jbox2d.common.Vec2
# java-import org.jbox2d.dynamics.Body
# java-import org.jbox2d.dynamics.joints.DistanceJointDef
# java-import org.jbox2d.dynamics.joints.FrictionJointDef
# java-import org.jbox2d.dynamics.joints.JointDef
# java-import org.jbox2d.dynamics.joints.PrismaticJointDef
# java-import org.jbox2d.dynamics.joints.PulleyJointDef
# java-import org.jbox2d.dynamics.joints.RevoluteJointDef
# java-import org.jbox2d.dynamics.joints.RopeJointDef
# java-import org.jbox2d.dynamics.joints.WeldJointDef
# java-import org.jbox2d.dynamics.joints.WheelJointDef

# Build a constraint from the two independent world-space anchors supplied by Physics2. 
mutable struct GDPhysicsJoints <: JObject
    GDPhysicsJoints() = new()
end


function initFieldsGDPhysicsJoints(this::GDPhysicsJoints)
    nothing
end


function initGDPhysicsJoints(this::GDPhysicsJoints)
        initFieldsGDPhysicsJoints(this)
        nothing
        nothing
end

function newGDPhysicsJoints()
    initializeJavaClass(GDPhysicsJoints)
    this = GDPhysicsJoints()
    initGDPhysicsJoints(this)
    this
end


function enabled(::Type{GDPhysicsJoints}, value)
        return jEqualsIgnoreCase("yes", value) || ("1" == value) || (value == "true")
end


function angle(::Type{GDPhysicsJoints}, degrees)
        degrees = jAs(Float64, degrees)
        return Float32(jMath_toRadians(degrees))
end


function axis(::Type{GDPhysicsJoints}, owner::jOverloadType(:Body), degrees)
        degrees = jAs(Float64, degrees)
        local angle::Float64 = jSub(jMath_toRadians(degrees), AllBinary.getAngle(owner))
        return AllBinary.of(Vec2, Float32(jMath_cos(angle)), Float32(jMath_sin(angle)))
end


function position(::Type{GDPhysicsJoints}, action::jOverloadType(:GDInstruction), index, scale)
        index = jAs(Int32, index)
        scale = jAs(Float32, scale)
        return AllBinary.of(Vec2, jDivide(Float32(AllBinary.n(action, index)), scale), jDivide(Float32(AllBinary.n(action, index + (1 % Int32))), scale))
end


function create(::Type{GDPhysicsJoints}, type_, a::jOverloadType(:Body), b::jOverloadType(:Body), data::jOverloadType(:GDInstruction), scale)
        scale = jAs(Float32, scale)
        local first = AllBinary.position(GDPhysicsJoints, data, (2 % Int32), scale)
        local second = AllBinary.position(GDPhysicsJoints, data, (5 % Int32), scale)
        local localA = AllBinary.getLocalPoint(a, first)
        local localB = AllBinary.getLocalPoint(b, second)
        local result = nothing
        if ("Physics2::AddDistanceJoint" == type_)
            local distance = AllBinary.newDistanceJointDef()
            AllBinary.initialize(distance, a, b, first, second)
            if AllBinary.n(data, (7 % Int32)) > (0 % Int32)
                distance.length = (jToInt32(jDivide(Float32(AllBinary.n(data, (7 % Int32))), scale)) % Int32)
            end
            distance.frequencyHz = Float32(Base.max((0 % Int32), AllBinary.n(data, (8 % Int32))))
            distance.dampingRatio = (AllBinary.length(AllBinary.p(data, (9 % Int32))) == (0 % Int32) ? 1.0f0 : Float32(Base.max((0 % Int32), AllBinary.n(data, (9 % Int32)))))
            result = distance
        elseif ("Physics2::AddRevoluteJointBetweenTwoBodies" == type_)
            local pivot = AllBinary.newRevoluteJointDef()
            AllBinary.set(pivot.localAnchorA, localA)
            AllBinary.set(pivot.localAnchorB, localB)
            pivot.enableLimit = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (7 % Int32)))
            pivot.referenceAngle = AllBinary.angle(GDPhysicsJoints, AllBinary.n(data, (8 % Int32)))
            pivot.lowerAngle = AllBinary.angle(GDPhysicsJoints, AllBinary.n(data, (9 % Int32)))
            pivot.upperAngle = AllBinary.angle(GDPhysicsJoints, AllBinary.n(data, (10 % Int32)))
            pivot.enableMotor = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (11 % Int32)))
            pivot.motorSpeed = AllBinary.angle(GDPhysicsJoints, AllBinary.n(data, (12 % Int32)))
            pivot.maxMotorTorque = Float32(Base.max((0 % Int32), AllBinary.n(data, (13 % Int32))))
            result = pivot
        elseif ("Physics2::AddPrismaticJoint" == type_)
            local slider = AllBinary.newPrismaticJointDef()
            AllBinary.set(slider.localAnchorA, localA)
            AllBinary.set(slider.localAnchorB, localB)
            AllBinary.set(slider.localAxisA, AllBinary.axis(GDPhysicsJoints, a, AllBinary.n(data, (7 % Int32))))
            slider.referenceAngle = AllBinary.angle(GDPhysicsJoints, AllBinary.n(data, (8 % Int32)))
            slider.enableLimit = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (9 % Int32)))
            slider.lowerTranslation = jDivide(Float32(AllBinary.n(data, (10 % Int32))), scale)
            slider.upperTranslation = jDivide(Float32(AllBinary.n(data, (11 % Int32))), scale)
            slider.enableMotor = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (12 % Int32)))
            slider.motorSpeed = jDivide(Float32(AllBinary.n(data, (13 % Int32))), scale)
            slider.maxMotorForce = Float32(Base.max((0 % Int32), AllBinary.n(data, (14 % Int32))))
            result = slider
        elseif ("Physics2::AddPulleyJoint" == type_)
            local pulley = AllBinary.newPulleyJointDef()
            local ratio::Float32 = Float32(AllBinary.n(data, (13 % Int32)))
            AllBinary.initialize(pulley, a, b, AllBinary.position(GDPhysicsJoints, data, (7 % Int32), scale), AllBinary.position(GDPhysicsJoints, data, (9 % Int32), scale), first, second, (ratio > 0.0f0 ? ratio : 1.0f0))
            if AllBinary.n(data, (11 % Int32)) > (0 % Int32)
                pulley.lengthA = jDivide(Float32(AllBinary.n(data, (11 % Int32))), scale)
            end
            if AllBinary.n(data, (12 % Int32)) > (0 % Int32)
                pulley.lengthB = jDivide(Float32(AllBinary.n(data, (12 % Int32))), scale)
            end
            result = pulley
        elseif ("Physics2::AddWheelJoint" == type_)
            local wheel = AllBinary.newWheelJointDef()
            AllBinary.set(wheel.localAnchorA, localA)
            AllBinary.set(wheel.localAnchorB, localB)
            AllBinary.set(wheel.localAxisA, AllBinary.axis(GDPhysicsJoints, a, AllBinary.n(data, (7 % Int32))))
            wheel.frequencyHz = (AllBinary.n(data, (8 % Int32)) > (0 % Int32) ? Float32(AllBinary.n(data, (8 % Int32))) : 1.0f0)
            wheel.dampingRatio = Float32(Base.max((0 % Int32), AllBinary.n(data, (9 % Int32))))
            wheel.enableMotor = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (10 % Int32)))
            wheel.motorSpeed = AllBinary.angle(GDPhysicsJoints, AllBinary.n(data, (11 % Int32)))
            wheel.maxMotorTorque = Float32(Base.max((0 % Int32), AllBinary.n(data, (12 % Int32))))
            result = wheel
        elseif ("Physics2::AddWeldJoint" == type_)
            local weld = AllBinary.newWeldJointDef()
            AllBinary.set(weld.localAnchorA, localA)
            AllBinary.set(weld.localAnchorB, localB)
            weld.referenceAngle = AllBinary.angle(GDPhysicsJoints, AllBinary.n(data, (7 % Int32)))
            weld.frequencyHz = (AllBinary.n(data, (8 % Int32)) > (0 % Int32) ? Float32(AllBinary.n(data, (8 % Int32))) : 1.0f0)
            weld.dampingRatio = Float32(Base.max((0 % Int32), AllBinary.n(data, (9 % Int32))))
            result = weld
        elseif ("Physics2::AddRopeJoint" == type_)
            local rope = AllBinary.newRopeJointDef()
            AllBinary.set(rope.localAnchorA, localA)
            AllBinary.set(rope.localAnchorB, localB)
            rope.maxLength = (AllBinary.n(data, (7 % Int32)) > (0 % Int32) ? jDivide(Float32(AllBinary.n(data, (7 % Int32))), scale) : Float32(AllBinary.length(AllBinary.sub(second, first))))
            result = rope
        elseif ("Physics2::AddFrictionJoint" == type_)
            local friction = AllBinary.newFrictionJointDef()
            AllBinary.set(friction.localAnchorA, localA)
            AllBinary.set(friction.localAnchorB, localB)
            friction.maxForce = Float32(Base.max((0 % Int32), AllBinary.n(data, (7 % Int32))))
            friction.maxTorque = Float32(Base.max((0 % Int32), AllBinary.n(data, (8 % Int32))))
            result = friction
        else
            throw(jNewException("IllegalArgumentException", type_))
        end
        result.bodyA = a
        result.bodyB = b
        result.collideConnected = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, jSub(AllBinary.parameterCount(data), (2 % Int32))))
        return result
end

