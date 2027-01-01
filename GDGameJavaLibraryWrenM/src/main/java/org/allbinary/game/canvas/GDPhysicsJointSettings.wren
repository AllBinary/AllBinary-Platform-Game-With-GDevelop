// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
class GDPhysicsJointSettings is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPhysicsJointSettings" }


  initZeroes_GDPhysicsJointSettings() {
  }
  initFields_GDPhysicsJointSettings() {
  }

  construct new() {
    initZeroes_GDPhysicsJointSettings()
    super()
    initFields_GDPhysicsJointSettings()
  }
    

    static axisAngle(axis) {
        return (((axis.y).atan(axis.x)) * 180 / Num.pi)
    }
    

    static id(joints, joint) {
        for (key in JR.iterable(joints.keySet())) {
            if ((joint == joints.get(key))) {
                return key
            }
        }
        return 0
    }
    

    static read(joints, joint, property, scale, inverseDt) {
        if ((joint is DistanceJoint)) {
            var current = joint
            if (JR.objectEquals("DistanceJointDampingRatio", property)) {
                return current.getDampingRatio()
            }
            if (JR.objectEquals("DistanceJointFrequency", property)) {
                return current.getFrequency()
            }
            if (JR.objectEquals("DistanceJointLength", property)) {
                return (current.getLength() * scale)
            }
            return 0
        }
        if ((joint is RevoluteJoint)) {
            var current = joint
            if (JR.objectEquals("RevoluteJointReferenceAngle", property)) {
                return ((current.getReferenceAngle()) * 180 / Num.pi)
            }
            if (JR.objectEquals("RevoluteJointAngle", property)) {
                return ((current.getJointAngle()) * 180 / Num.pi)
            }
            if (JR.objectEquals("RevoluteJointSpeed", property)) {
                return ((current.getJointSpeed()) * 180 / Num.pi)
            }
            if (JR.objectEquals("RevoluteJointMinAngle", property)) {
                return ((current.getLowerLimit()) * 180 / Num.pi)
            }
            if (JR.objectEquals("RevoluteJointMaxAngle", property)) {
                return ((current.getUpperLimit()) * 180 / Num.pi)
            }
            if (JR.objectEquals("RevoluteJointMaxMotorTorque", property)) {
                return current.getMaxMotorTorque()
            }
            if (JR.objectEquals("RevoluteJointMotorTorque", property)) {
                return current.getMotorTorque(inverseDt)
            }
            if (JR.objectEquals("RevoluteJointMotorSpeed", property)) {
                return ((current.getMotorSpeed()) * 180 / Num.pi)
            }
            if (JR.objectEquals("RevoluteJointMotorEnabled", property)) {
                return (current.isMotorEnabled() ? 1 : 0)
            }
            if (JR.objectEquals("RevoluteJointLimitsEnabled", property)) {
                return (current.isLimitEnabled() ? 1 : 0)
            }
            return 0
        }
        if ((joint is PrismaticJoint)) {
            var current = joint
            if (JR.objectEquals("PrismaticJointAxisAngle", property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            }
            if (JR.objectEquals("PrismaticJointSpeed", property)) {
                return (current.getJointSpeed() * scale)
            }
            if (JR.objectEquals("PrismaticJointTranslation", property)) {
                return (current.getJointTranslation() * scale)
            }
            if (JR.objectEquals("PrismaticJointReferenceAngle", property)) {
                return ((current.getReferenceAngle()) * 180 / Num.pi)
            }
            if (JR.objectEquals("PrismaticJointMinTranslation", property)) {
                return (current.getLowerLimit() * scale)
            }
            if (JR.objectEquals("PrismaticJointMaxTranslation", property)) {
                return (current.getUpperLimit() * scale)
            }
            if (JR.objectEquals("PrismaticJointMotorForce", property)) {
                return current.getMotorForce(inverseDt)
            }
            if (JR.objectEquals("PrismaticJointMotorSpeed", property)) {
                return (current.getMotorSpeed() * scale)
            }
            if (JR.objectEquals("PrismaticJointMaxMotorForce", property)) {
                return current.getMaxMotorForce()
            }
            if (JR.objectEquals("PrismaticJointMotorEnabled", property)) {
                return (current.isMotorEnabled() ? 1 : 0)
            }
            if (JR.objectEquals("PrismaticJointLimitsEnabled", property)) {
                return (current.isLimitEnabled() ? 1 : 0)
            }
            return 0
        }
        if ((joint is PulleyJoint)) {
            var current = joint
            if (JR.objectEquals("PulleyJointFirstLength", property)) {
                return (current.getLengthA() * scale)
            }
            if (JR.objectEquals("PulleyJointSecondLength", property)) {
                return (current.getLengthB() * scale)
            }
            if (JR.objectEquals("PulleyJointFirstGroundAnchorX", property)) {
                return (current.getGroundAnchorA().x * scale)
            }
            if (JR.objectEquals("PulleyJointFirstGroundAnchorY", property)) {
                return (current.getGroundAnchorA().y * scale)
            }
            if (JR.objectEquals("PulleyJointSecondGroundAnchorX", property)) {
                return (current.getGroundAnchorB().x * scale)
            }
            if (JR.objectEquals("PulleyJointSecondGroundAnchorY", property)) {
                return (current.getGroundAnchorB().y * scale)
            }
            if (JR.objectEquals("PulleyJointRatio", property)) {
                return current.getRatio()
            }
            return 0
        }
        if ((joint is GearJoint)) {
            var current = joint
            if (JR.objectEquals("GearJointRatio", property)) {
                return current.getRatio()
            }
            if (JR.objectEquals("GearJointFirstJoint", property)) {
                return GDPhysicsJointSettings.id(joints, current.getJoint1())
            }
            if (JR.objectEquals("GearJointSecondJoint", property)) {
                return GDPhysicsJointSettings.id(joints, current.getJoint2())
            }
            return 0
        }
        if ((joint is MouseJoint)) {
            var current = joint
            if (JR.objectEquals("MouseJointTargetX", property)) {
                return (current.getTarget().x * scale)
            }
            if (JR.objectEquals("MouseJointTargetY", property)) {
                return (current.getTarget().y * scale)
            }
            if (JR.objectEquals("MouseJointMaxForce", property)) {
                return current.getMaxForce()
            }
            if (JR.objectEquals("MouseJointFrequency", property)) {
                return current.getFrequency()
            }
            if (JR.objectEquals("MouseJointDampingRatio", property)) {
                return current.getDampingRatio()
            }
            return 0
        }
        if ((joint is WheelJoint)) {
            var current = joint
            if (JR.objectEquals("WheelJointAxisAngle", property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
            }
            if (JR.objectEquals("WheelJointTranslation", property)) {
                return (current.getJointTranslation() * scale)
            }
            if (JR.objectEquals("WheelJointSpeed", property)) {
                return ((current.getJointSpeed()) * 180 / Num.pi)
            }
            if (JR.objectEquals("WheelJointMaxMotorTorque", property)) {
                return current.getMaxMotorTorque()
            }
            if (JR.objectEquals("WheelJointMotorTorque", property)) {
                return current.getMotorTorque(inverseDt)
            }
            if (JR.objectEquals("WheelJointMotorSpeed", property)) {
                return ((current.getMotorSpeed()) * 180 / Num.pi)
            }
            if (JR.objectEquals("WheelJointFrequency", property)) {
                return current.getSpringFrequencyHz()
            }
            if (JR.objectEquals("WheelJointDampingRatio", property)) {
                return current.getSpringDampingRatio()
            }
            if (JR.objectEquals("WheelJointMotorEnabled", property)) {
                return (current.isMotorEnabled() ? 1 : 0)
            }
            return 0
        }
        if ((joint is FrictionJoint)) {
            var current = joint
            if (JR.objectEquals("FrictionJointMaxForce", property)) {
                return current.getMaxForce()
            }
            if (JR.objectEquals("FrictionJointMaxTorque", property)) {
                return current.getMaxTorque()
            }
            return 0
        }
        if ((joint is RopeJoint)) {
            var current = joint
            if (JR.objectEquals("RopeJointMaxLength", property)) {
                return (current.getMaxLength() * scale)
            }
            return 0
        }
        if ((joint is WeldJoint)) {
            var current = joint
            if (JR.objectEquals("WeldJointReferenceAngle", property)) {
                return ((current.getReferenceAngle()) * 180 / Num.pi)
            }
            if (JR.objectEquals("WeldJointFrequency", property)) {
                return current.getFrequency()
            }
            if (JR.objectEquals("WeldJointDampingRatio", property)) {
                return current.getDampingRatio()
            }
            return 0
        }
        return 0
    }
    

    static update(joint, property, value, scale) {
        if ((Double.isNaN(value) || Double.isInfinite(value))) {
            return
        }
        var v = value
        if ((joint is DistanceJoint)) {
            var target = joint
            if ((JR.objectEquals(property, "DistanceJointLength") && (v > 0))) {
                target.setLength((v / scale))
            } else if ((JR.objectEquals(property, "DistanceJointFrequency") && (v >= 0))) {
                target.setFrequency(v)
            } else if ((JR.objectEquals(property, "DistanceJointDampingRatio") && (v >= 0))) {
                target.setDampingRatio(v)
            }
        } else if ((joint is RevoluteJoint)) {
            var target = joint
            if ((JR.objectEquals(property, "RevoluteJointMaxMotorTorque") && (v >= 0))) {
                target.setMaxMotorTorque(v)
            } else if (JR.objectEquals(property, "RevoluteJointMotorSpeed")) {
                target.setMotorSpeed(((value) * Num.pi / 180))
            }
        } else if ((joint is PrismaticJoint)) {
            var target = joint
            if ((JR.objectEquals(property, "PrismaticJointMaxMotorForce") && (v >= 0))) {
                target.setMaxMotorForce(v)
            } else if (JR.objectEquals(property, "PrismaticJointMotorSpeed")) {
                target.setMotorSpeed((v / scale))
            }
        } else if ((joint is MouseJoint)) {
            var target = joint
            if ((JR.objectEquals(property, "MouseJointFrequency") && (v >= 0))) {
                target.setFrequency(v)
            } else if ((JR.objectEquals(property, "MouseJointDampingRatio") && (v >= 0))) {
                target.setDampingRatio(v)
            } else if ((JR.objectEquals(property, "MouseJointMaxForce") && (v >= 0))) {
                target.setMaxForce(v)
            }
        } else if ((joint is WheelJoint)) {
            var target = joint
            if ((JR.objectEquals(property, "WheelJointFrequency") && (v >= 0))) {
                target.setSpringFrequencyHz(v)
            } else if ((JR.objectEquals(property, "WheelJointDampingRatio") && (v >= 0))) {
                target.setSpringDampingRatio(v)
            } else if ((JR.objectEquals(property, "WheelJointMaxMotorTorque") && (v >= 0))) {
                target.setMaxMotorTorque(v)
            } else if (JR.objectEquals(property, "WheelJointMotorSpeed")) {
                target.setMotorSpeed(((value) * Num.pi / 180))
            }
        } else if ((joint is WeldJoint)) {
            var target = joint
            if ((JR.objectEquals(property, "WeldJointFrequency") && (v >= 0))) {
                target.setFrequency(v)
            } else if ((JR.objectEquals(property, "WeldJointDampingRatio") && (v >= 0))) {
                target.setDampingRatio(v)
            }
        } else if ((joint is FrictionJoint)) {
            var target = joint
            if ((JR.objectEquals(property, "FrictionJointMaxTorque") && (v >= 0))) {
                target.setMaxTorque(v)
            } else if ((JR.objectEquals(property, "FrictionJointMaxForce") && (v >= 0))) {
                target.setMaxForce(v)
            }
        } else if (((joint is GearJoint) && JR.objectEquals(property, "GearJointRatio"))) {
            (joint).setRatio(v)
        } else if ((((joint is RopeJoint) && JR.objectEquals(property, "RopeJointMaxLength")) && (v > 0))) {
            (joint).setMaxLength((v / scale))
        }
    }
}

import "../../../../org/jbox2d/dynamics/joints/DistanceJoint" for DistanceJoint
import "../../../../org/jbox2d/dynamics/joints/FrictionJoint" for FrictionJoint
import "../../../../org/jbox2d/dynamics/joints/GearJoint" for GearJoint
import "../../../../org/jbox2d/dynamics/joints/MouseJoint" for MouseJoint
import "../../../../org/jbox2d/dynamics/joints/PrismaticJoint" for PrismaticJoint
import "../../../../org/jbox2d/dynamics/joints/PulleyJoint" for PulleyJoint
import "../../../../org/jbox2d/dynamics/joints/RevoluteJoint" for RevoluteJoint
import "../../../../org/jbox2d/dynamics/joints/RopeJoint" for RopeJoint
import "../../../../org/jbox2d/dynamics/joints/WeldJoint" for WeldJoint
import "../../../../org/jbox2d/dynamics/joints/WheelJoint" for WheelJoint
import "../../../../java/lang/Double" for Double

