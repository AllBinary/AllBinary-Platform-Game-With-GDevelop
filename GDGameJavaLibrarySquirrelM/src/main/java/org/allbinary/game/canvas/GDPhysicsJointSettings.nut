// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
class GDPhysicsJointSettings extends ::JObject {
    static jclassname = "GDPhysicsJointSettings";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDPhysicsJointSettings() {
    }

    function jinit_GDPhysicsJointSettings_0() {
        base.jinit_JObject_0();
        this.initFields_GDPhysicsJointSettings();
        return this;
    }
    

    function axisAngle_1(axis) {
        return ::Math.toDegrees_1(::Math.atan2_2(axis.y, axis.x));
    }
    

    function id_2(joints, joint) {
        foreach (key in ::jforeach(joints.keySet_0())) {
            if ((joint == joints.get_1(key))) {
                return key;
            }
        }
        return 0;
    }
    

    function read_5(joints, joint, property, scale, inverseDt) {
        if (jinstanceof(joint, "DistanceJoint")) {
            local current = joint;
            if ("DistanceJointDampingRatio".equals_1(property)) {
                return current.getDampingRatio_0();
            }
            if ("DistanceJointFrequency".equals_1(property)) {
                return current.getFrequency_0();
            }
            if ("DistanceJointLength".equals_1(property)) {
                return jtofloat(current.getLength_0() * scale);
            }
            return 0.0;
        }
        if (jinstanceof(joint, "RevoluteJoint")) {
            local current = joint;
            if ("RevoluteJointReferenceAngle".equals_1(property)) {
                return ::Math.toDegrees_1(current.getReferenceAngle_0());
            }
            if ("RevoluteJointAngle".equals_1(property)) {
                return ::Math.toDegrees_1(current.getJointAngle_0());
            }
            if ("RevoluteJointSpeed".equals_1(property)) {
                return ::Math.toDegrees_1(current.getJointSpeed_0());
            }
            if ("RevoluteJointMinAngle".equals_1(property)) {
                return ::Math.toDegrees_1(current.getLowerLimit_0());
            }
            if ("RevoluteJointMaxAngle".equals_1(property)) {
                return ::Math.toDegrees_1(current.getUpperLimit_0());
            }
            if ("RevoluteJointMaxMotorTorque".equals_1(property)) {
                return current.getMaxMotorTorque_0();
            }
            if ("RevoluteJointMotorTorque".equals_1(property)) {
                return current.getMotorTorque_1(inverseDt);
            }
            if ("RevoluteJointMotorSpeed".equals_1(property)) {
                return ::Math.toDegrees_1(current.getMotorSpeed_0());
            }
            if ("RevoluteJointMotorEnabled".equals_1(property)) {
                return ((current.isMotorEnabled_0() ? 1 : 0)).tofloat();
            }
            if ("RevoluteJointLimitsEnabled".equals_1(property)) {
                return ((current.isLimitEnabled_0() ? 1 : 0)).tofloat();
            }
            return 0.0;
        }
        if (jinstanceof(joint, "PrismaticJoint")) {
            local current = joint;
            if ("PrismaticJointAxisAngle".equals_1(property)) {
                return ::GDPhysicsJointSettings.axisAngle_1(current.getLocalAxisA_0());
            }
            if ("PrismaticJointSpeed".equals_1(property)) {
                return jtofloat(current.getJointSpeed_0() * scale);
            }
            if ("PrismaticJointTranslation".equals_1(property)) {
                return jtofloat(current.getJointTranslation_0() * scale);
            }
            if ("PrismaticJointReferenceAngle".equals_1(property)) {
                return ::Math.toDegrees_1(current.getReferenceAngle_0());
            }
            if ("PrismaticJointMinTranslation".equals_1(property)) {
                return jtofloat(current.getLowerLimit_0() * scale);
            }
            if ("PrismaticJointMaxTranslation".equals_1(property)) {
                return jtofloat(current.getUpperLimit_0() * scale);
            }
            if ("PrismaticJointMotorForce".equals_1(property)) {
                return current.getMotorForce_1(inverseDt);
            }
            if ("PrismaticJointMotorSpeed".equals_1(property)) {
                return jtofloat(current.getMotorSpeed_0() * scale);
            }
            if ("PrismaticJointMaxMotorForce".equals_1(property)) {
                return current.getMaxMotorForce_0();
            }
            if ("PrismaticJointMotorEnabled".equals_1(property)) {
                return ((current.isMotorEnabled_0() ? 1 : 0)).tofloat();
            }
            if ("PrismaticJointLimitsEnabled".equals_1(property)) {
                return ((current.isLimitEnabled_0() ? 1 : 0)).tofloat();
            }
            return 0.0;
        }
        if (jinstanceof(joint, "PulleyJoint")) {
            local current = joint;
            if ("PulleyJointFirstLength".equals_1(property)) {
                return jtofloat(current.getLengthA_0() * scale);
            }
            if ("PulleyJointSecondLength".equals_1(property)) {
                return jtofloat(current.getLengthB_0() * scale);
            }
            if ("PulleyJointFirstGroundAnchorX".equals_1(property)) {
                return jtofloat(current.getGroundAnchorA_0().x * scale);
            }
            if ("PulleyJointFirstGroundAnchorY".equals_1(property)) {
                return jtofloat(current.getGroundAnchorA_0().y * scale);
            }
            if ("PulleyJointSecondGroundAnchorX".equals_1(property)) {
                return jtofloat(current.getGroundAnchorB_0().x * scale);
            }
            if ("PulleyJointSecondGroundAnchorY".equals_1(property)) {
                return jtofloat(current.getGroundAnchorB_0().y * scale);
            }
            if ("PulleyJointRatio".equals_1(property)) {
                return current.getRatio_0();
            }
            return 0.0;
        }
        if (jinstanceof(joint, "GearJoint")) {
            local current = joint;
            if ("GearJointRatio".equals_1(property)) {
                return current.getRatio_0();
            }
            if ("GearJointFirstJoint".equals_1(property)) {
                return ::GDPhysicsJointSettings.id_2(joints, current.getJoint1_0());
            }
            if ("GearJointSecondJoint".equals_1(property)) {
                return ::GDPhysicsJointSettings.id_2(joints, current.getJoint2_0());
            }
            return 0.0;
        }
        if (jinstanceof(joint, "MouseJoint")) {
            local current = joint;
            if ("MouseJointTargetX".equals_1(property)) {
                return jtofloat(current.getTarget_0().x * scale);
            }
            if ("MouseJointTargetY".equals_1(property)) {
                return jtofloat(current.getTarget_0().y * scale);
            }
            if ("MouseJointMaxForce".equals_1(property)) {
                return current.getMaxForce_0();
            }
            if ("MouseJointFrequency".equals_1(property)) {
                return current.getFrequency_0();
            }
            if ("MouseJointDampingRatio".equals_1(property)) {
                return current.getDampingRatio_0();
            }
            return 0.0;
        }
        if (jinstanceof(joint, "WheelJoint")) {
            local current = joint;
            if ("WheelJointAxisAngle".equals_1(property)) {
                return ::GDPhysicsJointSettings.axisAngle_1(current.getLocalAxisA_0());
            }
            if ("WheelJointTranslation".equals_1(property)) {
                return jtofloat(current.getJointTranslation_0() * scale);
            }
            if ("WheelJointSpeed".equals_1(property)) {
                return ::Math.toDegrees_1(current.getJointSpeed_0());
            }
            if ("WheelJointMaxMotorTorque".equals_1(property)) {
                return current.getMaxMotorTorque_0();
            }
            if ("WheelJointMotorTorque".equals_1(property)) {
                return current.getMotorTorque_1(inverseDt);
            }
            if ("WheelJointMotorSpeed".equals_1(property)) {
                return ::Math.toDegrees_1(current.getMotorSpeed_0());
            }
            if ("WheelJointFrequency".equals_1(property)) {
                return current.getSpringFrequencyHz_0();
            }
            if ("WheelJointDampingRatio".equals_1(property)) {
                return current.getSpringDampingRatio_0();
            }
            if ("WheelJointMotorEnabled".equals_1(property)) {
                return ((current.isMotorEnabled_0() ? 1 : 0)).tofloat();
            }
            return 0.0;
        }
        if (jinstanceof(joint, "FrictionJoint")) {
            local current = joint;
            if ("FrictionJointMaxForce".equals_1(property)) {
                return current.getMaxForce_0();
            }
            if ("FrictionJointMaxTorque".equals_1(property)) {
                return current.getMaxTorque_0();
            }
            return 0.0;
        }
        if (jinstanceof(joint, "RopeJoint")) {
            local current = joint;
            if ("RopeJointMaxLength".equals_1(property)) {
                return jtofloat(current.getMaxLength_0() * scale);
            }
            return 0.0;
        }
        if (jinstanceof(joint, "WeldJoint")) {
            local current = joint;
            if ("WeldJointReferenceAngle".equals_1(property)) {
                return ::Math.toDegrees_1(current.getReferenceAngle_0());
            }
            if ("WeldJointFrequency".equals_1(property)) {
                return current.getFrequency_0();
            }
            if ("WeldJointDampingRatio".equals_1(property)) {
                return current.getDampingRatio_0();
            }
            return 0.0;
        }
        return 0.0;
    }
    

