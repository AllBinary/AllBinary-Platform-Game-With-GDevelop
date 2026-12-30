# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Build a constraint from the two independent world-space anchors supplied by Physics2. 
class GDPhysicsJoints
    

    def initialize()
    end
    

    def self.enabled(value)
        return "yes".casecmp?(value) || ("1" == value) || (value.to_s.downcase == "true")
    end
    

    def self.angle(degrees)
        degrees = degrees.to_f
        return ((degrees) * Math::PI / 180)
    end
    

    def self.axis(owner, degrees)
        degrees = degrees.to_f
        angle = ((degrees) * Math::PI / 180) - owner.getAngle()
        return ::Org::Jbox2d::Common::Vec2.of(Math.cos(angle), Math.sin(angle))
    end
    

    # throws Exception
    def self.position(action, index, scale)
        scale = scale.to_f
        return ::Org::Jbox2d::Common::Vec2.of((action.n(index)).to_f / scale, (action.n(((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f / scale)
    end
    

    # throws Exception
    def self.create(type, a, b, data, scale)
        scale = scale.to_f
        first = GDPhysicsJoints.position(data, 2, scale)
        second = GDPhysicsJoints.position(data, 5, scale)
        localA = a.getLocalPoint(first)
        localB = b.getLocalPoint(second)
        result = nil
        if ("Physics2::AddDistanceJoint" == type)
            distance = ::Org::Jbox2d::Dynamics::Joints::DistanceJointDef.new()
            distance.initialize(a, b, first, second)
            if data.n(7) > 0
                distance.length = ((data.n(7)).to_f / scale).java_d2i
            end
            distance.frequencyHz = ((0).java_max(data.n(8))).to_f
            distance.dampingRatio = (data.p(9).length() == 0 ? 1 : ((0).java_max(data.n(9))).to_f)
            result = distance
        elsif ("Physics2::AddRevoluteJointBetweenTwoBodies" == type)
            pivot = ::Org::Jbox2d::Dynamics::Joints::RevoluteJointDef.new()
            pivot.localAnchorA.set(localA)
            pivot.localAnchorB.set(localB)
            pivot.enableLimit = GDPhysicsJoints.enabled(data.p(7))
            pivot.referenceAngle = GDPhysicsJoints.angle(data.n(8))
            pivot.lowerAngle = GDPhysicsJoints.angle(data.n(9))
            pivot.upperAngle = GDPhysicsJoints.angle(data.n(10))
            pivot.enableMotor = GDPhysicsJoints.enabled(data.p(11))
            pivot.motorSpeed = GDPhysicsJoints.angle(data.n(12))
            pivot.maxMotorTorque = ((0).java_max(data.n(13))).to_f
            result = pivot
        elsif ("Physics2::AddPrismaticJoint" == type)
            slider = ::Org::Jbox2d::Dynamics::Joints::PrismaticJointDef.new()
            slider.localAnchorA.set(localA)
            slider.localAnchorB.set(localB)
            slider.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)))
            slider.referenceAngle = GDPhysicsJoints.angle(data.n(8))
            slider.enableLimit = GDPhysicsJoints.enabled(data.p(9))
            slider.lowerTranslation = (data.n(10)).to_f / scale
            slider.upperTranslation = (data.n(11)).to_f / scale
            slider.enableMotor = GDPhysicsJoints.enabled(data.p(12))
            slider.motorSpeed = (data.n(13)).to_f / scale
            slider.maxMotorForce = ((0).java_max(data.n(14))).to_f
            result = slider
        elsif ("Physics2::AddPulleyJoint" == type)
            pulley = ::Org::Jbox2d::Dynamics::Joints::PulleyJointDef.new()
            ratio = (data.n(13)).to_f
            pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (ratio > 0.0 ? ratio : 1))
            if data.n(11) > 0
                pulley.lengthA = (data.n(11)).to_f / scale
            end
            if data.n(12) > 0
                pulley.lengthB = (data.n(12)).to_f / scale
            end
            result = pulley
        elsif ("Physics2::AddWheelJoint" == type)
            wheel = ::Org::Jbox2d::Dynamics::Joints::WheelJointDef.new()
            wheel.localAnchorA.set(localA)
            wheel.localAnchorB.set(localB)
            wheel.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)))
            wheel.frequencyHz = (data.n(8) > 0 ? (data.n(8)).to_f : 1)
            wheel.dampingRatio = ((0).java_max(data.n(9))).to_f
            wheel.enableMotor = GDPhysicsJoints.enabled(data.p(10))
            wheel.motorSpeed = GDPhysicsJoints.angle(data.n(11))
            wheel.maxMotorTorque = ((0).java_max(data.n(12))).to_f
            result = wheel
        elsif ("Physics2::AddWeldJoint" == type)
            weld = ::Org::Jbox2d::Dynamics::Joints::WeldJointDef.new()
            weld.localAnchorA.set(localA)
            weld.localAnchorB.set(localB)
            weld.referenceAngle = GDPhysicsJoints.angle(data.n(7))
            weld.frequencyHz = (data.n(8) > 0 ? (data.n(8)).to_f : 1)
            weld.dampingRatio = ((0).java_max(data.n(9))).to_f
            result = weld
        elsif ("Physics2::AddRopeJoint" == type)
            rope = ::Org::Jbox2d::Dynamics::Joints::RopeJointDef.new()
            rope.localAnchorA.set(localA)
            rope.localAnchorB.set(localB)
            rope.maxLength = (data.n(7) > 0 ? (data.n(7)).to_f / scale : second.sub(first).length())
            result = rope
        elsif ("Physics2::AddFrictionJoint" == type)
            friction = ::Org::Jbox2d::Dynamics::Joints::FrictionJointDef.new()
            friction.localAnchorA.set(localA)
            friction.localAnchorB.set(localB)
            friction.maxForce = ((0).java_max(data.n(7))).to_f
            friction.maxTorque = ((0).java_max(data.n(8))).to_f
            result = friction
        else
            raise ::Java::Lang::IllegalArgumentException.new(type)
        end
        result.bodyA = a
        result.bodyB = b
        result.collideConnected = GDPhysicsJoints.enabled(data.p(data.parameterCount() - 2))
        return result
    end
end

module ::Org; module Jbox2d; module Common; autoload :Vec2, "org/jbox2d/common/Vec2" unless const_defined?(:Vec2, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; autoload :Body, "org/jbox2d/dynamics/Body" unless const_defined?(:Body, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :DistanceJointDef, "org/jbox2d/dynamics/joints/DistanceJointDef" unless const_defined?(:DistanceJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :FrictionJointDef, "org/jbox2d/dynamics/joints/FrictionJointDef" unless const_defined?(:FrictionJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :JointDef, "org/jbox2d/dynamics/joints/JointDef" unless const_defined?(:JointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :PrismaticJointDef, "org/jbox2d/dynamics/joints/PrismaticJointDef" unless const_defined?(:PrismaticJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :PulleyJointDef, "org/jbox2d/dynamics/joints/PulleyJointDef" unless const_defined?(:PulleyJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :RevoluteJointDef, "org/jbox2d/dynamics/joints/RevoluteJointDef" unless const_defined?(:RevoluteJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :RopeJointDef, "org/jbox2d/dynamics/joints/RopeJointDef" unless const_defined?(:RopeJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :WeldJointDef, "org/jbox2d/dynamics/joints/WeldJointDef" unless const_defined?(:WeldJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :WheelJointDef, "org/jbox2d/dynamics/joints/WheelJointDef" unless const_defined?(:WheelJointDef, false); end; end; end; end
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)

end; end; end; end

