// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/org/jbox2d/common/Vec2.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/Joint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/DistanceJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/FrictionJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/GearJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/MouseJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/PrismaticJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/PulleyJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/RevoluteJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/RopeJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/WeldJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/WheelJoint.dart';

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
class GDPhysicsJointSettings {
    

    static double axisAngle(Vec2 axis) {
        return JMath.toDegrees(JMath.atan2(axis.y, axis.x));
    }
    

    static int id(HashMap joints, Joint joint) {
        for (int key in jiterate<int>(joints.keySet())) {
            if (identical(joint, joints.get(key))) {
                return key;
            }
        }
        return 0;
    }
    

    static double read(HashMap joints, Joint joint, String property, double scale, double inverseDt) {
        if ((joint is DistanceJoint)) {
            final DistanceJoint current = joint;
            if (("DistanceJointDampingRatio" == property)) {
                return current.getDampingRatio();
            }
            if (("DistanceJointFrequency" == property)) {
                return current.getFrequency();
            }
            if (("DistanceJointLength" == property)) {
                return jfloat(current.getLength() * scale);
            }
            return 0.0;
        }
        if ((joint is RevoluteJoint)) {
            final RevoluteJoint current = joint;
            if (("RevoluteJointReferenceAngle" == property)) {
                return JMath.toDegrees(current.getReferenceAngle());
            }
            if (("RevoluteJointAngle" == property)) {
                return JMath.toDegrees(current.getJointAngle());
            }
            if (("RevoluteJointSpeed" == property)) {
                return JMath.toDegrees(current.getJointSpeed());
            }
            if (("RevoluteJointMinAngle" == property)) {
                return JMath.toDegrees(current.getLowerLimit());
            }
            if (("RevoluteJointMaxAngle" == property)) {
                return JMath.toDegrees(current.getUpperLimit());
            }
            if (("RevoluteJointMaxMotorTorque" == property)) {
                return current.getMaxMotorTorque();
            }
            if (("RevoluteJointMotorTorque" == property)) {
                return current.getMotorTorque(inverseDt);
            }
            if (("RevoluteJointMotorSpeed" == property)) {
                return JMath.toDegrees(current.getMotorSpeed());
            }
            if (("RevoluteJointMotorEnabled" == property)) {
                return ((current.isMotorEnabled() ? 1 : 0)).toDouble();
            }
            if (("RevoluteJointLimitsEnabled" == property)) {
                return ((current.isLimitEnabled() ? 1 : 0)).toDouble();
            }
            return 0.0;
        }
        if ((joint is PrismaticJoint)) {
            final PrismaticJoint current = joint;
            if (("PrismaticJointAxisAngle" == property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());
            }
            if (("PrismaticJointSpeed" == property)) {
                return jfloat(current.getJointSpeed() * scale);
            }
            if (("PrismaticJointTranslation" == property)) {
                return jfloat(current.getJointTranslation() * scale);
            }
            if (("PrismaticJointReferenceAngle" == property)) {
                return JMath.toDegrees(current.getReferenceAngle());
            }
            if (("PrismaticJointMinTranslation" == property)) {
                return jfloat(current.getLowerLimit() * scale);
            }
            if (("PrismaticJointMaxTranslation" == property)) {
                return jfloat(current.getUpperLimit() * scale);
            }
            if (("PrismaticJointMotorForce" == property)) {
                return current.getMotorForce(inverseDt);
            }
            if (("PrismaticJointMotorSpeed" == property)) {
                return jfloat(current.getMotorSpeed() * scale);
            }
            if (("PrismaticJointMaxMotorForce" == property)) {
                return current.getMaxMotorForce();
            }
            if (("PrismaticJointMotorEnabled" == property)) {
                return ((current.isMotorEnabled() ? 1 : 0)).toDouble();
            }
            if (("PrismaticJointLimitsEnabled" == property)) {
                return ((current.isLimitEnabled() ? 1 : 0)).toDouble();
            }
            return 0.0;
        }
        if ((joint is PulleyJoint)) {
            final PulleyJoint current = joint;
            if (("PulleyJointFirstLength" == property)) {
                return jfloat(current.getLengthA() * scale);
            }
            if (("PulleyJointSecondLength" == property)) {
                return jfloat(current.getLengthB() * scale);
            }
            if (("PulleyJointFirstGroundAnchorX" == property)) {
                return jfloat(current.getGroundAnchorA().x * scale);
            }
            if (("PulleyJointFirstGroundAnchorY" == property)) {
                return jfloat(current.getGroundAnchorA().y * scale);
            }
            if (("PulleyJointSecondGroundAnchorX" == property)) {
                return jfloat(current.getGroundAnchorB().x * scale);
            }
            if (("PulleyJointSecondGroundAnchorY" == property)) {
                return jfloat(current.getGroundAnchorB().y * scale);
            }
            if (("PulleyJointRatio" == property)) {
                return current.getRatio();
            }
            return 0.0;
        }
        if ((joint is GearJoint)) {
            final GearJoint current = joint;
            if (("GearJointRatio" == property)) {
                return current.getRatio();
            }
            if (("GearJointFirstJoint" == property)) {
                return (GDPhysicsJointSettings.id(joints, current.getJoint1())).toDouble();
            }
            if (("GearJointSecondJoint" == property)) {
                return (GDPhysicsJointSettings.id(joints, current.getJoint2())).toDouble();
            }
            return 0.0;
        }
        if ((joint is MouseJoint)) {
            final MouseJoint current = joint;
            if (("MouseJointTargetX" == property)) {
                return jfloat(current.getTarget().x * scale);
            }
            if (("MouseJointTargetY" == property)) {
                return jfloat(current.getTarget().y * scale);
            }
            if (("MouseJointMaxForce" == property)) {
                return current.getMaxForce();
            }
            if (("MouseJointFrequency" == property)) {
                return current.getFrequency();
            }
            if (("MouseJointDampingRatio" == property)) {
                return current.getDampingRatio();
            }
            return 0.0;
        }
        if ((joint is WheelJoint)) {
            final WheelJoint current = joint;
            if (("WheelJointAxisAngle" == property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());
            }
            if (("WheelJointTranslation" == property)) {
                return jfloat(current.getJointTranslation() * scale);
            }
            if (("WheelJointSpeed" == property)) {
                return JMath.toDegrees(current.getJointSpeed());
            }
            if (("WheelJointMaxMotorTorque" == property)) {
                return current.getMaxMotorTorque();
            }
            if (("WheelJointMotorTorque" == property)) {
                return current.getMotorTorque(inverseDt);
            }
            if (("WheelJointMotorSpeed" == property)) {
                return JMath.toDegrees(current.getMotorSpeed());
            }
            if (("WheelJointFrequency" == property)) {
                return current.getSpringFrequencyHz();
            }
            if (("WheelJointDampingRatio" == property)) {
                return current.getSpringDampingRatio();
            }
            if (("WheelJointMotorEnabled" == property)) {
                return ((current.isMotorEnabled() ? 1 : 0)).toDouble();
            }
            return 0.0;
        }
        if ((joint is FrictionJoint)) {
            final FrictionJoint current = joint;
            if (("FrictionJointMaxForce" == property)) {
                return current.getMaxForce();
            }
            if (("FrictionJointMaxTorque" == property)) {
                return current.getMaxTorque();
            }
            return 0.0;
        }
        if ((joint is RopeJoint)) {
            final RopeJoint current = joint;
            if (("RopeJointMaxLength" == property)) {
                return jfloat(current.getMaxLength() * scale);
            }
            return 0.0;
        }
        if ((joint is WeldJoint)) {
            final WeldJoint current = joint;
            if (("WeldJointReferenceAngle" == property)) {
                return JMath.toDegrees(current.getReferenceAngle());
            }
            if (("WeldJointFrequency" == property)) {
                return current.getFrequency();
            }
            if (("WeldJointDampingRatio" == property)) {
                return current.getDampingRatio();
            }
            return 0.0;
        }
        return 0.0;
    }
    

