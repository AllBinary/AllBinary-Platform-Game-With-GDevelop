// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
class GDPhysicsJoints is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPhysicsJoints" }


  initZeroes_GDPhysicsJoints() {
  }
  initFields_GDPhysicsJoints() {
  }
    
    construct new() {
    initZeroes_GDPhysicsJoints()
        super()
        initFields_GDPhysicsJoints()
    }
    

    static enabled(value) {
        return ((JR.equalsIgnoreCase("yes", value) || JR.objectEquals("1", value)) || (value == "true"))
    }
    

    static angle(degrees) {
        return ((degrees) * Num.pi / 180)
    }
    

    static axis(owner, degrees) {
        var angle = (((degrees) * Num.pi / 180) - owner.getAngle())
        return Vec2.of((angle).cos, (angle).sin)
    }
    

    static position(action, index, scale) {
        return Vec2.of((action.n(index) / scale), (action.n(JR.i32(index + 1)) / scale))
    }
    

    static create(type, a, b, data, scale) {
        var first = GDPhysicsJoints.position(data, 2, scale)
        var second = GDPhysicsJoints.position(data, 5, scale)
        var localA = a.getLocalPoint(first)
        var localB = b.getLocalPoint(second)
        var result = null
        if (JR.objectEquals("Physics2::AddDistanceJoint", type)) {
            var distance = DistanceJointDef.new()
            distance.initialize(a, b, first, second)
            if ((data.n(7) > 0)) {
                distance.length = JR.d2i((data.n(7) / scale))
            }
            distance.frequencyHz = JR.dmax(0, data.n(8))
            distance.dampingRatio = ((JR.length(data.p(9)) == 0) ? 1 : JR.dmax(0, data.n(9)))
            result = distance
        } else if (JR.objectEquals("Physics2::AddRevoluteJointBetweenTwoBodies", type)) {
            var pivot = RevoluteJointDef.new()
            pivot.localAnchorA.set(localA)
            pivot.localAnchorB.set(localB)
            pivot.enableLimit = GDPhysicsJoints.enabled(data.p(7))
            pivot.referenceAngle = GDPhysicsJoints.angle(data.n(8))
            pivot.lowerAngle = GDPhysicsJoints.angle(data.n(9))
            pivot.upperAngle = GDPhysicsJoints.angle(data.n(10))
            pivot.enableMotor = GDPhysicsJoints.enabled(data.p(11))
            pivot.motorSpeed = GDPhysicsJoints.angle(data.n(12))
            pivot.maxMotorTorque = JR.dmax(0, data.n(13))
            result = pivot
        } else if (JR.objectEquals("Physics2::AddPrismaticJoint", type)) {
            var slider = PrismaticJointDef.new()
            slider.localAnchorA.set(localA)
            slider.localAnchorB.set(localB)
            slider.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)))
            slider.referenceAngle = GDPhysicsJoints.angle(data.n(8))
            slider.enableLimit = GDPhysicsJoints.enabled(data.p(9))
            slider.lowerTranslation = (data.n(10) / scale)
            slider.upperTranslation = (data.n(11) / scale)
            slider.enableMotor = GDPhysicsJoints.enabled(data.p(12))
            slider.motorSpeed = (data.n(13) / scale)
            slider.maxMotorForce = JR.dmax(0, data.n(14))
            result = slider
        } else if (JR.objectEquals("Physics2::AddPulleyJoint", type)) {
            var pulley = PulleyJointDef.new()
            var ratio = data.n(13)
            pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, ((ratio > 0) ? ratio : 1))
            if ((data.n(11) > 0)) {
                pulley.lengthA = (data.n(11) / scale)
            }
            if ((data.n(12) > 0)) {
                pulley.lengthB = (data.n(12) / scale)
            }
            result = pulley
        } else if (JR.objectEquals("Physics2::AddWheelJoint", type)) {
            var wheel = WheelJointDef.new()
            wheel.localAnchorA.set(localA)
            wheel.localAnchorB.set(localB)
            wheel.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)))
            wheel.frequencyHz = ((data.n(8) > 0) ? data.n(8) : 1)
            wheel.dampingRatio = JR.dmax(0, data.n(9))
            wheel.enableMotor = GDPhysicsJoints.enabled(data.p(10))
            wheel.motorSpeed = GDPhysicsJoints.angle(data.n(11))
            wheel.maxMotorTorque = JR.dmax(0, data.n(12))
            result = wheel
        } else if (JR.objectEquals("Physics2::AddWeldJoint", type)) {
            var weld = WeldJointDef.new()
            weld.localAnchorA.set(localA)
            weld.localAnchorB.set(localB)
            weld.referenceAngle = GDPhysicsJoints.angle(data.n(7))
            weld.frequencyHz = ((data.n(8) > 0) ? data.n(8) : 1)
            weld.dampingRatio = JR.dmax(0, data.n(9))
            result = weld
        } else if (JR.objectEquals("Physics2::AddRopeJoint", type)) {
            var rope = RopeJointDef.new()
            rope.localAnchorA.set(localA)
            rope.localAnchorB.set(localB)
            rope.maxLength = ((data.n(7) > 0) ? (data.n(7) / scale) : JR.length(second.sub(first)))
            result = rope
        } else if (JR.objectEquals("Physics2::AddFrictionJoint", type)) {
            var friction = FrictionJointDef.new()
            friction.localAnchorA.set(localA)
            friction.localAnchorB.set(localB)
            friction.maxForce = JR.dmax(0, data.n(7))
            friction.maxTorque = JR.dmax(0, data.n(8))
            result = friction
        } else {
            Fiber.abort(JR.exception("IllegalArgumentException", type))
        }
        result.bodyA = a
        result.bodyB = b
        result.collideConnected = GDPhysicsJoints.enabled(data.p(JR.i32(data.parameterCount() - 2)))
        return result
    }
}

import "../../../../org/jbox2d/common/Vec2" for Vec2
import "../../../../org/jbox2d/dynamics/joints/DistanceJointDef" for DistanceJointDef
import "../../../../org/jbox2d/dynamics/joints/FrictionJointDef" for FrictionJointDef
import "../../../../org/jbox2d/dynamics/joints/PrismaticJointDef" for PrismaticJointDef
import "../../../../org/jbox2d/dynamics/joints/PulleyJointDef" for PulleyJointDef
import "../../../../org/jbox2d/dynamics/joints/RevoluteJointDef" for RevoluteJointDef
import "../../../../org/jbox2d/dynamics/joints/RopeJointDef" for RopeJointDef
import "../../../../org/jbox2d/dynamics/joints/WeldJointDef" for WeldJointDef
import "../../../../org/jbox2d/dynamics/joints/WheelJointDef" for WheelJointDef

