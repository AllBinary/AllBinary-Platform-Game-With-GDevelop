// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.HashMap;
import org.jbox2d.common.Vec2;
import org.jbox2d.dynamics.joints.Joint;
import org.jbox2d.dynamics.joints.DistanceJoint;
import org.jbox2d.dynamics.joints.FrictionJoint;
import org.jbox2d.dynamics.joints.GearJoint;
import org.jbox2d.dynamics.joints.MouseJoint;
import org.jbox2d.dynamics.joints.PrismaticJoint;
import org.jbox2d.dynamics.joints.PulleyJoint;
import org.jbox2d.dynamics.joints.RevoluteJoint;
import org.jbox2d.dynamics.joints.RopeJoint;
import org.jbox2d.dynamics.joints.WeldJoint;
import org.jbox2d.dynamics.joints.WheelJoint;

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
class GDPhysicsJointSettings {
    private static function axisAngle(axis : Vec2) : Float {
        return ((Math.atan2(axis.y, axis.x)) * 180 / Math.PI);
    }

    private static function id(joints : HashMap<Null<Int>, Joint>, joint : Joint) : Int {
        for (jforeachN66097 in jre.lang.JavaIterable.of(joints.keySet())) {
            var key : Null<Int> = jforeachN66097;
            if (joint == joints.get(key)) {
                return key;
            }
        }
        return 0;
    }

