# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
class GDPhysicsJointSettings
    

    def self.axisAngle(axis)
        return ((Math.atan2(axis.y, axis.x)) * 180 / Math::PI)
    end
    

    def self.id(joints, joint)
        (joints.keySet()).java_for_each do |key|
            if joint == joints.get(key)
                return (key).java_unbox
            end
        end
        return 0
    end
    

    def self.read(joints, joint, property, scale, inverseDt)
        scale = scale.to_f
        inverseDt = inverseDt.to_f
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::DistanceJoint)
            current = joint
            case property
            when "DistanceJointDampingRatio"
                    return current.getDampingRatio()
            when "DistanceJointFrequency"
                    return current.getFrequency()
            when "DistanceJointLength"
                    return current.getLength() * scale
            else
                    return 0.0
            end
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::RevoluteJoint)
            current = joint
            case property
            when "RevoluteJointReferenceAngle"
                    return ((current.getReferenceAngle()) * 180 / Math::PI)
            when "RevoluteJointAngle"
                    return ((current.getJointAngle()) * 180 / Math::PI)
            when "RevoluteJointSpeed"
                    return ((current.getJointSpeed()) * 180 / Math::PI)
            when "RevoluteJointMinAngle"
                    return ((current.getLowerLimit()) * 180 / Math::PI)
            when "RevoluteJointMaxAngle"
                    return ((current.getUpperLimit()) * 180 / Math::PI)
            when "RevoluteJointMaxMotorTorque"
                    return current.getMaxMotorTorque()
            when "RevoluteJointMotorTorque"
                    return current.getMotorTorque(inverseDt)
            when "RevoluteJointMotorSpeed"
                    return ((current.getMotorSpeed()) * 180 / Math::PI)
            when "RevoluteJointMotorEnabled"
                    return ((current.isMotorEnabled() ? 1 : 0)).to_f
            when "RevoluteJointLimitsEnabled"
                    return ((current.isLimitEnabled() ? 1 : 0)).to_f
            else
                    return 0.0
            end
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::PrismaticJoint)
            current = joint
            case property
            when "PrismaticJointAxisAngle"
                    return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            when "PrismaticJointSpeed"
                    return current.getJointSpeed() * scale
            when "PrismaticJointTranslation"
                    return current.getJointTranslation() * scale
            when "PrismaticJointReferenceAngle"
                    return ((current.getReferenceAngle()) * 180 / Math::PI)
            when "PrismaticJointMinTranslation"
                    return current.getLowerLimit() * scale
            when "PrismaticJointMaxTranslation"
                    return current.getUpperLimit() * scale
            when "PrismaticJointMotorForce"
                    return current.getMotorForce(inverseDt)
            when "PrismaticJointMotorSpeed"
                    return current.getMotorSpeed() * scale
            when "PrismaticJointMaxMotorForce"
                    return current.getMaxMotorForce()
            when "PrismaticJointMotorEnabled"
                    return ((current.isMotorEnabled() ? 1 : 0)).to_f
            when "PrismaticJointLimitsEnabled"
                    return ((current.isLimitEnabled() ? 1 : 0)).to_f
            else
                    return 0.0
            end
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::PulleyJoint)
            current = joint
            case property
            when "PulleyJointFirstLength"
                    return current.getLengthA() * scale
            when "PulleyJointSecondLength"
                    return current.getLengthB() * scale
            when "PulleyJointFirstGroundAnchorX"
                    return current.getGroundAnchorA().x * scale
            when "PulleyJointFirstGroundAnchorY"
                    return current.getGroundAnchorA().y * scale
            when "PulleyJointSecondGroundAnchorX"
                    return current.getGroundAnchorB().x * scale
            when "PulleyJointSecondGroundAnchorY"
                    return current.getGroundAnchorB().y * scale
            when "PulleyJointRatio"
                    return current.getRatio()
            else
                    return 0.0
            end
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::GearJoint)
            current = joint
            case property
            when "GearJointRatio"
                    return current.getRatio()
            when "GearJointFirstJoint"
                    return (GDPhysicsJointSettings.id(joints, current.getJoint1())).to_f
            when "GearJointSecondJoint"
                    return (GDPhysicsJointSettings.id(joints, current.getJoint2())).to_f
            else
                    return 0.0
            end
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::MouseJoint)
            current = joint
            case property
            when "MouseJointTargetX"
                    return current.getTarget().x * scale
            when "MouseJointTargetY"
                    return current.getTarget().y * scale
            when "MouseJointMaxForce"
                    return current.getMaxForce()
            when "MouseJointFrequency"
                    return current.getFrequency()
            when "MouseJointDampingRatio"
                    return current.getDampingRatio()
            else
                    return 0.0
            end
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::WheelJoint)
            current = joint
            case property
            when "WheelJointAxisAngle"
                    return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            when "WheelJointTranslation"
                    return current.getJointTranslation() * scale
            when "WheelJointSpeed"
                    return ((current.getJointSpeed()) * 180 / Math::PI)
            when "WheelJointMaxMotorTorque"
                    return current.getMaxMotorTorque()
            when "WheelJointMotorTorque"
                    return current.getMotorTorque(inverseDt)
            when "WheelJointMotorSpeed"
                    return ((current.getMotorSpeed()) * 180 / Math::PI)
            when "WheelJointFrequency"
                    return current.getSpringFrequencyHz()
            when "WheelJointDampingRatio"
                    return current.getSpringDampingRatio()
            when "WheelJointMotorEnabled"
                    return ((current.isMotorEnabled() ? 1 : 0)).to_f
            else
                    return 0.0
            end
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::FrictionJoint)
            current = joint
            case property
            when "FrictionJointMaxForce"
                    return current.getMaxForce()
            when "FrictionJointMaxTorque"
                    return current.getMaxTorque()
            else
                    return 0.0
            end
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::RopeJoint)
            current = joint
            case property
            when "RopeJointMaxLength"
                    return current.getMaxLength() * scale
            else
                    return 0.0
            end
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::WeldJoint)
            current = joint
            case property
            when "WeldJointReferenceAngle"
                    return ((current.getReferenceAngle()) * 180 / Math::PI)
            when "WeldJointFrequency"
                    return current.getFrequency()
            when "WeldJointDampingRatio"
                    return current.getDampingRatio()
            else
                    return 0.0
            end
        end
        return 0.0
    end
    

    def self.update(joint, property, value, scale)
        value = value.to_f
        scale = scale.to_f
        if !(Double.isFinite(value))
            return
        end
        v = value
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::DistanceJoint)
            target = joint
            if (property == "DistanceJointLength") && v > 0.0
                target.setLength(v / scale)
            elsif (property == "DistanceJointFrequency") && v >= 0.0
                target.setFrequency(v)
            elsif (property == "DistanceJointDampingRatio") && v >= 0.0
                target.setDampingRatio(v)
            end
        elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::RevoluteJoint)
            target = joint
            if (property == "RevoluteJointMaxMotorTorque") && v >= 0.0
                target.setMaxMotorTorque(v)
            elsif (property == "RevoluteJointMotorSpeed")
                target.setMotorSpeed(((value) * Math::PI / 180))
            end
        elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::PrismaticJoint)
            target = joint
            if (property == "PrismaticJointMaxMotorForce") && v >= 0.0
                target.setMaxMotorForce(v)
            elsif (property == "PrismaticJointMotorSpeed")
                target.setMotorSpeed(v / scale)
            end
        elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::MouseJoint)
            target = joint
            if (property == "MouseJointFrequency") && v >= 0.0
                target.setFrequency(v)
            elsif (property == "MouseJointDampingRatio") && v >= 0.0
                target.setDampingRatio(v)
            elsif (property == "MouseJointMaxForce") && v >= 0.0
                target.setMaxForce(v)
            end
        elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::WheelJoint)
            target = joint
            if (property == "WheelJointFrequency") && v >= 0.0
                target.setSpringFrequencyHz(v)
            elsif (property == "WheelJointDampingRatio") && v >= 0.0
                target.setSpringDampingRatio(v)
            elsif (property == "WheelJointMaxMotorTorque") && v >= 0.0
                target.setMaxMotorTorque(v)
            elsif (property == "WheelJointMotorSpeed")
                target.setMotorSpeed(((value) * Math::PI / 180))
            end
        elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::WeldJoint)
            target = joint
            if (property == "WeldJointFrequency") && v >= 0.0
                target.setFrequency(v)
            elsif (property == "WeldJointDampingRatio") && v >= 0.0
                target.setDampingRatio(v)
            end
        elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::FrictionJoint)
            target = joint
            if (property == "FrictionJointMaxTorque") && v >= 0.0
                target.setMaxTorque(v)
            elsif (property == "FrictionJointMaxForce") && v >= 0.0
                target.setMaxForce(v)
            end
        elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::GearJoint) && (property == "GearJointRatio")
            (joint).setRatio(v)
        elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::RopeJoint) && (property == "RopeJointMaxLength") && v > 0.0
            (joint).setMaxLength(v / scale)
        end
    end
