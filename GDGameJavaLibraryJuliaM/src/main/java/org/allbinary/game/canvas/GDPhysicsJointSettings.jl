# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.HashMap
# java-import org.jbox2d.common.Vec2
# java-import org.jbox2d.dynamics.joints.Joint
# java-import org.jbox2d.dynamics.joints.DistanceJoint
# java-import org.jbox2d.dynamics.joints.FrictionJoint
# java-import org.jbox2d.dynamics.joints.GearJoint
# java-import org.jbox2d.dynamics.joints.MouseJoint
# java-import org.jbox2d.dynamics.joints.PrismaticJoint
# java-import org.jbox2d.dynamics.joints.PulleyJoint
# java-import org.jbox2d.dynamics.joints.RevoluteJoint
# java-import org.jbox2d.dynamics.joints.RopeJoint
# java-import org.jbox2d.dynamics.joints.WeldJoint
# java-import org.jbox2d.dynamics.joints.WheelJoint

# Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
mutable struct GDPhysicsJointSettings <: JObject
    GDPhysicsJointSettings() = new()
end


function initFieldsGDPhysicsJointSettings(this::GDPhysicsJointSettings)
    nothing
end

function initGDPhysicsJointSettings(this::GDPhysicsJointSettings)
    initFieldsGDPhysicsJointSettings(this)
end

function newGDPhysicsJointSettings()
    this = GDPhysicsJointSettings()
    initGDPhysicsJointSettings(this)
    this
end


function axisAngle(::Type{GDPhysicsJointSettings}, axis::jOverloadType(:Vec2))
        return jMath_toDegrees(jMath_atan2(axis.y, axis.x))
end


function id(::Type{GDPhysicsJointSettings}, joints::jOverloadType(:HashMap), joint::jOverloadType(:Joint))
        for key in jIterable(AllBinary.keySet(joints))
            if joint === AllBinary.get(joints, key)
                return key
            end
        end
        return (0 % Int32)
end


