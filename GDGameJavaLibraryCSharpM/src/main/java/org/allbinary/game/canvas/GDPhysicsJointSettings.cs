// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Vec2 = org.jbox2d.common.Vec2;
using Joint = org.jbox2d.dynamics.joints.Joint;
using DistanceJoint = org.jbox2d.dynamics.joints.DistanceJoint;
using FrictionJoint = org.jbox2d.dynamics.joints.FrictionJoint;
using GearJoint = org.jbox2d.dynamics.joints.GearJoint;
using MouseJoint = org.jbox2d.dynamics.joints.MouseJoint;
using PrismaticJoint = org.jbox2d.dynamics.joints.PrismaticJoint;
using PulleyJoint = org.jbox2d.dynamics.joints.PulleyJoint;
using RevoluteJoint = org.jbox2d.dynamics.joints.RevoluteJoint;
using RopeJoint = org.jbox2d.dynamics.joints.RopeJoint;
using WeldJoint = org.jbox2d.dynamics.joints.WeldJoint;
using WheelJoint = org.jbox2d.dynamics.joints.WheelJoint;

namespace org.allbinary.game.canvas;

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
public class GDPhysicsJointSettings
{
    private static double axisAngle(Vec2 axis)
    {
        return ((Math.Atan2(axis.y, axis.x)) * 57.29577951308232);
    }

    private static int id(HashMap<int?, Joint> joints, Joint joint)
    {
        foreach (int? key in joints.keySet()) {
            if (joint == joints.get(key)) {
                return ((int) key);
            }
        }
        return 0;
    }

