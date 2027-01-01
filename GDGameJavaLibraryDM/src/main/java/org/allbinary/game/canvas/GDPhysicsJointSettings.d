// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPhysicsJointSettings;

import jall;
static import java_util_HashMap;
static import org_jbox2d_common_Vec2;
static import org_jbox2d_dynamics_joints_Joint;
static import org_jbox2d_dynamics_joints_DistanceJoint;
static import org_jbox2d_dynamics_joints_FrictionJoint;
static import org_jbox2d_dynamics_joints_GearJoint;
static import org_jbox2d_dynamics_joints_MouseJoint;
static import org_jbox2d_dynamics_joints_PrismaticJoint;
static import org_jbox2d_dynamics_joints_PulleyJoint;
static import org_jbox2d_dynamics_joints_RevoluteJoint;
static import org_jbox2d_dynamics_joints_RopeJoint;
static import org_jbox2d_dynamics_joints_WeldJoint;
static import org_jbox2d_dynamics_joints_WheelJoint;

//Property conversion between GDevelop pixels/degrees and JBox2D metres/radians.
final class GDPhysicsJointSettings : JObjectBase
{
    alias HashMap = java_util_HashMap.HashMap;
    alias Vec2 = org_jbox2d_common_Vec2.Vec2;
    alias Joint = org_jbox2d_dynamics_joints_Joint.Joint;
    alias DistanceJoint = org_jbox2d_dynamics_joints_DistanceJoint.DistanceJoint;
    alias FrictionJoint = org_jbox2d_dynamics_joints_FrictionJoint.FrictionJoint;
    alias GearJoint = org_jbox2d_dynamics_joints_GearJoint.GearJoint;
    alias MouseJoint = org_jbox2d_dynamics_joints_MouseJoint.MouseJoint;
    alias PrismaticJoint = org_jbox2d_dynamics_joints_PrismaticJoint.PrismaticJoint;
    alias PulleyJoint = org_jbox2d_dynamics_joints_PulleyJoint.PulleyJoint;
    alias RevoluteJoint = org_jbox2d_dynamics_joints_RevoluteJoint.RevoluteJoint;
    alias RopeJoint = org_jbox2d_dynamics_joints_RopeJoint.RopeJoint;
    alias WeldJoint = org_jbox2d_dynamics_joints_WeldJoint.WeldJoint;
    alias WheelJoint = org_jbox2d_dynamics_joints_WheelJoint.WheelJoint;
    

    static double axisAngle(Vec2 axis)
    {
        return Math.toDegrees(Math.atan2(axis.y, axis.x));
    }
    

    static int id(HashMap joints, Joint joint)
    {
        foreach (Integer key; jiterableOf!(Integer)(joints.keySet())) {
            if (joint is (jcast!(Joint)(joints.get(key)))) {
                return key.intValue();
            }
        }
        return 0;
    }
    