function read(::Type{GDPhysicsJointSettings}, joints::jOverloadType(:HashMap), joint::jOverloadType(:Joint), property, scale, inverseDt)
        scale = jAs(Float32, scale)
        inverseDt = jAs(Float32, inverseDt)
        if Base.isa(joint, DistanceJoint)
            local current = (joint)
            if ("DistanceJointDampingRatio" == property)
                return jAs(Float64, AllBinary.getDampingRatio(current))
            end
            if ("DistanceJointFrequency" == property)
                return jAs(Float64, AllBinary.getFrequency(current))
            end
            if ("DistanceJointLength" == property)
                return jAs(Float64, jMul(AllBinary.getLength(current), scale))
            end
            return 0.0
        end
        if Base.isa(joint, RevoluteJoint)
            current = (joint)
            if ("RevoluteJointReferenceAngle" == property)
                return jMath_toDegrees(AllBinary.getReferenceAngle(current))
            end
            if ("RevoluteJointAngle" == property)
                return jMath_toDegrees(AllBinary.getJointAngle(current))
            end
            if ("RevoluteJointSpeed" == property)
                return jMath_toDegrees(AllBinary.getJointSpeed(current))
            end
            if ("RevoluteJointMinAngle" == property)
                return jMath_toDegrees(AllBinary.getLowerLimit(current))
            end
            if ("RevoluteJointMaxAngle" == property)
                return jMath_toDegrees(AllBinary.getUpperLimit(current))
            end
            if ("RevoluteJointMaxMotorTorque" == property)
                return jAs(Float64, AllBinary.getMaxMotorTorque(current))
            end
            if ("RevoluteJointMotorTorque" == property)
                return jAs(Float64, AllBinary.getMotorTorque(current, inverseDt))
            end
            if ("RevoluteJointMotorSpeed" == property)
                return jMath_toDegrees(AllBinary.getMotorSpeed(current))
            end
            if ("RevoluteJointMotorEnabled" == property)
                return Float64((AllBinary.isMotorEnabled(current) ? (1 % Int32) : (0 % Int32)))
            end
            if ("RevoluteJointLimitsEnabled" == property)
                return Float64((AllBinary.isLimitEnabled(current) ? (1 % Int32) : (0 % Int32)))
            end
            return 0.0
        end
        if Base.isa(joint, PrismaticJoint)
            current = (joint)
            if ("PrismaticJointAxisAngle" == property)
                return jAs(Float64, AllBinary.axisAngle(GDPhysicsJointSettings, AllBinary.getLocalAxisA(current)))
            end
            if ("PrismaticJointSpeed" == property)
                return jAs(Float64, jMul(AllBinary.getJointSpeed(current), scale))
            end
            if ("PrismaticJointTranslation" == property)
                return jAs(Float64, jMul(AllBinary.getJointTranslation(current), scale))
            end
            if ("PrismaticJointReferenceAngle" == property)
                return jMath_toDegrees(AllBinary.getReferenceAngle(current))
            end
            if ("PrismaticJointMinTranslation" == property)
                return jAs(Float64, jMul(AllBinary.getLowerLimit(current), scale))
            end
            if ("PrismaticJointMaxTranslation" == property)
                return jAs(Float64, jMul(AllBinary.getUpperLimit(current), scale))
            end
            if ("PrismaticJointMotorForce" == property)
                return jAs(Float64, AllBinary.getMotorForce(current, inverseDt))
            end
            if ("PrismaticJointMotorSpeed" == property)
                return jAs(Float64, jMul(AllBinary.getMotorSpeed(current), scale))
            end
            if ("PrismaticJointMaxMotorForce" == property)
                return jAs(Float64, AllBinary.getMaxMotorForce(current))
            end
            if ("PrismaticJointMotorEnabled" == property)
                return Float64((AllBinary.isMotorEnabled(current) ? (1 % Int32) : (0 % Int32)))
            end
            if ("PrismaticJointLimitsEnabled" == property)
                return Float64((AllBinary.isLimitEnabled(current) ? (1 % Int32) : (0 % Int32)))
            end
            return 0.0
        end
        if Base.isa(joint, PulleyJoint)
            current = (joint)
            if ("PulleyJointFirstLength" == property)
                return jAs(Float64, jMul(AllBinary.getLengthA(current), scale))
            end
            if ("PulleyJointSecondLength" == property)
                return jAs(Float64, jMul(AllBinary.getLengthB(current), scale))
            end
            if ("PulleyJointFirstGroundAnchorX" == property)
                return jAs(Float64, jMul(AllBinary.getGroundAnchorA(current).x, scale))
            end
            if ("PulleyJointFirstGroundAnchorY" == property)
                return jAs(Float64, jMul(AllBinary.getGroundAnchorA(current).y, scale))
            end
            if ("PulleyJointSecondGroundAnchorX" == property)
                return jAs(Float64, jMul(AllBinary.getGroundAnchorB(current).x, scale))
            end
            if ("PulleyJointSecondGroundAnchorY" == property)
                return jAs(Float64, jMul(AllBinary.getGroundAnchorB(current).y, scale))
            end
            if ("PulleyJointRatio" == property)
                return jAs(Float64, AllBinary.getRatio(current))
            end
            return 0.0
        end
        if Base.isa(joint, GearJoint)
            current = (joint)
            if ("GearJointRatio" == property)
                return jAs(Float64, AllBinary.getRatio(current))
            end
            if ("GearJointFirstJoint" == property)
                return jAs(Float64, AllBinary.id(GDPhysicsJointSettings, joints, AllBinary.getJoint1(current)))
            end
            if ("GearJointSecondJoint" == property)
                return jAs(Float64, AllBinary.id(GDPhysicsJointSettings, joints, AllBinary.getJoint2(current)))
            end
            return 0.0
        end
        if Base.isa(joint, MouseJoint)
            current = (joint)
            if ("MouseJointTargetX" == property)
                return jAs(Float64, jMul(AllBinary.getTarget(current).x, scale))
            end
            if ("MouseJointTargetY" == property)
                return jAs(Float64, jMul(AllBinary.getTarget(current).y, scale))
            end
            if ("MouseJointMaxForce" == property)
                return jAs(Float64, AllBinary.getMaxForce(current))
            end
            if ("MouseJointFrequency" == property)
                return jAs(Float64, AllBinary.getFrequency(current))
            end
            if ("MouseJointDampingRatio" == property)
                return jAs(Float64, AllBinary.getDampingRatio(current))
            end
            return 0.0
        end
        if Base.isa(joint, WheelJoint)
            current = (joint)
            if ("WheelJointAxisAngle" == property)
                return jAs(Float64, AllBinary.axisAngle(GDPhysicsJointSettings, AllBinary.getLocalAxisA(current)))
            end
            if ("WheelJointTranslation" == property)
                return jAs(Float64, jMul(AllBinary.getJointTranslation(current), scale))
            end
            if ("WheelJointSpeed" == property)
                return jMath_toDegrees(AllBinary.getJointSpeed(current))
            end
            if ("WheelJointMaxMotorTorque" == property)
                return jAs(Float64, AllBinary.getMaxMotorTorque(current))
            end
            if ("WheelJointMotorTorque" == property)
                return jAs(Float64, AllBinary.getMotorTorque(current, inverseDt))
            end
            if ("WheelJointMotorSpeed" == property)
                return jMath_toDegrees(AllBinary.getMotorSpeed(current))
            end
            if ("WheelJointFrequency" == property)
                return jAs(Float64, AllBinary.getSpringFrequencyHz(current))
            end
            if ("WheelJointDampingRatio" == property)
                return jAs(Float64, AllBinary.getSpringDampingRatio(current))
            end
            if ("WheelJointMotorEnabled" == property)
                return Float64((AllBinary.isMotorEnabled(current) ? (1 % Int32) : (0 % Int32)))
            end
            return 0.0
        end
        if Base.isa(joint, FrictionJoint)
            current = (joint)
            if ("FrictionJointMaxForce" == property)
                return jAs(Float64, AllBinary.getMaxForce(current))
            end
            if ("FrictionJointMaxTorque" == property)
                return jAs(Float64, AllBinary.getMaxTorque(current))
            end
            return 0.0
        end
        if Base.isa(joint, RopeJoint)
            current = (joint)
            if ("RopeJointMaxLength" == property)
                return jAs(Float64, jMul(AllBinary.getMaxLength(current), scale))
            end
            return 0.0
        end
        if Base.isa(joint, WeldJoint)
            current = (joint)
            if ("WeldJointReferenceAngle" == property)
                return jMath_toDegrees(AllBinary.getReferenceAngle(current))
            end
            if ("WeldJointFrequency" == property)
                return jAs(Float64, AllBinary.getFrequency(current))
            end
            if ("WeldJointDampingRatio" == property)
                return jAs(Float64, AllBinary.getDampingRatio(current))
            end
            return 0.0
        end
        return 0.0