    function update_4(joint, property, value, scale) {
        if ((::Double.isNaN_1(value) || ::Double.isInfinite_1(value))) {
            return;
        }
        local v = jtofloat(value);
        if (jinstanceof(joint, "DistanceJoint")) {
            local target = joint;
            if ((property.equals_1("DistanceJointLength") && (v > 0.0))) {
                target.setLength_1(jtofloat(v / scale));
            } else if ((property.equals_1("DistanceJointFrequency") && (v >= 0.0))) {
                target.setFrequency_1(v);
            } else if ((property.equals_1("DistanceJointDampingRatio") && (v >= 0.0))) {
                target.setDampingRatio_1(v);
            }
        } else if (jinstanceof(joint, "RevoluteJoint")) {
            local target = joint;
            if ((property.equals_1("RevoluteJointMaxMotorTorque") && (v >= 0.0))) {
                target.setMaxMotorTorque_1(v);
            } else if (property.equals_1("RevoluteJointMotorSpeed")) {
                target.setMotorSpeed_1(jtofloat(::Math.toRadians_1(value)));
            }
        } else if (jinstanceof(joint, "PrismaticJoint")) {
            local target = joint;
            if ((property.equals_1("PrismaticJointMaxMotorForce") && (v >= 0.0))) {
                target.setMaxMotorForce_1(v);
            } else if (property.equals_1("PrismaticJointMotorSpeed")) {
                target.setMotorSpeed_1(jtofloat(v / scale));
            }
        } else if (jinstanceof(joint, "MouseJoint")) {
            local target = joint;
            if ((property.equals_1("MouseJointFrequency") && (v >= 0.0))) {
                target.setFrequency_1(v);
            } else if ((property.equals_1("MouseJointDampingRatio") && (v >= 0.0))) {
                target.setDampingRatio_1(v);
            } else if ((property.equals_1("MouseJointMaxForce") && (v >= 0.0))) {
                target.setMaxForce_1(v);
            }
        } else if (jinstanceof(joint, "WheelJoint")) {
            local target = joint;
            if ((property.equals_1("WheelJointFrequency") && (v >= 0.0))) {
                target.setSpringFrequencyHz_1(v);
            } else if ((property.equals_1("WheelJointDampingRatio") && (v >= 0.0))) {
                target.setSpringDampingRatio_1(v);
            } else if ((property.equals_1("WheelJointMaxMotorTorque") && (v >= 0.0))) {
                target.setMaxMotorTorque_1(v);
            } else if (property.equals_1("WheelJointMotorSpeed")) {
                target.setMotorSpeed_1(jtofloat(::Math.toRadians_1(value)));
            }
        } else if (jinstanceof(joint, "WeldJoint")) {
            local target = joint;
            if ((property.equals_1("WeldJointFrequency") && (v >= 0.0))) {
                target.setFrequency_1(v);
            } else if ((property.equals_1("WeldJointDampingRatio") && (v >= 0.0))) {
                target.setDampingRatio_1(v);
            }
        } else if (jinstanceof(joint, "FrictionJoint")) {
            local target = joint;
            if ((property.equals_1("FrictionJointMaxTorque") && (v >= 0.0))) {
                target.setMaxTorque_1(v);
            } else if ((property.equals_1("FrictionJointMaxForce") && (v >= 0.0))) {
                target.setMaxForce_1(v);
            }
        } else if ((jinstanceof(joint, "GearJoint") && property.equals_1("GearJointRatio"))) {
            (joint).setRatio_1(v);
        } else if (((jinstanceof(joint, "RopeJoint") && property.equals_1("RopeJointMaxLength")) && (v > 0.0))) {
            (joint).setMaxLength_1(jtofloat(v / scale));
        }
    }
}