    public static double read(HashMap<int?, Joint> joints, Joint joint, string property, float scale, float inverseDt)
    {
        if (joint is DistanceJoint) {
            DistanceJoint current_swtLocal0 = ((DistanceJoint) joint);
            if ("DistanceJointDampingRatio".Equals(property)) {
                return current_swtLocal0.getDampingRatio();
            }
            if ("DistanceJointFrequency".Equals(property)) {
                return current_swtLocal0.getFrequency();
            }
            if ("DistanceJointLength".Equals(property)) {
                return current_swtLocal0.getLength() * scale;
            }
            return 0.0;
        }
        if (joint is RevoluteJoint) {
            RevoluteJoint current_swtLocal1 = ((RevoluteJoint) joint);
            if ("RevoluteJointReferenceAngle".Equals(property)) {
                return ((current_swtLocal1.getReferenceAngle()) * 57.29577951308232);
            }
            if ("RevoluteJointAngle".Equals(property)) {
                return ((current_swtLocal1.getJointAngle()) * 57.29577951308232);
            }
            if ("RevoluteJointSpeed".Equals(property)) {
                return ((current_swtLocal1.getJointSpeed()) * 57.29577951308232);
            }
            if ("RevoluteJointMinAngle".Equals(property)) {
                return ((current_swtLocal1.getLowerLimit()) * 57.29577951308232);
            }
            if ("RevoluteJointMaxAngle".Equals(property)) {
                return ((current_swtLocal1.getUpperLimit()) * 57.29577951308232);
            }
            if ("RevoluteJointMaxMotorTorque".Equals(property)) {
                return current_swtLocal1.getMaxMotorTorque();
            }
            if ("RevoluteJointMotorTorque".Equals(property)) {
                return current_swtLocal1.getMotorTorque(inverseDt);
            }
            if ("RevoluteJointMotorSpeed".Equals(property)) {
                return ((current_swtLocal1.getMotorSpeed()) * 57.29577951308232);
            }
            if ("RevoluteJointMotorEnabled".Equals(property)) {
                return ((double) ((current_swtLocal1.isMotorEnabled() ? 1 : 0)));
            }
            if ("RevoluteJointLimitsEnabled".Equals(property)) {
                return ((double) ((current_swtLocal1.isLimitEnabled() ? 1 : 0)));
            }
            return 0.0;
        }
        if (joint is PrismaticJoint) {
            PrismaticJoint current_swtLocal2 = ((PrismaticJoint) joint);
            if ("PrismaticJointAxisAngle".Equals(property)) {
                return GDPhysicsJointSettings.axisAngle(current_swtLocal2.getLocalAxisA());
            }
            if ("PrismaticJointSpeed".Equals(property)) {
                return current_swtLocal2.getJointSpeed() * scale;
            }
            if ("PrismaticJointTranslation".Equals(property)) {
                return current_swtLocal2.getJointTranslation() * scale;
            }
            if ("PrismaticJointReferenceAngle".Equals(property)) {
                return ((current_swtLocal2.getReferenceAngle()) * 57.29577951308232);
            }
            if ("PrismaticJointMinTranslation".Equals(property)) {
                return current_swtLocal2.getLowerLimit() * scale;
            }
            if ("PrismaticJointMaxTranslation".Equals(property)) {
                return current_swtLocal2.getUpperLimit() * scale;
            }
            if ("PrismaticJointMotorForce".Equals(property)) {
                return current_swtLocal2.getMotorForce(inverseDt);
            }
            if ("PrismaticJointMotorSpeed".Equals(property)) {
                return current_swtLocal2.getMotorSpeed() * scale;
            }
            if ("PrismaticJointMaxMotorForce".Equals(property)) {
                return current_swtLocal2.getMaxMotorForce();
            }
            if ("PrismaticJointMotorEnabled".Equals(property)) {
                return ((double) ((current_swtLocal2.isMotorEnabled() ? 1 : 0)));
            }
            if ("PrismaticJointLimitsEnabled".Equals(property)) {
                return ((double) ((current_swtLocal2.isLimitEnabled() ? 1 : 0)));
            }
            return 0.0;
        }
        if (joint is PulleyJoint) {
            PulleyJoint current_swtLocal3 = ((PulleyJoint) joint);
            if ("PulleyJointFirstLength".Equals(property)) {
                return current_swtLocal3.getLengthA() * scale;
            }
            if ("PulleyJointSecondLength".Equals(property)) {
                return current_swtLocal3.getLengthB() * scale;
            }
            if ("PulleyJointFirstGroundAnchorX".Equals(property)) {
                return current_swtLocal3.getGroundAnchorA().x * scale;
            }
            if ("PulleyJointFirstGroundAnchorY".Equals(property)) {
                return current_swtLocal3.getGroundAnchorA().y * scale;
            }
            if ("PulleyJointSecondGroundAnchorX".Equals(property)) {
                return current_swtLocal3.getGroundAnchorB().x * scale;
            }
            if ("PulleyJointSecondGroundAnchorY".Equals(property)) {
                return current_swtLocal3.getGroundAnchorB().y * scale;
            }
            if ("PulleyJointRatio".Equals(property)) {
                return current_swtLocal3.getRatio();
            }
            return 0.0;
        }
        if (joint is GearJoint) {
            GearJoint current_swtLocal4 = ((GearJoint) joint);
            if ("GearJointRatio".Equals(property)) {
                return current_swtLocal4.getRatio();
            }
            if ("GearJointFirstJoint".Equals(property)) {
                return GDPhysicsJointSettings.id(joints, current_swtLocal4.getJoint1());
            }
            if ("GearJointSecondJoint".Equals(property)) {
                return GDPhysicsJointSettings.id(joints, current_swtLocal4.getJoint2());
            }
            return 0.0;
        }
        if (joint is MouseJoint) {
            MouseJoint current_swtLocal5 = ((MouseJoint) joint);
            if ("MouseJointTargetX".Equals(property)) {
                return current_swtLocal5.getTarget().x * scale;
            }
            if ("MouseJointTargetY".Equals(property)) {
                return current_swtLocal5.getTarget().y * scale;
            }
            if ("MouseJointMaxForce".Equals(property)) {
                return current_swtLocal5.getMaxForce();
            }
            if ("MouseJointFrequency".Equals(property)) {
                return current_swtLocal5.getFrequency();
            }
            if ("MouseJointDampingRatio".Equals(property)) {
                return current_swtLocal5.getDampingRatio();
            }
            return 0.0;
        }
        if (joint is WheelJoint) {
            WheelJoint current_swtLocal6 = ((WheelJoint) joint);
            if ("WheelJointAxisAngle".Equals(property)) {
                return GDPhysicsJointSettings.axisAngle(current_swtLocal6.getLocalAxisA());
            }
            if ("WheelJointTranslation".Equals(property)) {
                return current_swtLocal6.getJointTranslation() * scale;
            }
            if ("WheelJointSpeed".Equals(property)) {
                return ((current_swtLocal6.getJointSpeed()) * 57.29577951308232);
            }
            if ("WheelJointMaxMotorTorque".Equals(property)) {
                return current_swtLocal6.getMaxMotorTorque();
            }
            if ("WheelJointMotorTorque".Equals(property)) {
                return current_swtLocal6.getMotorTorque(inverseDt);
            }
            if ("WheelJointMotorSpeed".Equals(property)) {
                return ((current_swtLocal6.getMotorSpeed()) * 57.29577951308232);
            }
            if ("WheelJointFrequency".Equals(property)) {
                return current_swtLocal6.getSpringFrequencyHz();
            }
            if ("WheelJointDampingRatio".Equals(property)) {
                return current_swtLocal6.getSpringDampingRatio();
            }
            if ("WheelJointMotorEnabled".Equals(property)) {
                return ((double) ((current_swtLocal6.isMotorEnabled() ? 1 : 0)));
            }
            return 0.0;
        }
        if (joint is FrictionJoint) {
            FrictionJoint current_swtLocal7 = ((FrictionJoint) joint);
            if ("FrictionJointMaxForce".Equals(property)) {
                return current_swtLocal7.getMaxForce();
            }
            if ("FrictionJointMaxTorque".Equals(property)) {
                return current_swtLocal7.getMaxTorque();
            }
            return 0.0;
        }
        if (joint is RopeJoint) {
            RopeJoint current_swtLocal8 = ((RopeJoint) joint);
            if ("RopeJointMaxLength".Equals(property)) {
                return current_swtLocal8.getMaxLength() * scale;
            }
            return 0.0;
        }
        if (joint is WeldJoint) {
            WeldJoint current_swtLocal9 = ((WeldJoint) joint);
            if ("WeldJointReferenceAngle".Equals(property)) {
                return ((current_swtLocal9.getReferenceAngle()) * 57.29577951308232);
            }
            if ("WeldJointFrequency".Equals(property)) {
                return current_swtLocal9.getFrequency();
            }
            if ("WeldJointDampingRatio".Equals(property)) {
                return current_swtLocal9.getDampingRatio();
            }
            return 0.0;
        }
        return 0.0;
    }

