/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.HashMap
import _root_.org.jbox2d.common.Vec2
import _root_.org.jbox2d.dynamics.joints.Joint
import _root_.org.jbox2d.dynamics.joints.DistanceJoint
import _root_.org.jbox2d.dynamics.joints.FrictionJoint
import _root_.org.jbox2d.dynamics.joints.GearJoint
import _root_.org.jbox2d.dynamics.joints.MouseJoint
import _root_.org.jbox2d.dynamics.joints.PrismaticJoint
import _root_.org.jbox2d.dynamics.joints.PulleyJoint
import _root_.org.jbox2d.dynamics.joints.RevoluteJoint
import _root_.org.jbox2d.dynamics.joints.RopeJoint
import _root_.org.jbox2d.dynamics.joints.WeldJoint
import _root_.org.jbox2d.dynamics.joints.WheelJoint

/** Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. */
final class GDPhysicsJointSettings {
    import _root_.org.allbinary.game.canvas.GDPhysicsJointSettings.{*}

}

object GDPhysicsJointSettings {
    private def axisAngle(axis : Vec2) : Double = {
        return Math.toDegrees(Math.atan2(axis.y, axis.x))
    }

    private def id(joints : HashMap[Integer, Joint], joint : Joint) : Int = {

        {
            val iterator_N71791 = joints.keySet().iterator()
            while (iterator_N71791.hasNext()) {
                val key : Integer = iterator_N71791.next().asInstanceOf[Integer]
                if (joint eq joints.get(key)) {
                    return key
                }
            }
        }
        return 0
    }