    public static function read(joints : HashMap<Null<Int>, Joint>, joint : Joint, property : String, scale : Float, inverseDt : Float) : Float {
        if (Std.isOfType(joint, DistanceJoint)) {
            final current : DistanceJoint = (cast joint : DistanceJoint);
            if (("DistanceJointDampingRatio" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getDampingRatio());
            }
            if (("DistanceJointFrequency" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getFrequency());
            }
            if (("DistanceJointLength" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getLength()) *scale;
            }
            return 0.0;
        }
        if (Std.isOfType(joint, RevoluteJoint)) {
            final current : RevoluteJoint = (cast joint : RevoluteJoint);
            if (("RevoluteJointReferenceAngle" == property)) {
                return ((current.getReferenceAngle()) * 180 / Math.PI);
            }
            if (("RevoluteJointAngle" == property)) {
                return ((current.getJointAngle()) * 180 / Math.PI);
            }
            if (("RevoluteJointSpeed" == property)) {
                return ((current.getJointSpeed()) * 180 / Math.PI);
            }
            if (("RevoluteJointMinAngle" == property)) {
                return ((current.getLowerLimit()) * 180 / Math.PI);
            }
            if (("RevoluteJointMaxAngle" == property)) {
                return ((current.getUpperLimit()) * 180 / Math.PI);
            }
            if (("RevoluteJointMaxMotorTorque" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMaxMotorTorque());
            }
            if (("RevoluteJointMotorTorque" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMotorTorque(inverseDt));
            }
            if (("RevoluteJointMotorSpeed" == property)) {
                return ((current.getMotorSpeed()) * 180 / Math.PI);
            }
            if (("RevoluteJointMotorEnabled" == property)) {
                return (current.isMotorEnabled() ? 1 : 0);
            }
            if (("RevoluteJointLimitsEnabled" == property)) {
                return (current.isLimitEnabled() ? 1 : 0);
            }
            return 0.0;
        }
        if (Std.isOfType(joint, PrismaticJoint)) {
            final current : PrismaticJoint = (cast joint : PrismaticJoint);
            if (("PrismaticJointAxisAngle" == property)) {
                return jre.lang.JavaNumber.toFloat(GDPhysicsJointSettings.axisAngle(current.getLocalAxisA()));
            }
            if (("PrismaticJointSpeed" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getJointSpeed()) *scale;
            }
            if (("PrismaticJointTranslation" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getJointTranslation()) *scale;
            }
            if (("PrismaticJointReferenceAngle" == property)) {
                return ((current.getReferenceAngle()) * 180 / Math.PI);
            }
            if (("PrismaticJointMinTranslation" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getLowerLimit()) *scale;
            }
            if (("PrismaticJointMaxTranslation" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getUpperLimit()) *scale;
            }
            if (("PrismaticJointMotorForce" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMotorForce(inverseDt));
            }
            if (("PrismaticJointMotorSpeed" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMotorSpeed()) *scale;
            }
            if (("PrismaticJointMaxMotorForce" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMaxMotorForce());
            }
            if (("PrismaticJointMotorEnabled" == property)) {
                return (current.isMotorEnabled() ? 1 : 0);
            }
            if (("PrismaticJointLimitsEnabled" == property)) {
                return (current.isLimitEnabled() ? 1 : 0);
            }
            return 0.0;
        }
        if (Std.isOfType(joint, PulleyJoint)) {
            final current : PulleyJoint = (cast joint : PulleyJoint);
            if (("PulleyJointFirstLength" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getLengthA()) *scale;
            }
            if (("PulleyJointSecondLength" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getLengthB()) *scale;
            }
            if (("PulleyJointFirstGroundAnchorX" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getGroundAnchorA().x) *scale;
            }
            if (("PulleyJointFirstGroundAnchorY" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getGroundAnchorA().y) *scale;
            }
            if (("PulleyJointSecondGroundAnchorX" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getGroundAnchorB().x) *scale;
            }
            if (("PulleyJointSecondGroundAnchorY" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getGroundAnchorB().y) *scale;
            }
            if (("PulleyJointRatio" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getRatio());
            }
            return 0.0;
        }
        if (Std.isOfType(joint, GearJoint)) {
            final current : GearJoint = (cast joint : GearJoint);
            if (("GearJointRatio" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getRatio());
            }
            if (("GearJointFirstJoint" == property)) {
                return jre.lang.JavaNumber.toFloat(GDPhysicsJointSettings.id(joints, current.getJoint1()));
            }
            if (("GearJointSecondJoint" == property)) {
                return jre.lang.JavaNumber.toFloat(GDPhysicsJointSettings.id(joints, current.getJoint2()));
            }
            return 0.0;
        }
        if (Std.isOfType(joint, MouseJoint)) {
            final current : MouseJoint = (cast joint : MouseJoint);
            if (("MouseJointTargetX" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getTarget().x) *scale;
            }
            if (("MouseJointTargetY" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getTarget().y) *scale;
            }
            if (("MouseJointMaxForce" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMaxForce());
            }
            if (("MouseJointFrequency" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getFrequency());
            }
            if (("MouseJointDampingRatio" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getDampingRatio());
            }
            return 0.0;
        }
        if (Std.isOfType(joint, WheelJoint)) {
            final current : WheelJoint = (cast joint : WheelJoint);
            if (("WheelJointAxisAngle" == property)) {
                return jre.lang.JavaNumber.toFloat(GDPhysicsJointSettings.axisAngle(current.getLocalAxisA()));
            }
            if (("WheelJointTranslation" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getJointTranslation()) *scale;
            }
            if (("WheelJointSpeed" == property)) {
                return ((current.getJointSpeed()) * 180 / Math.PI);
            }
            if (("WheelJointMaxMotorTorque" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMaxMotorTorque());
            }
            if (("WheelJointMotorTorque" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMotorTorque(inverseDt));
            }
            if (("WheelJointMotorSpeed" == property)) {
                return ((current.getMotorSpeed()) * 180 / Math.PI);
            }
            if (("WheelJointFrequency" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getSpringFrequencyHz());
            }
            if (("WheelJointDampingRatio" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getSpringDampingRatio());
            }
            if (("WheelJointMotorEnabled" == property)) {
                return (current.isMotorEnabled() ? 1 : 0);
            }
            return 0.0;
        }
        if (Std.isOfType(joint, FrictionJoint)) {
            final current : FrictionJoint = (cast joint : FrictionJoint);
            if (("FrictionJointMaxForce" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMaxForce());
            }
            if (("FrictionJointMaxTorque" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMaxTorque());
            }
            return 0.0;
        }
        if (Std.isOfType(joint, RopeJoint)) {
            final current : RopeJoint = (cast joint : RopeJoint);
            if (("RopeJointMaxLength" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getMaxLength()) *scale;
            }
            return 0.0;
        }
        if (Std.isOfType(joint, WeldJoint)) {
            final current : WeldJoint = (cast joint : WeldJoint);
            if (("WeldJointReferenceAngle" == property)) {
                return ((current.getReferenceAngle()) * 180 / Math.PI);
            }
            if (("WeldJointFrequency" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getFrequency());
            }
            if (("WeldJointDampingRatio" == property)) {
                return jre.lang.JavaNumber.toFloat(current.getDampingRatio());
            }
            return 0.0;
        }
        return 0.0;
    }

