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
            if ("DistanceJointDampingRatio" == property)
                return current.getDampingRatio()
            end
            if ("DistanceJointFrequency" == property)
                return current.getFrequency()
            end
            if ("DistanceJointLength" == property)
                return current.getLength() * scale
            end
            return 0.0
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::RevoluteJoint)
            current = joint
            if ("RevoluteJointReferenceAngle" == property)
                return ((current.getReferenceAngle()) * 180 / Math::PI)
            end
            if ("RevoluteJointAngle" == property)
                return ((current.getJointAngle()) * 180 / Math::PI)
            end
            if ("RevoluteJointSpeed" == property)
                return ((current.getJointSpeed()) * 180 / Math::PI)
            end
            if ("RevoluteJointMinAngle" == property)
                return ((current.getLowerLimit()) * 180 / Math::PI)
            end
            if ("RevoluteJointMaxAngle" == property)
                return ((current.getUpperLimit()) * 180 / Math::PI)
            end
            if ("RevoluteJointMaxMotorTorque" == property)
                return current.getMaxMotorTorque()
            end
            if ("RevoluteJointMotorTorque" == property)
                return current.getMotorTorque(inverseDt)
            end
            if ("RevoluteJointMotorSpeed" == property)
                return ((current.getMotorSpeed()) * 180 / Math::PI)
            end
            if ("RevoluteJointMotorEnabled" == property)
                return ((current.isMotorEnabled() ? 1 : 0)).to_f
            end
            if ("RevoluteJointLimitsEnabled" == property)
                return ((current.isLimitEnabled() ? 1 : 0)).to_f
            end
            return 0.0
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::PrismaticJoint)
            current = joint
            if ("PrismaticJointAxisAngle" == property)
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            end
            if ("PrismaticJointSpeed" == property)
                return current.getJointSpeed() * scale
            end
            if ("PrismaticJointTranslation" == property)
                return current.getJointTranslation() * scale
            end
            if ("PrismaticJointReferenceAngle" == property)
                return ((current.getReferenceAngle()) * 180 / Math::PI)
            end
            if ("PrismaticJointMinTranslation" == property)
                return current.getLowerLimit() * scale
            end
            if ("PrismaticJointMaxTranslation" == property)
                return current.getUpperLimit() * scale
            end
            if ("PrismaticJointMotorForce" == property)
                return current.getMotorForce(inverseDt)
            end
            if ("PrismaticJointMotorSpeed" == property)
                return current.getMotorSpeed() * scale
            end
            if ("PrismaticJointMaxMotorForce" == property)
                return current.getMaxMotorForce()
            end
            if ("PrismaticJointMotorEnabled" == property)
                return ((current.isMotorEnabled() ? 1 : 0)).to_f
            end
            if ("PrismaticJointLimitsEnabled" == property)
                return ((current.isLimitEnabled() ? 1 : 0)).to_f
            end
            return 0.0
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::PulleyJoint)
            current = joint
            if ("PulleyJointFirstLength" == property)
                return current.getLengthA() * scale
            end
            if ("PulleyJointSecondLength" == property)
                return current.getLengthB() * scale
            end
            if ("PulleyJointFirstGroundAnchorX" == property)
                return current.getGroundAnchorA().x * scale
            end
            if ("PulleyJointFirstGroundAnchorY" == property)
                return current.getGroundAnchorA().y * scale
            end
            if ("PulleyJointSecondGroundAnchorX" == property)
                return current.getGroundAnchorB().x * scale
            end
            if ("PulleyJointSecondGroundAnchorY" == property)
                return current.getGroundAnchorB().y * scale
            end
            if ("PulleyJointRatio" == property)
                return current.getRatio()
            end
            return 0.0
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::GearJoint)
            current = joint
            if ("GearJointRatio" == property)
                return current.getRatio()
            end
            if ("GearJointFirstJoint" == property)
                return (GDPhysicsJointSettings.id(joints, current.getJoint1())).to_f
            end
            if ("GearJointSecondJoint" == property)
                return (GDPhysicsJointSettings.id(joints, current.getJoint2())).to_f
            end
            return 0.0
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::MouseJoint)
            current = joint
            if ("MouseJointTargetX" == property)
                return current.getTarget().x * scale
            end
            if ("MouseJointTargetY" == property)
                return current.getTarget().y * scale
            end
            if ("MouseJointMaxForce" == property)
                return current.getMaxForce()
            end
            if ("MouseJointFrequency" == property)
                return current.getFrequency()
            end
            if ("MouseJointDampingRatio" == property)
                return current.getDampingRatio()
            end
            return 0.0
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::WheelJoint)
            current = joint
            if ("WheelJointAxisAngle" == property)
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            end
            if ("WheelJointTranslation" == property)
                return current.getJointTranslation() * scale
            end
            if ("WheelJointSpeed" == property)
                return ((current.getJointSpeed()) * 180 / Math::PI)
            end
            if ("WheelJointMaxMotorTorque" == property)
                return current.getMaxMotorTorque()
            end
            if ("WheelJointMotorTorque" == property)
                return current.getMotorTorque(inverseDt)
            end
            if ("WheelJointMotorSpeed" == property)
                return ((current.getMotorSpeed()) * 180 / Math::PI)
            end
            if ("WheelJointFrequency" == property)
                return current.getSpringFrequencyHz()
            end
            if ("WheelJointDampingRatio" == property)
                return current.getSpringDampingRatio()
            end
            if ("WheelJointMotorEnabled" == property)
                return ((current.isMotorEnabled() ? 1 : 0)).to_f
            end
            return 0.0
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::FrictionJoint)
            current = joint
            if ("FrictionJointMaxForce" == property)
                return current.getMaxForce()
            end
            if ("FrictionJointMaxTorque" == property)
                return current.getMaxTorque()
            end
            return 0.0
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::RopeJoint)
            current = joint
            if ("RopeJointMaxLength" == property)
                return current.getMaxLength() * scale
            end
            return 0.0
        end
        if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::WeldJoint)
            current = joint
            if ("WeldJointReferenceAngle" == property)
                return ((current.getReferenceAngle()) * 180 / Math::PI)
            end
            if ("WeldJointFrequency" == property)
                return current.getFrequency()
            end
            if ("WeldJointDampingRatio" == property)
                return current.getDampingRatio()
            end
            return 0.0
        end
        return 0.0
    end
    

    def self.update(joint, property, value, scale)
        value = value.to_f
        scale = scale.to_f
        if (value).nan? || (value).infinite?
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

