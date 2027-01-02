
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.jbox2d.dynamics.joints.DistanceJoint
import org.jbox2d.dynamics.joints.FrictionJoint
import org.jbox2d.dynamics.joints.GearJoint
import java.util.HashMap
import org.jbox2d.dynamics.joints.Joint
import org.jbox2d.dynamics.joints.MouseJoint
import org.jbox2d.dynamics.joints.PrismaticJoint
import org.jbox2d.dynamics.joints.PulleyJoint
import org.jbox2d.dynamics.joints.RevoluteJoint
import org.jbox2d.dynamics.joints.RopeJoint
import org.jbox2d.common.Vec2
import org.jbox2d.dynamics.joints.WeldJoint
import org.jbox2d.dynamics.joints.WheelJoint

open class GDPhysicsJointSettings : java.lang.Object {
    companion object {
        private fun axisAngle(axis: Vec2?): Double {
            return Math.toDegrees(Math.atan2(axis!!.y.toDouble(), axis!!.x.toDouble()))
        }

        private fun id(joints: HashMap<Int?, Joint?>?, joint: Joint?): Int {
            for (key in joints!!.keys) {
                if (joint === joints!!.get(key)) {
                    return key!!
                }
            }
            return 0
        }

        fun read(joints: HashMap<Int?, Joint?>?, joint: Joint?, property: String?, scale: Float, inverseDt: Float): Double {
            if (joint is DistanceJoint) {
                val current: DistanceJoint? = joint as DistanceJoint?
                if ("DistanceJointDampingRatio".equals(property)) {
                    return current!!.getDampingRatio().toDouble()
                }
                if ("DistanceJointFrequency".equals(property)) {
                    return current!!.getFrequency().toDouble()
                }
                if ("DistanceJointLength".equals(property)) {
                    return (current!!.getLength() * scale).toDouble()
                }
                return 0.0
            }
            if (joint is RevoluteJoint) {
                val current_1: RevoluteJoint? = joint as RevoluteJoint?
                if ("RevoluteJointReferenceAngle".equals(property)) {
                    return Math.toDegrees(current_1!!.getReferenceAngle().toDouble())
                }
                if ("RevoluteJointAngle".equals(property)) {
                    return Math.toDegrees(current_1!!.getJointAngle().toDouble())
                }
                if ("RevoluteJointSpeed".equals(property)) {
                    return Math.toDegrees(current_1!!.getJointSpeed().toDouble())
                }
                if ("RevoluteJointMinAngle".equals(property)) {
                    return Math.toDegrees(current_1!!.getLowerLimit().toDouble())
                }
                if ("RevoluteJointMaxAngle".equals(property)) {
                    return Math.toDegrees(current_1!!.getUpperLimit().toDouble())
                }
                if ("RevoluteJointMaxMotorTorque".equals(property)) {
                    return current_1!!.getMaxMotorTorque().toDouble()
                }
                if ("RevoluteJointMotorTorque".equals(property)) {
                    return current_1!!.getMotorTorque(inverseDt).toDouble()
                }
                if ("RevoluteJointMotorSpeed".equals(property)) {
                    return Math.toDegrees(current_1!!.getMotorSpeed().toDouble())
                }
                if ("RevoluteJointMotorEnabled".equals(property)) {
                    return (if (current_1!!.isMotorEnabled()) 1 else 0).toDouble()
                }
                if ("RevoluteJointLimitsEnabled".equals(property)) {
                    return (if (current_1!!.isLimitEnabled()) 1 else 0).toDouble()
                }
                return 0.0
            }
            if (joint is PrismaticJoint) {
                val current_2: PrismaticJoint? = joint as PrismaticJoint?
                if ("PrismaticJointAxisAngle".equals(property)) {
                    return GDPhysicsJointSettings.axisAngle(current_2!!.getLocalAxisA())
                }
                if ("PrismaticJointSpeed".equals(property)) {
                    return (current_2!!.getJointSpeed() * scale).toDouble()
                }
                if ("PrismaticJointTranslation".equals(property)) {
                    return (current_2!!.getJointTranslation() * scale).toDouble()
                }
                if ("PrismaticJointReferenceAngle".equals(property)) {
                    return Math.toDegrees(current_2!!.getReferenceAngle().toDouble())
                }
                if ("PrismaticJointMinTranslation".equals(property)) {
                    return (current_2!!.getLowerLimit() * scale).toDouble()
                }
                if ("PrismaticJointMaxTranslation".equals(property)) {
                    return (current_2!!.getUpperLimit() * scale).toDouble()
                }
                if ("PrismaticJointMotorForce".equals(property)) {
                    return current_2!!.getMotorForce(inverseDt).toDouble()
                }
                if ("PrismaticJointMotorSpeed".equals(property)) {
                    return (current_2!!.getMotorSpeed() * scale).toDouble()
                }
                if ("PrismaticJointMaxMotorForce".equals(property)) {
                    return current_2!!.getMaxMotorForce().toDouble()
                }
                if ("PrismaticJointMotorEnabled".equals(property)) {
                    return (if (current_2!!.isMotorEnabled()) 1 else 0).toDouble()
                }
                if ("PrismaticJointLimitsEnabled".equals(property)) {
                    return (if (current_2!!.isLimitEnabled()) 1 else 0).toDouble()
                }
                return 0.0
            }
            if (joint is PulleyJoint) {
                val current_3: PulleyJoint? = joint as PulleyJoint?
                if ("PulleyJointFirstLength".equals(property)) {
                    return (current_3!!.getLengthA() * scale).toDouble()
                }
                if ("PulleyJointSecondLength".equals(property)) {
                    return (current_3!!.getLengthB() * scale).toDouble()
                }
                if ("PulleyJointFirstGroundAnchorX".equals(property)) {
                    return (current_3!!.getGroundAnchorA()!!.x * scale).toDouble()
                }
                if ("PulleyJointFirstGroundAnchorY".equals(property)) {
                    return (current_3!!.getGroundAnchorA()!!.y * scale).toDouble()
                }
                if ("PulleyJointSecondGroundAnchorX".equals(property)) {
                    return (current_3!!.getGroundAnchorB()!!.x * scale).toDouble()
                }
                if ("PulleyJointSecondGroundAnchorY".equals(property)) {
                    return (current_3!!.getGroundAnchorB()!!.y * scale).toDouble()
                }
                if ("PulleyJointRatio".equals(property)) {
                    return current_3!!.getRatio().toDouble()
                }
                return 0.0
            }
            if (joint is GearJoint) {
                val current_4: GearJoint? = joint as GearJoint?
                if ("GearJointRatio".equals(property)) {
                    return current_4!!.getRatio().toDouble()
                }
                if ("GearJointFirstJoint".equals(property)) {
                    return GDPhysicsJointSettings.id(joints, current_4!!.getJoint1()).toDouble()
                }
                if ("GearJointSecondJoint".equals(property)) {
                    return GDPhysicsJointSettings.id(joints, current_4!!.getJoint2()).toDouble()
                }
                return 0.0
            }
            if (joint is MouseJoint) {
                val current_5: MouseJoint? = joint as MouseJoint?
                if ("MouseJointTargetX".equals(property)) {
                    return (current_5!!.getTarget()!!.x * scale).toDouble()
                }
                if ("MouseJointTargetY".equals(property)) {
                    return (current_5!!.getTarget()!!.y * scale).toDouble()
                }
                if ("MouseJointMaxForce".equals(property)) {
                    return current_5!!.getMaxForce().toDouble()
                }
                if ("MouseJointFrequency".equals(property)) {
                    return current_5!!.getFrequency().toDouble()
                }
                if ("MouseJointDampingRatio".equals(property)) {
                    return current_5!!.getDampingRatio().toDouble()
                }
                return 0.0
            }
            if (joint is WheelJoint) {
                val current_6: WheelJoint? = joint as WheelJoint?
                if ("WheelJointAxisAngle".equals(property)) {
                    return GDPhysicsJointSettings.axisAngle(current_6!!.getLocalAxisA())
                }
                if ("WheelJointTranslation".equals(property)) {
                    return (current_6!!.getJointTranslation() * scale).toDouble()
                }
                if ("WheelJointSpeed".equals(property)) {
                    return Math.toDegrees(current_6!!.getJointSpeed().toDouble())
                }
                if ("WheelJointMaxMotorTorque".equals(property)) {
                    return current_6!!.getMaxMotorTorque().toDouble()
                }
                if ("WheelJointMotorTorque".equals(property)) {
                    return current_6!!.getMotorTorque(inverseDt).toDouble()
                }
                if ("WheelJointMotorSpeed".equals(property)) {
                    return Math.toDegrees(current_6!!.getMotorSpeed().toDouble())
                }
                if ("WheelJointFrequency".equals(property)) {
                    return current_6!!.getSpringFrequencyHz().toDouble()
                }
                if ("WheelJointDampingRatio".equals(property)) {
                    return current_6!!.getSpringDampingRatio().toDouble()
                }
                if ("WheelJointMotorEnabled".equals(property)) {
                    return (if (current_6!!.isMotorEnabled()) 1 else 0).toDouble()
                }
                return 0.0
            }
            if (joint is FrictionJoint) {
                val current_7: FrictionJoint? = joint as FrictionJoint?
                if ("FrictionJointMaxForce".equals(property)) {
                    return current_7!!.getMaxForce().toDouble()
                }
                if ("FrictionJointMaxTorque".equals(property)) {
                    return current_7!!.getMaxTorque().toDouble()
                }
                return 0.0
            }
            if (joint is RopeJoint) {
                val current_8: RopeJoint? = joint as RopeJoint?
                if ("RopeJointMaxLength".equals(property)) {
                    return (current_8!!.getMaxLength() * scale).toDouble()
                }
                return 0.0
            }
            if (joint is WeldJoint) {
                val current_9: WeldJoint? = joint as WeldJoint?
                if ("WeldJointReferenceAngle".equals(property)) {
                    return Math.toDegrees(current_9!!.getReferenceAngle().toDouble())
                }
                if ("WeldJointFrequency".equals(property)) {
                    return current_9!!.getFrequency().toDouble()
                }
                if ("WeldJointDampingRatio".equals(property)) {
                    return current_9!!.getDampingRatio().toDouble()
                }
                return 0.0
            }
            return 0.0
        }

        fun update(joint: Joint?, property: String?, value: Double, scale: Float) {
            if (java.lang.Double.isNaN(value) || java.lang.Double.isInfinite(value)) {
                return
            }
            val v: Float = value.toFloat()
            if (joint is DistanceJoint) {
                val target: DistanceJoint? = joint as DistanceJoint?
                if (property!!.equals("DistanceJointLength") && v > 0.0f) {
                    target!!.setLength(v / scale)
                } else if (property!!.equals("DistanceJointFrequency") && v >= 0.0f) {
                    target!!.setFrequency(v)
                } else if (property!!.equals("DistanceJointDampingRatio") && v >= 0.0f) {
                    target!!.setDampingRatio(v)
                }
            } else if (joint is RevoluteJoint) {
                val target_1: RevoluteJoint? = joint as RevoluteJoint?
                if (property!!.equals("RevoluteJointMaxMotorTorque") && v >= 0.0f) {
                    target_1!!.setMaxMotorTorque(v)
                } else if (property!!.equals("RevoluteJointMotorSpeed")) {
                    target_1!!.setMotorSpeed(Math.toRadians(value).toFloat())
                }
            } else if (joint is PrismaticJoint) {
                val target_2: PrismaticJoint? = joint as PrismaticJoint?
                if (property!!.equals("PrismaticJointMaxMotorForce") && v >= 0.0f) {
                    target_2!!.setMaxMotorForce(v)
                } else if (property!!.equals("PrismaticJointMotorSpeed")) {
                    target_2!!.setMotorSpeed(v / scale)
                }
            } else if (joint is MouseJoint) {
                val target_3: MouseJoint? = joint as MouseJoint?
                if (property!!.equals("MouseJointFrequency") && v >= 0.0f) {
                    target_3!!.setFrequency(v)
                } else if (property!!.equals("MouseJointDampingRatio") && v >= 0.0f) {
                    target_3!!.setDampingRatio(v)
                } else if (property!!.equals("MouseJointMaxForce") && v >= 0.0f) {
                    target_3!!.setMaxForce(v)
                }
            } else if (joint is WheelJoint) {
                val target_4: WheelJoint? = joint as WheelJoint?
                if (property!!.equals("WheelJointFrequency") && v >= 0.0f) {
                    target_4!!.setSpringFrequencyHz(v)
                } else if (property!!.equals("WheelJointDampingRatio") && v >= 0.0f) {
                    target_4!!.setSpringDampingRatio(v)
                } else if (property!!.equals("WheelJointMaxMotorTorque") && v >= 0.0f) {
                    target_4!!.setMaxMotorTorque(v)
                } else if (property!!.equals("WheelJointMotorSpeed")) {
                    target_4!!.setMotorSpeed(Math.toRadians(value).toFloat())
                }
            } else if (joint is WeldJoint) {
                val target_5: WeldJoint? = joint as WeldJoint?
                if (property!!.equals("WeldJointFrequency") && v >= 0.0f) {
                    target_5!!.setFrequency(v)
                } else if (property!!.equals("WeldJointDampingRatio") && v >= 0.0f) {
                    target_5!!.setDampingRatio(v)
                }
            } else if (joint is FrictionJoint) {
                val target_6: FrictionJoint? = joint as FrictionJoint?
                if (property!!.equals("FrictionJointMaxTorque") && v >= 0.0f) {
                    target_6!!.setMaxTorque(v)
                } else if (property!!.equals("FrictionJointMaxForce") && v >= 0.0f) {
                    target_6!!.setMaxForce(v)
                }
            } else if (joint is GearJoint && property!!.equals("GearJointRatio")) {
                (joint as GearJoint?)!!.setRatio(v)
            } else if (joint is RopeJoint && property!!.equals("RopeJointMaxLength") && v > 0.0f) {
                (joint as RopeJoint?)!!.setMaxLength(v / scale)
            }
        }

    }

    constructor() : super()

}