    public static function update(joint : Joint, property : String, value : Float, scale : Float) : Void {
        if (Math.isNaN(value) || (Math.abs(value) == Math.POSITIVE_INFINITY)) {
            return;
        }
        final v : Float = value;
        if (Std.isOfType(joint, DistanceJoint)) {
            final target : DistanceJoint = (cast joint : DistanceJoint);
            if ((property == "DistanceJointLength") && v > 0.0) {
                target.setLength(v / scale);
            } else if ((property == "DistanceJointFrequency") && v >= 0.0) {
                target.setFrequency(v);
            } else if ((property == "DistanceJointDampingRatio") && v >= 0.0) {
                target.setDampingRatio(v);
            }
        } else if (Std.isOfType(joint, RevoluteJoint)) {
            final target : RevoluteJoint = (cast joint : RevoluteJoint);
            if ((property == "RevoluteJointMaxMotorTorque") && v >= 0.0) {
                target.setMaxMotorTorque(v);
            } else if ((property == "RevoluteJointMotorSpeed")) {
                target.setMotorSpeed(((value) * Math.PI / 180));
            }
        } else if (Std.isOfType(joint, PrismaticJoint)) {
            final target : PrismaticJoint = (cast joint : PrismaticJoint);
            if ((property == "PrismaticJointMaxMotorForce") && v >= 0.0) {
                target.setMaxMotorForce(v);
            } else if ((property == "PrismaticJointMotorSpeed")) {
                target.setMotorSpeed(v / scale);
            }
        } else if (Std.isOfType(joint, MouseJoint)) {
            final target : MouseJoint = (cast joint : MouseJoint);
            if ((property == "MouseJointFrequency") && v >= 0.0) {
                target.setFrequency(v);
            } else if ((property == "MouseJointDampingRatio") && v >= 0.0) {
                target.setDampingRatio(v);
            } else if ((property == "MouseJointMaxForce") && v >= 0.0) {
                target.setMaxForce(v);
            }
        } else if (Std.isOfType(joint, WheelJoint)) {
            final target : WheelJoint = (cast joint : WheelJoint);
            if ((property == "WheelJointFrequency") && v >= 0.0) {
                target.setSpringFrequencyHz(v);
            } else if ((property == "WheelJointDampingRatio") && v >= 0.0) {
                target.setSpringDampingRatio(v);
            } else if ((property == "WheelJointMaxMotorTorque") && v >= 0.0) {
                target.setMaxMotorTorque(v);
            } else if ((property == "WheelJointMotorSpeed")) {
                target.setMotorSpeed(((value) * Math.PI / 180));
            }
        } else if (Std.isOfType(joint, WeldJoint)) {
            final target : WeldJoint = (cast joint : WeldJoint);
            if ((property == "WeldJointFrequency") && v >= 0.0) {
                target.setFrequency(v);
            } else if ((property == "WeldJointDampingRatio") && v >= 0.0) {
                target.setDampingRatio(v);
            }
        } else if (Std.isOfType(joint, FrictionJoint)) {
            final target : FrictionJoint = (cast joint : FrictionJoint);
            if ((property == "FrictionJointMaxTorque") && v >= 0.0) {
                target.setMaxTorque(v);
            } else if ((property == "FrictionJointMaxForce") && v >= 0.0) {
                target.setMaxForce(v);
            }
        } else if (Std.isOfType(joint, GearJoint) && (property == "GearJointRatio")) {
            ((cast joint : GearJoint)).setRatio(v);
        } else if (Std.isOfType(joint, RopeJoint) && (property == "RopeJointMaxLength") && v > 0.0) {
            ((cast joint : RopeJoint)).setMaxLength(v / scale);
        }
    }

    public function new() {
    }
}

