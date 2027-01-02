
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.jbox2d.dynamics.Body
import org.jbox2d.dynamics.joints.DistanceJointDef
import org.jbox2d.dynamics.joints.FrictionJointDef
import org.jbox2d.dynamics.joints.JointDef
import org.jbox2d.dynamics.joints.PrismaticJointDef
import org.jbox2d.dynamics.joints.PulleyJointDef
import org.jbox2d.dynamics.joints.RevoluteJointDef
import org.jbox2d.dynamics.joints.RopeJointDef
import org.jbox2d.common.Vec2
import org.jbox2d.dynamics.joints.WeldJointDef
import org.jbox2d.dynamics.joints.WheelJointDef

open class GDPhysicsJoints : java.lang.Object {
    companion object {
        fun enabled(value: String?): Boolean {
            return "yes".equals(value, ignoreCase = true) || "1".equals(value) || java.lang.Boolean.parseBoolean(value)
        }

        private fun angle(degrees: Double): Float {
            return Math.toRadians(degrees).toFloat()
        }

        private fun axis(owner: Body?, degrees: Double): Vec2? {
            val angle: Double = Math.toRadians(degrees) - owner!!.getAngle().toDouble()
            return Vec2.of(Math.cos(angle).toFloat(), Math.sin(angle).toFloat())
        }

        private fun position(action: GDInstruction?, index: Int, scale: Float): Vec2? {
            return Vec2.of(action!!.n(index).toFloat() / scale, action!!.n(index + 1).toFloat() / scale)
        }

        fun create(type: String?, a: Body?, b: Body?, data: GDInstruction?, scale: Float): JointDef? {
            val first: Vec2? = GDPhysicsJoints.position(data, 2, scale)
            val second: Vec2? = GDPhysicsJoints.position(data, 5, scale)
            val localA: Vec2? = a!!.getLocalPoint(first)
            val localB: Vec2? = b!!.getLocalPoint(second)
            var result: JointDef? = null
            if ("Physics2::AddDistanceJoint".equals(type)) {
                val distance: DistanceJointDef = DistanceJointDef()
                distance.initialize(a, b, first, second)
                if (data!!.n(7) > 0.0) {
                    distance.length = data!!.n(7).toFloat() / scale
                }
                distance.frequencyHz = Math.max(0.0, data!!.n(8)).toFloat()
                distance.dampingRatio = if (data!!.p(9)!!.length == 0) 1.0f else Math.max(0.0, data!!.n(9)).toFloat()
                result = distance
            } else if ("Physics2::AddRevoluteJointBetweenTwoBodies".equals(type)) {
                val pivot: RevoluteJointDef = RevoluteJointDef()
                pivot.localAnchorA!!.set(localA)
                pivot.localAnchorB!!.set(localB)
                pivot.enableLimit = GDPhysicsJoints.enabled(data!!.p(7))
                pivot.referenceAngle = GDPhysicsJoints.angle(data!!.n(8))
                pivot.lowerAngle = GDPhysicsJoints.angle(data!!.n(9))
                pivot.upperAngle = GDPhysicsJoints.angle(data!!.n(10))
                pivot.enableMotor = GDPhysicsJoints.enabled(data!!.p(11))
                pivot.motorSpeed = GDPhysicsJoints.angle(data!!.n(12))
                pivot.maxMotorTorque = Math.max(0.0, data!!.n(13)).toFloat()
                result = pivot
            } else if ("Physics2::AddPrismaticJoint".equals(type)) {
                val slider: PrismaticJointDef = PrismaticJointDef()
                slider.localAnchorA!!.set(localA)
                slider.localAnchorB!!.set(localB)
                slider.localAxisA!!.set(GDPhysicsJoints.axis(a, data!!.n(7)))
                slider.referenceAngle = GDPhysicsJoints.angle(data!!.n(8))
                slider.enableLimit = GDPhysicsJoints.enabled(data!!.p(9))
                slider.lowerTranslation = data!!.n(10).toFloat() / scale
                slider.upperTranslation = data!!.n(11).toFloat() / scale
                slider.enableMotor = GDPhysicsJoints.enabled(data!!.p(12))
                slider.motorSpeed = data!!.n(13).toFloat() / scale
                slider.maxMotorForce = Math.max(0.0, data!!.n(14)).toFloat()
                result = slider
            } else if ("Physics2::AddPulleyJoint".equals(type)) {
                val pulley: PulleyJointDef = PulleyJointDef()
                val ratio: Float = data!!.n(13).toFloat()
                pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, if (ratio > 0.0f) ratio else 1.0f)
                if (data!!.n(11) > 0.0) {
                    pulley.lengthA = data!!.n(11).toFloat() / scale
                }
                if (data!!.n(12) > 0.0) {
                    pulley.lengthB = data!!.n(12).toFloat() / scale
                }
                result = pulley
            } else if ("Physics2::AddWheelJoint".equals(type)) {
                val wheel: WheelJointDef = WheelJointDef()
                wheel.localAnchorA.set(localA)
                wheel.localAnchorB.set(localB)
                wheel.localAxisA.set(GDPhysicsJoints.axis(a, data!!.n(7)))
                wheel.frequencyHz = if (data!!.n(8) > 0.0) data!!.n(8).toFloat() else 1.0f
                wheel.dampingRatio = Math.max(0.0, data!!.n(9)).toFloat()
                wheel.enableMotor = GDPhysicsJoints.enabled(data!!.p(10))
                wheel.motorSpeed = GDPhysicsJoints.angle(data!!.n(11))
                wheel.maxMotorTorque = Math.max(0.0, data!!.n(12)).toFloat()
                result = wheel
            } else if ("Physics2::AddWeldJoint".equals(type)) {
                val weld: WeldJointDef = WeldJointDef()
                weld.localAnchorA!!.set(localA)
                weld.localAnchorB!!.set(localB)
                weld.referenceAngle = GDPhysicsJoints.angle(data!!.n(7))
                weld.frequencyHz = if (data!!.n(8) > 0.0) data!!.n(8).toFloat() else 1.0f
                weld.dampingRatio = Math.max(0.0, data!!.n(9)).toFloat()
                result = weld
            } else if ("Physics2::AddRopeJoint".equals(type)) {
                val rope: RopeJointDef = RopeJointDef()
                rope.localAnchorA.set(localA)
                rope.localAnchorB.set(localB)
                rope.maxLength = if (data!!.n(7) > 0.0) data!!.n(7).toFloat() / scale else second!!.sub(first)!!.length()
                result = rope
            } else if ("Physics2::AddFrictionJoint".equals(type)) {
                val friction: FrictionJointDef = FrictionJointDef()
                friction.localAnchorA!!.set(localA)
                friction.localAnchorB!!.set(localB)
                friction.maxForce = Math.max(0.0, data!!.n(7)).toFloat()
                friction.maxTorque = Math.max(0.0, data!!.n(8)).toFloat()
                result = friction
            } else {
                throw IllegalArgumentException(type)
            }
            result!!.bodyA = a
            result!!.bodyB = b
            result!!.collideConnected = GDPhysicsJoints.enabled(data!!.p(data!!.parameterCount() - 2))
            return result
        }

    }

    private constructor() : super() {
    }

}