    static void update(Joint joint, String property, double value, double scale) {
        if (Double.isNaN(value) || Double.isInfinite(value)) {
            return;
        }
        final double v = jfloat(value);
        if ((joint is DistanceJoint)) {
            final DistanceJoint target = joint;
            if ((property == "DistanceJointLength") && v > 0.0) {
                target.setLength(jfloat(v / scale));
            } else if ((property == "DistanceJointFrequency") && v >= 0.0) {
                target.setFrequency(v);
            } else if ((property == "DistanceJointDampingRatio") && v >= 0.0) {
                target.setDampingRatio(v);
            }
        } else if ((joint is RevoluteJoint)) {
            final RevoluteJoint target = joint;
            if ((property == "RevoluteJointMaxMotorTorque") && v >= 0.0) {
                target.setMaxMotorTorque(v);
            } else if ((property == "RevoluteJointMotorSpeed")) {
                target.setMotorSpeed(jfloat(JMath.toRadians(value)));
            }
        } else if ((joint is PrismaticJoint)) {
            final PrismaticJoint target = joint;
            if ((property == "PrismaticJointMaxMotorForce") && v >= 0.0) {
                target.setMaxMotorForce(v);
            } else if ((property == "PrismaticJointMotorSpeed")) {
                target.setMotorSpeed(jfloat(v / scale));
            }
        } else if ((joint is MouseJoint)) {
            final MouseJoint target = joint;
            if ((property == "MouseJointFrequency") && v >= 0.0) {
                target.setFrequency(v);
            } else if ((property == "MouseJointDampingRatio") && v >= 0.0) {
                target.setDampingRatio(v);
            } else if ((property == "MouseJointMaxForce") && v >= 0.0) {
                target.setMaxForce(v);
            }
        } else if ((joint is WheelJoint)) {
            final WheelJoint target = joint;
            if ((property == "WheelJointFrequency") && v >= 0.0) {
                target.setSpringFrequencyHz(v);
            } else if ((property == "WheelJointDampingRatio") && v >= 0.0) {
                target.setSpringDampingRatio(v);
            } else if ((property == "WheelJointMaxMotorTorque") && v >= 0.0) {
                target.setMaxMotorTorque(v);
            } else if ((property == "WheelJointMotorSpeed")) {
                target.setMotorSpeed(jfloat(JMath.toRadians(value)));
            }
        } else if ((joint is WeldJoint)) {
            final WeldJoint target = joint;
            if ((property == "WeldJointFrequency") && v >= 0.0) {
                target.setFrequency(v);
            } else if ((property == "WeldJointDampingRatio") && v >= 0.0) {
                target.setDampingRatio(v);
            }
        } else if ((joint is FrictionJoint)) {
            final FrictionJoint target = joint;
            if ((property == "FrictionJointMaxTorque") && v >= 0.0) {
                target.setMaxTorque(v);
            } else if ((property == "FrictionJointMaxForce") && v >= 0.0) {
                target.setMaxForce(v);
            }
        } else if ((joint is GearJoint) && (property == "GearJointRatio")) {
            (joint).setRatio(v);
        } else if ((joint is RopeJoint) && (property == "RopeJointMaxLength") && v > 0.0) {
            (joint).setMaxLength(jfloat(v / scale));
        }
    }
}

