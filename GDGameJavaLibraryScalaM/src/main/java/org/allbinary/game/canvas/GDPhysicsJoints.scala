/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.jbox2d.common.Vec2
import _root_.org.jbox2d.dynamics.Body
import _root_.org.jbox2d.dynamics.joints.DistanceJointDef
import _root_.org.jbox2d.dynamics.joints.FrictionJointDef
import _root_.org.jbox2d.dynamics.joints.JointDef
import _root_.org.jbox2d.dynamics.joints.PrismaticJointDef
import _root_.org.jbox2d.dynamics.joints.PulleyJointDef
import _root_.org.jbox2d.dynamics.joints.RevoluteJointDef
import _root_.org.jbox2d.dynamics.joints.RopeJointDef
import _root_.org.jbox2d.dynamics.joints.WeldJointDef
import _root_.org.jbox2d.dynamics.joints.WheelJointDef

/** Build a constraint from the two independent world-space anchors supplied by Physics2. */
final class GDPhysicsJoints private() {
    import _root_.org.allbinary.game.canvas.GDPhysicsJoints.{*}

}

object GDPhysicsJoints {
    def enabled(value : String) : Boolean = {
        return ("yes".equalsIgnoreCase(value) || "1".equals(value)) || _root_.java.lang.Boolean.parseBoolean(value)
    }

    private def angle(degrees : Double) : Float = {
        return Math.toRadians(degrees).toFloat
    }

    private def axis(owner : Body, degrees : Double) : Vec2 = {
        val angle : Double = Math.toRadians(degrees) - owner.getAngle()
        return Vec2.of(Math.cos(angle).toFloat, Math.sin(angle).toFloat)
    }

    private def position(action : GDInstruction, index : Int, scale : Float) : Vec2 = {
        return Vec2.of(action.n(index).toFloat / scale, action.n(index + 1).toFloat / scale)
    }

    def create(`type` : String, a : Body, b : Body, data : GDInstruction, scale : Float) : JointDef = {
        val first : Vec2 = GDPhysicsJoints.position(data, 2, scale)
        val second : Vec2 = GDPhysicsJoints.position(data, 5, scale)
        val localA : Vec2 = a.getLocalPoint(first)
        val localB : Vec2 = b.getLocalPoint(second)
        var result : JointDef = null
        if ("Physics2::AddDistanceJoint".equals(`type`)) {
            val distance : DistanceJointDef = new DistanceJointDef()
            distance.initialize(a, b, first, second)
            if (data.n(7) > 0) {
                distance.length = data.n(7).toFloat / scale
            }
            distance.frequencyHz = Math.max(0, data.n(8)).toFloat
            distance.dampingRatio = (if (data.p(9).length() == 0) 1 else Math.max(0, data.n(9)).toFloat)
            result = distance
        } else if ("Physics2::AddRevoluteJointBetweenTwoBodies".equals(`type`)) {
            val pivot : RevoluteJointDef = new RevoluteJointDef()
            pivot.localAnchorA.set(localA)
            pivot.localAnchorB.set(localB)
            pivot.enableLimit = GDPhysicsJoints.enabled(data.p(7))
            pivot.referenceAngle = GDPhysicsJoints.angle(data.n(8))
            pivot.lowerAngle = GDPhysicsJoints.angle(data.n(9))
            pivot.upperAngle = GDPhysicsJoints.angle(data.n(10))
            pivot.enableMotor = GDPhysicsJoints.enabled(data.p(11))
            pivot.motorSpeed = GDPhysicsJoints.angle(data.n(12))
            pivot.maxMotorTorque = Math.max(0, data.n(13)).toFloat
            result = pivot
        } else if ("Physics2::AddPrismaticJoint".equals(`type`)) {
            val slider : PrismaticJointDef = new PrismaticJointDef()
            slider.localAnchorA.set(localA)
            slider.localAnchorB.set(localB)
            slider.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)))
            slider.referenceAngle = GDPhysicsJoints.angle(data.n(8))
            slider.enableLimit = GDPhysicsJoints.enabled(data.p(9))
            slider.lowerTranslation = data.n(10).toFloat / scale
            slider.upperTranslation = data.n(11).toFloat / scale
            slider.enableMotor = GDPhysicsJoints.enabled(data.p(12))
            slider.motorSpeed = data.n(13).toFloat / scale
            slider.maxMotorForce = Math.max(0, data.n(14)).toFloat
            result = slider
        } else if ("Physics2::AddPulleyJoint".equals(`type`)) {
            val pulley : PulleyJointDef = new PulleyJointDef()
            val ratio : Float = data.n(13).toFloat
            pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (if (ratio > 0) ratio else 1))
            if (data.n(11) > 0) {
                pulley.lengthA = data.n(11).toFloat / scale
            }
            if (data.n(12) > 0) {
                pulley.lengthB = data.n(12).toFloat / scale
            }
            result = pulley
        } else if ("Physics2::AddWheelJoint".equals(`type`)) {
            val wheel : WheelJointDef = new WheelJointDef()
            wheel.localAnchorA.set(localA)
            wheel.localAnchorB.set(localB)
            wheel.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7)))
            wheel.frequencyHz = (if (data.n(8) > 0) data.n(8).toFloat else 1)
            wheel.dampingRatio = Math.max(0, data.n(9)).toFloat
            wheel.enableMotor = GDPhysicsJoints.enabled(data.p(10))
            wheel.motorSpeed = GDPhysicsJoints.angle(data.n(11))
            wheel.maxMotorTorque = Math.max(0, data.n(12)).toFloat
            result = wheel
        } else if ("Physics2::AddWeldJoint".equals(`type`)) {
            val weld : WeldJointDef = new WeldJointDef()
            weld.localAnchorA.set(localA)
            weld.localAnchorB.set(localB)
            weld.referenceAngle = GDPhysicsJoints.angle(data.n(7))
            weld.frequencyHz = (if (data.n(8) > 0) data.n(8).toFloat else 1)
            weld.dampingRatio = Math.max(0, data.n(9)).toFloat
            result = weld
        } else if ("Physics2::AddRopeJoint".equals(`type`)) {
            val rope : RopeJointDef = new RopeJointDef()
            rope.localAnchorA.set(localA)
            rope.localAnchorB.set(localB)
            rope.maxLength = (if (data.n(7) > 0) data.n(7).toFloat / scale else second.sub(first).length())
            result = rope
        } else if ("Physics2::AddFrictionJoint".equals(`type`)) {
            val friction : FrictionJointDef = new FrictionJointDef()
            friction.localAnchorA.set(localA)
            friction.localAnchorB.set(localB)
            friction.maxForce = Math.max(0, data.n(7)).toFloat
            friction.maxTorque = Math.max(0, data.n(8)).toFloat
            result = friction
        } else {
            throw new IllegalArgumentException(`type`)
        }
        result.bodyA = a
        result.bodyB = b
        result.collideConnected = GDPhysicsJoints.enabled(data.p(data.parameterCount() - 2))
        return result
    }

}