end


function update(::Type{GDPhysicsJointSettings}, joint::jOverloadType(:Joint), property, value, scale)
        value = jAs(Float64, value)
        scale = jAs(Float32, scale)
        if AllBinary.isNaN(Double, value) || AllBinary.isInfinite(Double, value)
            return
        end
        local v::Float32 = Float32(value)
        if Base.isa(joint, DistanceJoint)
            target = (joint)
            if (property == "DistanceJointLength") && v > 0.0f0
                AllBinary.setLength(target, jDivide(v, scale))
            elseif (property == "DistanceJointFrequency") && v >= 0.0f0
                AllBinary.setFrequency(target, v)
            elseif (property == "DistanceJointDampingRatio") && v >= 0.0f0
                AllBinary.setDampingRatio(target, v)
            end
        elseif Base.isa(joint, RevoluteJoint)
            target = (joint)
            if (property == "RevoluteJointMaxMotorTorque") && v >= 0.0f0
                AllBinary.setMaxMotorTorque(target, v)
            elseif (property == "RevoluteJointMotorSpeed")
                AllBinary.setMotorSpeed(target, Float32(jMath_toRadians(value)))
            end
        elseif Base.isa(joint, PrismaticJoint)
            target = (joint)
            if (property == "PrismaticJointMaxMotorForce") && v >= 0.0f0
                AllBinary.setMaxMotorForce(target, v)
            elseif (property == "PrismaticJointMotorSpeed")
                AllBinary.setMotorSpeed(target, jDivide(v, scale))
            end
        elseif Base.isa(joint, MouseJoint)
            target = (joint)
            if (property == "MouseJointFrequency") && v >= 0.0f0
                AllBinary.setFrequency(target, v)
            elseif (property == "MouseJointDampingRatio") && v >= 0.0f0
                AllBinary.setDampingRatio(target, v)
            elseif (property == "MouseJointMaxForce") && v >= 0.0f0
                AllBinary.setMaxForce(target, v)
            end
        elseif Base.isa(joint, WheelJoint)
            target = (joint)
            if (property == "WheelJointFrequency") && v >= 0.0f0
                AllBinary.setSpringFrequencyHz(target, v)
            elseif (property == "WheelJointDampingRatio") && v >= 0.0f0
                AllBinary.setSpringDampingRatio(target, v)
            elseif (property == "WheelJointMaxMotorTorque") && v >= 0.0f0
                AllBinary.setMaxMotorTorque(target, v)
            elseif (property == "WheelJointMotorSpeed")
                AllBinary.setMotorSpeed(target, Float32(jMath_toRadians(value)))
            end
        elseif Base.isa(joint, WeldJoint)
            target = (joint)
            if (property == "WeldJointFrequency") && v >= 0.0f0
                AllBinary.setFrequency(target, v)
            elseif (property == "WeldJointDampingRatio") && v >= 0.0f0
                AllBinary.setDampingRatio(target, v)
            end
        elseif Base.isa(joint, FrictionJoint)
            local target = (joint)
            if (property == "FrictionJointMaxTorque") && v >= 0.0f0
                AllBinary.setMaxTorque(target, v)
            elseif (property == "FrictionJointMaxForce") && v >= 0.0f0
                AllBinary.setMaxForce(target, v)
            end
        elseif Base.isa(joint, GearJoint) && (property == "GearJointRatio")
            AllBinary.setRatio(((joint)), v)
        elseif Base.isa(joint, RopeJoint) && (property == "RopeJointMaxLength") && v > 0.0f0
            AllBinary.setMaxLength(((joint)), jDivide(v, scale))
        end
        nothing
end