    def read(joints : HashMap[Integer, Joint], joint : Joint, property : String, scale : Float, inverseDt : Float) : Double = {
        if (joint.isInstanceOf[DistanceJoint]) {
            val current : DistanceJoint = joint.asInstanceOf[DistanceJoint]
            if ("DistanceJointDampingRatio".equals(property)) {
                return current.getDampingRatio()
            }
            if ("DistanceJointFrequency".equals(property)) {
                return current.getFrequency()
            }
            if ("DistanceJointLength".equals(property)) {
                return current.getLength() * scale
            }
            return 0
        }
        if (joint.isInstanceOf[RevoluteJoint]) {
            val current : RevoluteJoint = joint.asInstanceOf[RevoluteJoint]
            if ("RevoluteJointReferenceAngle".equals(property)) {
                return Math.toDegrees(current.getReferenceAngle())
            }
            if ("RevoluteJointAngle".equals(property)) {
                return Math.toDegrees(current.getJointAngle())
            }
            if ("RevoluteJointSpeed".equals(property)) {
                return Math.toDegrees(current.getJointSpeed())
            }
            if ("RevoluteJointMinAngle".equals(property)) {
                return Math.toDegrees(current.getLowerLimit())
            }
            if ("RevoluteJointMaxAngle".equals(property)) {
                return Math.toDegrees(current.getUpperLimit())
            }
            if ("RevoluteJointMaxMotorTorque".equals(property)) {
                return current.getMaxMotorTorque()
            }
            if ("RevoluteJointMotorTorque".equals(property)) {
                return current.getMotorTorque(inverseDt)
            }
            if ("RevoluteJointMotorSpeed".equals(property)) {
                return Math.toDegrees(current.getMotorSpeed())
            }
            if ("RevoluteJointMotorEnabled".equals(property)) {
                return (if (current.isMotorEnabled()) 1 else 0)
            }
            if ("RevoluteJointLimitsEnabled".equals(property)) {
                return (if (current.isLimitEnabled()) 1 else 0)
            }
            return 0
        }
        if (joint.isInstanceOf[PrismaticJoint]) {
            val current : PrismaticJoint = joint.asInstanceOf[PrismaticJoint]
            if ("PrismaticJointAxisAngle".equals(property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            }
            if ("PrismaticJointSpeed".equals(property)) {
                return current.getJointSpeed() * scale
            }
            if ("PrismaticJointTranslation".equals(property)) {
                return current.getJointTranslation() * scale
            }
            if ("PrismaticJointReferenceAngle".equals(property)) {
                return Math.toDegrees(current.getReferenceAngle())
            }
            if ("PrismaticJointMinTranslation".equals(property)) {
                return current.getLowerLimit() * scale
            }
            if ("PrismaticJointMaxTranslation".equals(property)) {
                return current.getUpperLimit() * scale
            }
            if ("PrismaticJointMotorForce".equals(property)) {
                return current.getMotorForce(inverseDt)
            }
            if ("PrismaticJointMotorSpeed".equals(property)) {
                return current.getMotorSpeed() * scale
            }
            if ("PrismaticJointMaxMotorForce".equals(property)) {
                return current.getMaxMotorForce()
            }
            if ("PrismaticJointMotorEnabled".equals(property)) {
                return (if (current.isMotorEnabled()) 1 else 0)
            }
            if ("PrismaticJointLimitsEnabled".equals(property)) {
                return (if (current.isLimitEnabled()) 1 else 0)
            }
            return 0
        }
        if (joint.isInstanceOf[PulleyJoint]) {
            val current : PulleyJoint = joint.asInstanceOf[PulleyJoint]
            if ("PulleyJointFirstLength".equals(property)) {
                return current.getLengthA() * scale
            }
            if ("PulleyJointSecondLength".equals(property)) {
                return current.getLengthB() * scale
            }
            if ("PulleyJointFirstGroundAnchorX".equals(property)) {
                return current.getGroundAnchorA().x * scale
            }
            if ("PulleyJointFirstGroundAnchorY".equals(property)) {
                return current.getGroundAnchorA().y * scale
            }
            if ("PulleyJointSecondGroundAnchorX".equals(property)) {
                return current.getGroundAnchorB().x * scale
            }
            if ("PulleyJointSecondGroundAnchorY".equals(property)) {
                return current.getGroundAnchorB().y * scale
            }
            if ("PulleyJointRatio".equals(property)) {
                return current.getRatio()
            }
            return 0
        }
        if (joint.isInstanceOf[GearJoint]) {
            val current : GearJoint = joint.asInstanceOf[GearJoint]
            if ("GearJointRatio".equals(property)) {
                return current.getRatio()
            }
            if ("GearJointFirstJoint".equals(property)) {
                return GDPhysicsJointSettings.id(joints, current.getJoint1())
            }
            if ("GearJointSecondJoint".equals(property)) {
                return GDPhysicsJointSettings.id(joints, current.getJoint2())
            }
            return 0
        }
        if (joint.isInstanceOf[MouseJoint]) {
            val current : MouseJoint = joint.asInstanceOf[MouseJoint]
            if ("MouseJointTargetX".equals(property)) {
                return current.getTarget().x * scale
            }
            if ("MouseJointTargetY".equals(property)) {
                return current.getTarget().y * scale
            }
            if ("MouseJointMaxForce".equals(property)) {
                return current.getMaxForce()
            }
            if ("MouseJointFrequency".equals(property)) {
                return current.getFrequency()
            }
            if ("MouseJointDampingRatio".equals(property)) {
                return current.getDampingRatio()
            }
            return 0
        }
        if (joint.isInstanceOf[WheelJoint]) {
            val current : WheelJoint = joint.asInstanceOf[WheelJoint]
            if ("WheelJointAxisAngle".equals(property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            }
            if ("WheelJointTranslation".equals(property)) {
                return current.getJointTranslation() * scale
            }
            if ("WheelJointSpeed".equals(property)) {
                return Math.toDegrees(current.getJointSpeed())
            }
            if ("WheelJointMaxMotorTorque".equals(property)) {
                return current.getMaxMotorTorque()
            }
            if ("WheelJointMotorTorque".equals(property)) {
                return current.getMotorTorque(inverseDt)
            }
            if ("WheelJointMotorSpeed".equals(property)) {
                return Math.toDegrees(current.getMotorSpeed())
            }
            if ("WheelJointFrequency".equals(property)) {
                return current.getSpringFrequencyHz()
            }
            if ("WheelJointDampingRatio".equals(property)) {
                return current.getSpringDampingRatio()
            }
            if ("WheelJointMotorEnabled".equals(property)) {
                return (if (current.isMotorEnabled()) 1 else 0)
            }
            return 0
        }
        if (joint.isInstanceOf[FrictionJoint]) {
            val current : FrictionJoint = joint.asInstanceOf[FrictionJoint]
            if ("FrictionJointMaxForce".equals(property)) {
                return current.getMaxForce()
            }
            if ("FrictionJointMaxTorque".equals(property)) {
                return current.getMaxTorque()
            }
            return 0
        }
        if (joint.isInstanceOf[RopeJoint]) {
            val current : RopeJoint = joint.asInstanceOf[RopeJoint]
            if ("RopeJointMaxLength".equals(property)) {
                return current.getMaxLength() * scale
            }
            return 0
        }
        if (joint.isInstanceOf[WeldJoint]) {
            val current : WeldJoint = joint.asInstanceOf[WeldJoint]
            if ("WeldJointReferenceAngle".equals(property)) {
                return Math.toDegrees(current.getReferenceAngle())
            }
            if ("WeldJointFrequency".equals(property)) {
                return current.getFrequency()
            }
            if ("WeldJointDampingRatio".equals(property)) {
                return current.getDampingRatio()
            }
            return 0
        }
        return 0
    }

    def update(joint : Joint, property : String, value : Double, scale : Float) : Unit = {
        if (_root_.java.lang.Double.isNaN(value) || _root_.java.lang.Double.isInfinite(value)) {
            return
        }
        val v : Float = value.toFloat
        if (joint.isInstanceOf[DistanceJoint]) {
            val target : DistanceJoint = joint.asInstanceOf[DistanceJoint]
            if (property.equals("DistanceJointLength") && (v > 0)) {
                target.setLength(v / scale)
            } else if (property.equals("DistanceJointFrequency") && (v >= 0)) {
                target.setFrequency(v)
            } else if (property.equals("DistanceJointDampingRatio") && (v >= 0)) {
                target.setDampingRatio(v)
            }
        } else if (joint.isInstanceOf[RevoluteJoint]) {
            val target : RevoluteJoint = joint.asInstanceOf[RevoluteJoint]
            if (property.equals("RevoluteJointMaxMotorTorque") && (v >= 0)) {
                target.setMaxMotorTorque(v)
            } else if (property.equals("RevoluteJointMotorSpeed")) {
                target.setMotorSpeed(Math.toRadians(value).toFloat)
            }
        } else if (joint.isInstanceOf[PrismaticJoint]) {
            val target : PrismaticJoint = joint.asInstanceOf[PrismaticJoint]
            if (property.equals("PrismaticJointMaxMotorForce") && (v >= 0)) {
                target.setMaxMotorForce(v)
            } else if (property.equals("PrismaticJointMotorSpeed")) {
                target.setMotorSpeed(v / scale)
            }
        } else if (joint.isInstanceOf[MouseJoint]) {
            val target : MouseJoint = joint.asInstanceOf[MouseJoint]
            if (property.equals("MouseJointFrequency") && (v >= 0)) {
                target.setFrequency(v)
            } else if (property.equals("MouseJointDampingRatio") && (v >= 0)) {
                target.setDampingRatio(v)
            } else if (property.equals("MouseJointMaxForce") && (v >= 0)) {
                target.setMaxForce(v)
            }
        } else if (joint.isInstanceOf[WheelJoint]) {
            val target : WheelJoint = joint.asInstanceOf[WheelJoint]
            if (property.equals("WheelJointFrequency") && (v >= 0)) {
                target.setSpringFrequencyHz(v)
            } else if (property.equals("WheelJointDampingRatio") && (v >= 0)) {
                target.setSpringDampingRatio(v)
            } else if (property.equals("WheelJointMaxMotorTorque") && (v >= 0)) {
                target.setMaxMotorTorque(v)
            } else if (property.equals("WheelJointMotorSpeed")) {
                target.setMotorSpeed(Math.toRadians(value).toFloat)
            }
        } else if (joint.isInstanceOf[WeldJoint]) {
            val target : WeldJoint = joint.asInstanceOf[WeldJoint]
            if (property.equals("WeldJointFrequency") && (v >= 0)) {
                target.setFrequency(v)
            } else if (property.equals("WeldJointDampingRatio") && (v >= 0)) {
                target.setDampingRatio(v)
            }
        } else if (joint.isInstanceOf[FrictionJoint]) {
            val target : FrictionJoint = joint.asInstanceOf[FrictionJoint]
            if (property.equals("FrictionJointMaxTorque") && (v >= 0)) {
                target.setMaxTorque(v)
            } else if (property.equals("FrictionJointMaxForce") && (v >= 0)) {
                target.setMaxForce(v)
            }
        } else if (joint.isInstanceOf[GearJoint] && property.equals("GearJointRatio")) {
            (joint.asInstanceOf[GearJoint]).setRatio(v)
        } else if ((joint.isInstanceOf[RopeJoint] && property.equals("RopeJointMaxLength")) && (v > 0)) {
            (joint.asInstanceOf[RopeJoint]).setMaxLength(v / scale)
        }
    }

}