    static double read(HashMap joints, Joint joint, string property, float scale, float inverseDt)
    {
        if ((jcast!(DistanceJoint)(joint) !is null)) {
            DistanceJoint current = jcast!(DistanceJoint)(joint);
            if (jstring_equals("DistanceJointDampingRatio", property)) {
                return cast(double) (current.getDampingRatio());
            }
            if (jstring_equals("DistanceJointFrequency", property)) {
                return cast(double) (current.getFrequency());
            }
            if (jstring_equals("DistanceJointLength", property)) {
                return cast(double) (current.getLength() * scale);
            }
            return 0.0;
        }
        if ((jcast!(RevoluteJoint)(joint) !is null)) {
            RevoluteJoint current = jcast!(RevoluteJoint)(joint);
            if (jstring_equals("RevoluteJointReferenceAngle", property)) {
                return Math.toDegrees(current.getReferenceAngle());
            }
            if (jstring_equals("RevoluteJointAngle", property)) {
                return Math.toDegrees(current.getJointAngle());
            }
            if (jstring_equals("RevoluteJointSpeed", property)) {
                return Math.toDegrees(current.getJointSpeed());
            }
            if (jstring_equals("RevoluteJointMinAngle", property)) {
                return Math.toDegrees(current.getLowerLimit());
            }
            if (jstring_equals("RevoluteJointMaxAngle", property)) {
                return Math.toDegrees(current.getUpperLimit());
            }
            if (jstring_equals("RevoluteJointMaxMotorTorque", property)) {
                return cast(double) (current.getMaxMotorTorque());
            }
            if (jstring_equals("RevoluteJointMotorTorque", property)) {
                return cast(double) (current.getMotorTorque(inverseDt));
            }
            if (jstring_equals("RevoluteJointMotorSpeed", property)) {
                return Math.toDegrees(current.getMotorSpeed());
            }
            if (jstring_equals("RevoluteJointMotorEnabled", property)) {
                return cast(double) ((current.isMotorEnabled() ? 1 : 0));
            }
            if (jstring_equals("RevoluteJointLimitsEnabled", property)) {
                return cast(double) ((current.isLimitEnabled() ? 1 : 0));
            }
            return 0.0;
        }
        if ((jcast!(PrismaticJoint)(joint) !is null)) {
            PrismaticJoint current = jcast!(PrismaticJoint)(joint);
            if (jstring_equals("PrismaticJointAxisAngle", property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());
            }
            if (jstring_equals("PrismaticJointSpeed", property)) {
                return cast(double) (current.getJointSpeed() * scale);
            }
            if (jstring_equals("PrismaticJointTranslation", property)) {
                return cast(double) (current.getJointTranslation() * scale);
            }
            if (jstring_equals("PrismaticJointReferenceAngle", property)) {
                return Math.toDegrees(current.getReferenceAngle());
            }
            if (jstring_equals("PrismaticJointMinTranslation", property)) {
                return cast(double) (current.getLowerLimit() * scale);
            }
            if (jstring_equals("PrismaticJointMaxTranslation", property)) {
                return cast(double) (current.getUpperLimit() * scale);
            }
            if (jstring_equals("PrismaticJointMotorForce", property)) {
                return cast(double) (current.getMotorForce(inverseDt));
            }
            if (jstring_equals("PrismaticJointMotorSpeed", property)) {
                return cast(double) (current.getMotorSpeed() * scale);
            }
            if (jstring_equals("PrismaticJointMaxMotorForce", property)) {
                return cast(double) (current.getMaxMotorForce());
            }
            if (jstring_equals("PrismaticJointMotorEnabled", property)) {
                return cast(double) ((current.isMotorEnabled() ? 1 : 0));
            }
            if (jstring_equals("PrismaticJointLimitsEnabled", property)) {
                return cast(double) ((current.isLimitEnabled() ? 1 : 0));
            }
            return 0.0;
        }
        if ((jcast!(PulleyJoint)(joint) !is null)) {
            PulleyJoint current = jcast!(PulleyJoint)(joint);
            if (jstring_equals("PulleyJointFirstLength", property)) {
                return cast(double) (current.getLengthA() * scale);
            }
            if (jstring_equals("PulleyJointSecondLength", property)) {
                return cast(double) (current.getLengthB() * scale);
            }
            if (jstring_equals("PulleyJointFirstGroundAnchorX", property)) {
                return current.getGroundAnchorA().x * scale;
            }
            if (jstring_equals("PulleyJointFirstGroundAnchorY", property)) {
                return current.getGroundAnchorA().y * scale;
            }
            if (jstring_equals("PulleyJointSecondGroundAnchorX", property)) {
                return current.getGroundAnchorB().x * scale;
            }
            if (jstring_equals("PulleyJointSecondGroundAnchorY", property)) {
                return current.getGroundAnchorB().y * scale;
            }
            if (jstring_equals("PulleyJointRatio", property)) {
                return cast(double) (current.getRatio());
            }
            return 0.0;
        }
        if ((jcast!(GearJoint)(joint) !is null)) {
            GearJoint current = jcast!(GearJoint)(joint);
            if (jstring_equals("GearJointRatio", property)) {
                return cast(double) (current.getRatio());
            }
            if (jstring_equals("GearJointFirstJoint", property)) {
                return GDPhysicsJointSettings.id(joints, current.getJoint1());
            }
            if (jstring_equals("GearJointSecondJoint", property)) {
                return GDPhysicsJointSettings.id(joints, current.getJoint2());
            }
            return 0.0;
        }
        if ((jcast!(MouseJoint)(joint) !is null)) {
            MouseJoint current = jcast!(MouseJoint)(joint);
            if (jstring_equals("MouseJointTargetX", property)) {
                return current.getTarget().x * scale;
            }
            if (jstring_equals("MouseJointTargetY", property)) {
                return current.getTarget().y * scale;
            }
            if (jstring_equals("MouseJointMaxForce", property)) {
                return cast(double) (current.getMaxForce());
            }
            if (jstring_equals("MouseJointFrequency", property)) {
                return cast(double) (current.getFrequency());
            }
            if (jstring_equals("MouseJointDampingRatio", property)) {
                return cast(double) (current.getDampingRatio());
            }
            return 0.0;
        }
        if ((jcast!(WheelJoint)(joint) !is null)) {
            WheelJoint current = jcast!(WheelJoint)(joint);
            if (jstring_equals("WheelJointAxisAngle", property)) {
                return GDPhysicsJointSettings.axisAngle(current.getLocalAxisA());
            }
            if (jstring_equals("WheelJointTranslation", property)) {
                return cast(double) (current.getJointTranslation() * scale);
            }
            if (jstring_equals("WheelJointSpeed", property)) {
                return Math.toDegrees(current.getJointSpeed());
            }
            if (jstring_equals("WheelJointMaxMotorTorque", property)) {
                return cast(double) (current.getMaxMotorTorque());
            }
            if (jstring_equals("WheelJointMotorTorque", property)) {
                return cast(double) (current.getMotorTorque(inverseDt));
            }
            if (jstring_equals("WheelJointMotorSpeed", property)) {
                return Math.toDegrees(current.getMotorSpeed());
            }
            if (jstring_equals("WheelJointFrequency", property)) {
                return cast(double) (current.getSpringFrequencyHz());
            }
            if (jstring_equals("WheelJointDampingRatio", property)) {
                return cast(double) (current.getSpringDampingRatio());
            }
            if (jstring_equals("WheelJointMotorEnabled", property)) {
                return cast(double) ((current.isMotorEnabled() ? 1 : 0));
            }
            return 0.0;
        }
        if ((jcast!(FrictionJoint)(joint) !is null)) {
            FrictionJoint current = jcast!(FrictionJoint)(joint);
            if (jstring_equals("FrictionJointMaxForce", property)) {
                return cast(double) (current.getMaxForce());
            }
            if (jstring_equals("FrictionJointMaxTorque", property)) {
                return cast(double) (current.getMaxTorque());
            }
            return 0.0;
        }
        if ((jcast!(RopeJoint)(joint) !is null)) {
            RopeJoint current = jcast!(RopeJoint)(joint);
            if (jstring_equals("RopeJointMaxLength", property)) {
                return cast(double) (current.getMaxLength() * scale);
            }
            return 0.0;
        }
        if ((jcast!(WeldJoint)(joint) !is null)) {
            WeldJoint current = jcast!(WeldJoint)(joint);
            if (jstring_equals("WeldJointReferenceAngle", property)) {
                return Math.toDegrees(current.getReferenceAngle());
            }
            if (jstring_equals("WeldJointFrequency", property)) {
                return cast(double) (current.getFrequency());
            }
            if (jstring_equals("WeldJointDampingRatio", property)) {
                return cast(double) (current.getDampingRatio());
            }
            return 0.0;
        }
        return 0.0;
    }
    