    public static void update(Joint joint, string property, double value, float scale)
    {
        if (double.IsNaN(value) || double.IsInfinity(value)) {
            return;
        }
        float v = ((float) value);
        if (joint is DistanceJoint) {
            DistanceJoint target_swtLocal16 = ((DistanceJoint) joint);
            if (property.Equals("DistanceJointLength") && v > 0f) {
                target_swtLocal16.setLength(v / scale);
            } else if (property.Equals("DistanceJointFrequency") && v >= 0f) {
                target_swtLocal16.setFrequency(v);
            } else if (property.Equals("DistanceJointDampingRatio") && v >= 0f) {
                target_swtLocal16.setDampingRatio(v);
            }
        } else if (joint is RevoluteJoint) {
            RevoluteJoint target_swtLocal15 = ((RevoluteJoint) joint);
            if (property.Equals("RevoluteJointMaxMotorTorque") && v >= 0f) {
                target_swtLocal15.setMaxMotorTorque(v);
            } else if (property.Equals("RevoluteJointMotorSpeed")) {
                target_swtLocal15.setMotorSpeed(((float) ((value) * 0.017453292519943295)));
            }
        } else if (joint is PrismaticJoint) {
            PrismaticJoint target_swtLocal14 = ((PrismaticJoint) joint);
            if (property.Equals("PrismaticJointMaxMotorForce") && v >= 0f) {
                target_swtLocal14.setMaxMotorForce(v);
            } else if (property.Equals("PrismaticJointMotorSpeed")) {
                target_swtLocal14.setMotorSpeed(v / scale);
            }
        } else if (joint is MouseJoint) {
            MouseJoint target_swtLocal13 = ((MouseJoint) joint);
            if (property.Equals("MouseJointFrequency") && v >= 0f) {
                target_swtLocal13.setFrequency(v);
            } else if (property.Equals("MouseJointDampingRatio") && v >= 0f) {
                target_swtLocal13.setDampingRatio(v);
            } else if (property.Equals("MouseJointMaxForce") && v >= 0f) {
                target_swtLocal13.setMaxForce(v);
            }
        } else if (joint is WheelJoint) {
            WheelJoint target_swtLocal12 = ((WheelJoint) joint);
            if (property.Equals("WheelJointFrequency") && v >= 0f) {
                target_swtLocal12.setSpringFrequencyHz(v);
            } else if (property.Equals("WheelJointDampingRatio") && v >= 0f) {
                target_swtLocal12.setSpringDampingRatio(v);
            } else if (property.Equals("WheelJointMaxMotorTorque") && v >= 0f) {
                target_swtLocal12.setMaxMotorTorque(v);
            } else if (property.Equals("WheelJointMotorSpeed")) {
                target_swtLocal12.setMotorSpeed(((float) ((value) * 0.017453292519943295)));
            }
        } else if (joint is WeldJoint) {
            WeldJoint target_swtLocal11 = ((WeldJoint) joint);
            if (property.Equals("WeldJointFrequency") && v >= 0f) {
                target_swtLocal11.setFrequency(v);
            } else if (property.Equals("WeldJointDampingRatio") && v >= 0f) {
                target_swtLocal11.setDampingRatio(v);
            }
        } else if (joint is FrictionJoint) {
            FrictionJoint target_swtLocal10 = ((FrictionJoint) joint);
            if (property.Equals("FrictionJointMaxTorque") && v >= 0f) {
                target_swtLocal10.setMaxTorque(v);
            } else if (property.Equals("FrictionJointMaxForce") && v >= 0f) {
                target_swtLocal10.setMaxForce(v);
            }
        } else if (joint is GearJoint && property.Equals("GearJointRatio")) {
            (((GearJoint) joint)).setRatio(v);
        } else if (joint is RopeJoint && property.Equals("RopeJointMaxLength") && v > 0f) {
            (((RopeJoint) joint)).setMaxLength(v / scale);
        }
    }

}

