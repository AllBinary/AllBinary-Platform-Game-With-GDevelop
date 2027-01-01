// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
class GDPhysicsJointSettings : JObjectBase
{

    GDPhysicsJointSettings@ jinit_GDPhysicsJointSettings()
    {
        return this;
    }
}

namespace GDPhysicsJointSettings
{
    

    double axisAngle(Vec2@ axis)
    {
        return Math::toDegrees(Math::atan2(axis.y, axis.x));
    }
    

    int id(HashMap@ joints, Joint@ joint)
    {
        { Iterator@ jeach0 = joints.keySet().iterator(); while (jeach0.hasNext()) {
            JInteger@ key = cast<JInteger>(jeach0.next());
            if (joint is (cast<Joint>(joints.get(key)))) {
                return key.intValue();
            }
        } }
        return 0;
    }
    

    double read(HashMap@ joints, Joint@ joint, string property, float scale, float inverseDt)
    {
        if ((cast<DistanceJoint>(joint) !is null)) {
            DistanceJoint@ current = cast<DistanceJoint>(joint);
            if (("DistanceJointDampingRatio" == property)) {
                return double(current.getDampingRatio());
            }
            if (("DistanceJointFrequency" == property)) {
                return double(current.getFrequency());
            }
            if (("DistanceJointLength" == property)) {
                return double(current.getLength() * scale);
            }
            return 0.0;
        }
        if ((cast<RevoluteJoint>(joint) !is null)) {
            RevoluteJoint@ current = cast<RevoluteJoint>(joint);
            if (("RevoluteJointReferenceAngle" == property)) {
                return Math::toDegrees(current.getReferenceAngle());
            }
            if (("RevoluteJointAngle" == property)) {
                return Math::toDegrees(current.getJointAngle());
            }
            if (("RevoluteJointSpeed" == property)) {
                return Math::toDegrees(current.getJointSpeed());
            }
            if (("RevoluteJointMinAngle" == property)) {
                return Math::toDegrees(current.getLowerLimit());
            }
            if (("RevoluteJointMaxAngle" == property)) {
                return Math::toDegrees(current.getUpperLimit());
            }
            if (("RevoluteJointMaxMotorTorque" == property)) {
                return double(current.getMaxMotorTorque());
            }
            if (("RevoluteJointMotorTorque" == property)) {
                return double(current.getMotorTorque(inverseDt));
            }
            if (("RevoluteJointMotorSpeed" == property)) {
                return Math::toDegrees(current.getMotorSpeed());
            }
            if (("RevoluteJointMotorEnabled" == property)) {
                return double((current.isMotorEnabled() ? 1 : 0));
            }
            if (("RevoluteJointLimitsEnabled" == property)) {
                return double((current.isLimitEnabled() ? 1 : 0));
            }
            return 0.0;
        }
        if ((cast<PrismaticJoint>(joint) !is null)) {
            PrismaticJoint@ current = cast<PrismaticJoint>(joint);
            if (("PrismaticJointAxisAngle" == property)) {
                return GDPhysicsJointSettings::axisAngle(current.getLocalAxisA());
            }
            if (("PrismaticJointSpeed" == property)) {
                return double(current.getJointSpeed() * scale);
            }
            if (("PrismaticJointTranslation" == property)) {
                return double(current.getJointTranslation() * scale);
            }
            if (("PrismaticJointReferenceAngle" == property)) {
                return Math::toDegrees(current.getReferenceAngle());
            }
            if (("PrismaticJointMinTranslation" == property)) {
                return double(current.getLowerLimit() * scale);
            }
            if (("PrismaticJointMaxTranslation" == property)) {
                return double(current.getUpperLimit() * scale);
            }
            if (("PrismaticJointMotorForce" == property)) {
                return double(current.getMotorForce(inverseDt));
            }
            if (("PrismaticJointMotorSpeed" == property)) {
                return double(current.getMotorSpeed() * scale);
            }
            if (("PrismaticJointMaxMotorForce" == property)) {
                return double(current.getMaxMotorForce());
            }
            if (("PrismaticJointMotorEnabled" == property)) {
                return double((current.isMotorEnabled() ? 1 : 0));
            }
            if (("PrismaticJointLimitsEnabled" == property)) {
                return double((current.isLimitEnabled() ? 1 : 0));
            }
            return 0.0;
        }
        if ((cast<PulleyJoint>(joint) !is null)) {
            PulleyJoint@ current = cast<PulleyJoint>(joint);
            if (("PulleyJointFirstLength" == property)) {
                return double(current.getLengthA() * scale);
            }
            if (("PulleyJointSecondLength" == property)) {
                return double(current.getLengthB() * scale);
            }
            if (("PulleyJointFirstGroundAnchorX" == property)) {
                return current.getGroundAnchorA().x * scale;
            }
            if (("PulleyJointFirstGroundAnchorY" == property)) {
                return current.getGroundAnchorA().y * scale;
            }
            if (("PulleyJointSecondGroundAnchorX" == property)) {
                return current.getGroundAnchorB().x * scale;
            }
            if (("PulleyJointSecondGroundAnchorY" == property)) {
                return current.getGroundAnchorB().y * scale;
            }
            if (("PulleyJointRatio" == property)) {
                return double(current.getRatio());
            }
            return 0.0;
        }
        if ((cast<GearJoint>(joint) !is null)) {
            GearJoint@ current = cast<GearJoint>(joint);
            if (("GearJointRatio" == property)) {
                return double(current.getRatio());
            }
            if (("GearJointFirstJoint" == property)) {
                return GDPhysicsJointSettings::id(joints, current.getJoint1());
            }
            if (("GearJointSecondJoint" == property)) {
                return GDPhysicsJointSettings::id(joints, current.getJoint2());
            }
            return 0.0;
        }
        if ((cast<MouseJoint>(joint) !is null)) {
            MouseJoint@ current = cast<MouseJoint>(joint);
            if (("MouseJointTargetX" == property)) {
                return current.getTarget().x * scale;
            }
            if (("MouseJointTargetY" == property)) {
                return current.getTarget().y * scale;
            }
            if (("MouseJointMaxForce" == property)) {
                return double(current.getMaxForce());
            }
            if (("MouseJointFrequency" == property)) {
                return double(current.getFrequency());
            }
            if (("MouseJointDampingRatio" == property)) {
                return double(current.getDampingRatio());
            }
            return 0.0;
        }
        if ((cast<WheelJoint>(joint) !is null)) {
            WheelJoint@ current = cast<WheelJoint>(joint);
            if (("WheelJointAxisAngle" == property)) {
                return GDPhysicsJointSettings::axisAngle(current.getLocalAxisA());
            }
            if (("WheelJointTranslation" == property)) {
                return double(current.getJointTranslation() * scale);
            }
            if (("WheelJointSpeed" == property)) {
                return Math::toDegrees(current.getJointSpeed());
            }
            if (("WheelJointMaxMotorTorque" == property)) {
                return double(current.getMaxMotorTorque());
            }
            if (("WheelJointMotorTorque" == property)) {
                return double(current.getMotorTorque(inverseDt));
            }
            if (("WheelJointMotorSpeed" == property)) {
                return Math::toDegrees(current.getMotorSpeed());
            }
            if (("WheelJointFrequency" == property)) {
                return double(current.getSpringFrequencyHz());
            }
            if (("WheelJointDampingRatio" == property)) {
                return double(current.getSpringDampingRatio());
            }
            if (("WheelJointMotorEnabled" == property)) {
                return double((current.isMotorEnabled() ? 1 : 0));
            }
            return 0.0;
        }
        if ((cast<FrictionJoint>(joint) !is null)) {
            FrictionJoint@ current = cast<FrictionJoint>(joint);
            if (("FrictionJointMaxForce" == property)) {
                return double(current.getMaxForce());
            }
            if (("FrictionJointMaxTorque" == property)) {
                return double(current.getMaxTorque());
            }
            return 0.0;
        }
        if ((cast<RopeJoint>(joint) !is null)) {
            RopeJoint@ current = cast<RopeJoint>(joint);
            if (("RopeJointMaxLength" == property)) {
                return double(current.getMaxLength() * scale);
            }
            return 0.0;
        }
        if ((cast<WeldJoint>(joint) !is null)) {
            WeldJoint@ current = cast<WeldJoint>(joint);
            if (("WeldJointReferenceAngle" == property)) {
                return Math::toDegrees(current.getReferenceAngle());
            }
            if (("WeldJointFrequency" == property)) {
                return double(current.getFrequency());
            }
            if (("WeldJointDampingRatio" == property)) {
                return double(current.getDampingRatio());
            }
            return 0.0;
        }
        return 0.0;
    }
    