    static void update(Joint joint, string property, double value, float scale)
    {
        if (Double.isNaN(value) || Double.isInfinite(value)) {
            return;
        }
        float v = cast(float) (value);
        if ((jcast!(DistanceJoint)(joint) !is null)) {
            DistanceJoint target = jcast!(DistanceJoint)(joint);
            if (jstring_equals(property, "DistanceJointLength") && v > 0.0f) {
                target.setLength(v / scale);
            } else if (jstring_equals(property, "DistanceJointFrequency") && v >= 0.0f) {
                target.setFrequency(v);
            } else if (jstring_equals(property, "DistanceJointDampingRatio") && v >= 0.0f) {
                target.setDampingRatio(v);
            }
        } else if ((jcast!(RevoluteJoint)(joint) !is null)) {
            RevoluteJoint target = jcast!(RevoluteJoint)(joint);
            if (jstring_equals(property, "RevoluteJointMaxMotorTorque") && v >= 0.0f) {
                target.setMaxMotorTorque(v);
            } else if (jstring_equals(property, "RevoluteJointMotorSpeed")) {
                target.setMotorSpeed(cast(float) (Math.toRadians(value)));
            }
        } else if ((jcast!(PrismaticJoint)(joint) !is null)) {
            PrismaticJoint target = jcast!(PrismaticJoint)(joint);
            if (jstring_equals(property, "PrismaticJointMaxMotorForce") && v >= 0.0f) {
                target.setMaxMotorForce(v);
            } else if (jstring_equals(property, "PrismaticJointMotorSpeed")) {
                target.setMotorSpeed(v / scale);
            }
        } else if ((jcast!(MouseJoint)(joint) !is null)) {
            MouseJoint target = jcast!(MouseJoint)(joint);
            if (jstring_equals(property, "MouseJointFrequency") && v >= 0.0f) {
                target.setFrequency(v);
            } else if (jstring_equals(property, "MouseJointDampingRatio") && v >= 0.0f) {
                target.setDampingRatio(v);
            } else if (jstring_equals(property, "MouseJointMaxForce") && v >= 0.0f) {
                target.setMaxForce(v);
            }
        } else if ((jcast!(WheelJoint)(joint) !is null)) {
            WheelJoint target = jcast!(WheelJoint)(joint);
            if (jstring_equals(property, "WheelJointFrequency") && v >= 0.0f) {
                target.setSpringFrequencyHz(v);
            } else if (jstring_equals(property, "WheelJointDampingRatio") && v >= 0.0f) {
                target.setSpringDampingRatio(v);
            } else if (jstring_equals(property, "WheelJointMaxMotorTorque") && v >= 0.0f) {
                target.setMaxMotorTorque(v);
            } else if (jstring_equals(property, "WheelJointMotorSpeed")) {
                target.setMotorSpeed(cast(float) (Math.toRadians(value)));
            }
        } else if ((jcast!(WeldJoint)(joint) !is null)) {
            WeldJoint target = jcast!(WeldJoint)(joint);
            if (jstring_equals(property, "WeldJointFrequency") && v >= 0.0f) {
                target.setFrequency(v);
            } else if (jstring_equals(property, "WeldJointDampingRatio") && v >= 0.0f) {
                target.setDampingRatio(v);
            }
        } else if ((jcast!(FrictionJoint)(joint) !is null)) {
            FrictionJoint target = jcast!(FrictionJoint)(joint);
            if (jstring_equals(property, "FrictionJointMaxTorque") && v >= 0.0f) {
                target.setMaxTorque(v);
            } else if (jstring_equals(property, "FrictionJointMaxForce") && v >= 0.0f) {
                target.setMaxForce(v);
            }
        } else if ((jcast!(GearJoint)(joint) !is null) && jstring_equals(property, "GearJointRatio")) {
            (jcast!(GearJoint)(joint)).setRatio(v);
        } else if ((jcast!(RopeJoint)(joint) !is null) && jstring_equals(property, "RopeJointMaxLength") && v > 0.0f) {
            (jcast!(RopeJoint)(joint)).setMaxLength(v / scale);
        }
    }
}