end

module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Jbox2d; module Common; autoload :Vec2, "org/jbox2d/common/Vec2" unless const_defined?(:Vec2, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :Joint, "org/jbox2d/dynamics/joints/Joint" unless const_defined?(:Joint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :DistanceJoint, "org/jbox2d/dynamics/joints/DistanceJoint" unless const_defined?(:DistanceJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :FrictionJoint, "org/jbox2d/dynamics/joints/FrictionJoint" unless const_defined?(:FrictionJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :GearJoint, "org/jbox2d/dynamics/joints/GearJoint" unless const_defined?(:GearJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :MouseJoint, "org/jbox2d/dynamics/joints/MouseJoint" unless const_defined?(:MouseJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :PrismaticJoint, "org/jbox2d/dynamics/joints/PrismaticJoint" unless const_defined?(:PrismaticJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :PulleyJoint, "org/jbox2d/dynamics/joints/PulleyJoint" unless const_defined?(:PulleyJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :RevoluteJoint, "org/jbox2d/dynamics/joints/RevoluteJoint" unless const_defined?(:RevoluteJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :RopeJoint, "org/jbox2d/dynamics/joints/RopeJoint" unless const_defined?(:RopeJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :WeldJoint, "org/jbox2d/dynamics/joints/WeldJoint" unless const_defined?(:WeldJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :WheelJoint, "org/jbox2d/dynamics/joints/WheelJoint" unless const_defined?(:WheelJoint, false); end; end; end; end

end; end; end; end