    void update(Joint@ joint, string property, double value, float scale)
    {
        if (Double::isNaN(value) || Double::isInfinite(value)) {
            return;
        }
        float v = float(value);
        if ((cast<DistanceJoint>(joint) !is null)) {
            DistanceJoint@ target = cast<DistanceJoint>(joint);
            if ((property == "DistanceJointLength") && 0.0f < v) {
                target.setLength((scale == 0 ? jdiv(scale, v) : v / scale));
            } else if ((property == "DistanceJointFrequency") && 0.0f <= v) {
                target.setFrequency(v);
            } else if ((property == "DistanceJointDampingRatio") && 0.0f <= v) {
                target.setDampingRatio(v);
            }
        } else if ((cast<RevoluteJoint>(joint) !is null)) {
            RevoluteJoint@ target = cast<RevoluteJoint>(joint);
            if ((property == "RevoluteJointMaxMotorTorque") && 0.0f <= v) {
                target.setMaxMotorTorque(v);
            } else if ((property == "RevoluteJointMotorSpeed")) {
                target.setMotorSpeed(float(Math::toRadians(value)));
            }
        } else if ((cast<PrismaticJoint>(joint) !is null)) {
            PrismaticJoint@ target = cast<PrismaticJoint>(joint);
            if ((property == "PrismaticJointMaxMotorForce") && 0.0f <= v) {
                target.setMaxMotorForce(v);
            } else if ((property == "PrismaticJointMotorSpeed")) {
                target.setMotorSpeed((scale == 0 ? jdiv(scale, v) : v / scale));
            }
        } else if ((cast<MouseJoint>(joint) !is null)) {
            MouseJoint@ target = cast<MouseJoint>(joint);
            if ((property == "MouseJointFrequency") && 0.0f <= v) {
                target.setFrequency(v);
            } else if ((property == "MouseJointDampingRatio") && 0.0f <= v) {
                target.setDampingRatio(v);
            } else if ((property == "MouseJointMaxForce") && 0.0f <= v) {
                target.setMaxForce(v);
            }
        } else if ((cast<WheelJoint>(joint) !is null)) {
            WheelJoint@ target = cast<WheelJoint>(joint);
            if ((property == "WheelJointFrequency") && 0.0f <= v) {
                target.setSpringFrequencyHz(v);
            } else if ((property == "WheelJointDampingRatio") && 0.0f <= v) {
                target.setSpringDampingRatio(v);
            } else if ((property == "WheelJointMaxMotorTorque") && 0.0f <= v) {
                target.setMaxMotorTorque(v);
            } else if ((property == "WheelJointMotorSpeed")) {
                target.setMotorSpeed(float(Math::toRadians(value)));
            }
        } else if ((cast<WeldJoint>(joint) !is null)) {
            WeldJoint@ target = cast<WeldJoint>(joint);
            if ((property == "WeldJointFrequency") && 0.0f <= v) {
                target.setFrequency(v);
            } else if ((property == "WeldJointDampingRatio") && 0.0f <= v) {
                target.setDampingRatio(v);
            }
        } else if ((cast<FrictionJoint>(joint) !is null)) {
            FrictionJoint@ target = cast<FrictionJoint>(joint);
            if ((property == "FrictionJointMaxTorque") && 0.0f <= v) {
                target.setMaxTorque(v);
            } else if ((property == "FrictionJointMaxForce") && 0.0f <= v) {
                target.setMaxForce(v);
            }
        } else if ((cast<GearJoint>(joint) !is null) && (property == "GearJointRatio")) {
            (cast<GearJoint>(joint)).setRatio(v);
        } else if ((cast<RopeJoint>(joint) !is null) && (property == "RopeJointMaxLength") && 0.0f < v) {
            (cast<RopeJoint>(joint)).setMaxLength((scale == 0 ? jdiv(scale, v) : v / scale));
        }
    }
}

