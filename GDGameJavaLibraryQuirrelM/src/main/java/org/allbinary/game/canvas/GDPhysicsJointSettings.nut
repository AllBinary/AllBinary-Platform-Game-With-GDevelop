// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
::GDPhysicsJointSettings <- class(::JObject) {
    static jclassname = "GDPhysicsJointSettings";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDPhysicsJointSettings() {
    }

    function jinit_GDPhysicsJointSettings_0() {
        ::JObject.jinit_JObject_0.call(this);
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
        if (::jinstanceof(joint, "DistanceJoint")) {
            local current = joint;
            switch (property) {
            case "DistanceJointDampingRatio":
                    return current.getDampingRatio_0();
            case "DistanceJointFrequency":
                    return current.getFrequency_0();
            case "DistanceJointLength":
                    return (current.getLength_0() * scale);
            default:
                    return 0.0;
            }
        }
        if (::jinstanceof(joint, "RevoluteJoint")) {
            local current = joint;
            switch (property) {
            case "RevoluteJointReferenceAngle":
                    return ::Math.toDegrees_1(current.getReferenceAngle_0());
            case "RevoluteJointAngle":
                    return ::Math.toDegrees_1(current.getJointAngle_0());
            case "RevoluteJointSpeed":
                    return ::Math.toDegrees_1(current.getJointSpeed_0());
            case "RevoluteJointMinAngle":
                    return ::Math.toDegrees_1(current.getLowerLimit_0());
            case "RevoluteJointMaxAngle":
                    return ::Math.toDegrees_1(current.getUpperLimit_0());
            case "RevoluteJointMaxMotorTorque":
                    return current.getMaxMotorTorque_0();
            case "RevoluteJointMotorTorque":
                    return current.getMotorTorque_1(inverseDt);
            case "RevoluteJointMotorSpeed":
                    return ::Math.toDegrees_1(current.getMotorSpeed_0());
            case "RevoluteJointMotorEnabled":
                    return ((current.isMotorEnabled_0() ? 1 : 0)).tofloat();
            case "RevoluteJointLimitsEnabled":
                    return ((current.isLimitEnabled_0() ? 1 : 0)).tofloat();
            default:
                    return 0.0;
            }
        }
        if (::jinstanceof(joint, "PrismaticJoint")) {
            local current = joint;
            switch (property) {
            case "PrismaticJointAxisAngle":
                    return ::GDPhysicsJointSettings.axisAngle_1(current.getLocalAxisA_0());
            case "PrismaticJointSpeed":
                    return (current.getJointSpeed_0() * scale);
            case "PrismaticJointTranslation":
                    return (current.getJointTranslation_0() * scale);
            case "PrismaticJointReferenceAngle":
                    return ::Math.toDegrees_1(current.getReferenceAngle_0());
            case "PrismaticJointMinTranslation":
                    return (current.getLowerLimit_0() * scale);
            case "PrismaticJointMaxTranslation":
                    return (current.getUpperLimit_0() * scale);
            case "PrismaticJointMotorForce":
                    return current.getMotorForce_1(inverseDt);
            case "PrismaticJointMotorSpeed":
                    return (current.getMotorSpeed_0() * scale);
            case "PrismaticJointMaxMotorForce":
                    return current.getMaxMotorForce_0();
            case "PrismaticJointMotorEnabled":
                    return ((current.isMotorEnabled_0() ? 1 : 0)).tofloat();
            case "PrismaticJointLimitsEnabled":
                    return ((current.isLimitEnabled_0() ? 1 : 0)).tofloat();
            default:
                    return 0.0;
            }
        }
        if (::jinstanceof(joint, "PulleyJoint")) {
            local current = joint;
            switch (property) {
            case "PulleyJointFirstLength":
                    return (current.getLengthA_0() * scale);
            case "PulleyJointSecondLength":
                    return (current.getLengthB_0() * scale);
            case "PulleyJointFirstGroundAnchorX":
                    return (current.getGroundAnchorA_0().x * scale);
            case "PulleyJointFirstGroundAnchorY":
                    return (current.getGroundAnchorA_0().y * scale);
            case "PulleyJointSecondGroundAnchorX":
                    return (current.getGroundAnchorB_0().x * scale);
            case "PulleyJointSecondGroundAnchorY":
                    return (current.getGroundAnchorB_0().y * scale);
            case "PulleyJointRatio":
                    return current.getRatio_0();
            default:
                    return 0.0;
            }
        }
        if (::jinstanceof(joint, "GearJoint")) {
            local current = joint;
            switch (property) {
            case "GearJointRatio":
                    return current.getRatio_0();
            case "GearJointFirstJoint":
                    return ::GDPhysicsJointSettings.id_2(joints, current.getJoint1_0());
            case "GearJointSecondJoint":
                    return ::GDPhysicsJointSettings.id_2(joints, current.getJoint2_0());
            default:
                    return 0.0;
            }
        }
        if (::jinstanceof(joint, "MouseJoint")) {
            local current = joint;
            switch (property) {
            case "MouseJointTargetX":
                    return (current.getTarget_0().x * scale);
            case "MouseJointTargetY":
                    return (current.getTarget_0().y * scale);
            case "MouseJointMaxForce":
                    return current.getMaxForce_0();
            case "MouseJointFrequency":
                    return current.getFrequency_0();
            case "MouseJointDampingRatio":
                    return current.getDampingRatio_0();
            default:
                    return 0.0;
            }
        }
        if (::jinstanceof(joint, "WheelJoint")) {
            local current = joint;
            switch (property) {
            case "WheelJointAxisAngle":
                    return ::GDPhysicsJointSettings.axisAngle_1(current.getLocalAxisA_0());
            case "WheelJointTranslation":
                    return (current.getJointTranslation_0() * scale);
            case "WheelJointSpeed":
                    return ::Math.toDegrees_1(current.getJointSpeed_0());
            case "WheelJointMaxMotorTorque":
                    return current.getMaxMotorTorque_0();
            case "WheelJointMotorTorque":
                    return current.getMotorTorque_1(inverseDt);
            case "WheelJointMotorSpeed":
                    return ::Math.toDegrees_1(current.getMotorSpeed_0());
            case "WheelJointFrequency":
                    return current.getSpringFrequencyHz_0();
            case "WheelJointDampingRatio":
                    return current.getSpringDampingRatio_0();
            case "WheelJointMotorEnabled":
                    return ((current.isMotorEnabled_0() ? 1 : 0)).tofloat();
            default:
                    return 0.0;
            }
        }
        if (::jinstanceof(joint, "FrictionJoint")) {
            local current = joint;
            switch (property) {
            case "FrictionJointMaxForce":
                    return current.getMaxForce_0();
            case "FrictionJointMaxTorque":
                    return current.getMaxTorque_0();
            default:
                    return 0.0;
            }
        }
        if (::jinstanceof(joint, "RopeJoint")) {
            local current = joint;
            switch (property) {
            case "RopeJointMaxLength":
                    return (current.getMaxLength_0() * scale);
            default:
                    return 0.0;
            }
        }
        if (::jinstanceof(joint, "WeldJoint")) {
            local current = joint;
            switch (property) {
            case "WeldJointReferenceAngle":
                    return ::Math.toDegrees_1(current.getReferenceAngle_0());
            case "WeldJointFrequency":
                    return current.getFrequency_0();
            case "WeldJointDampingRatio":
                    return current.getDampingRatio_0();
            default:
                    return 0.0;
            }
        }
        return 0.0;
    }
    

    function update_4(joint, property, value, scale) {
        if (!::Double.isFinite_1(value)) {
            return;
        }
        local v = ::jtofloat(value);
        if (::jinstanceof(joint, "DistanceJoint")) {
            local target = joint;
            if ((::jcall(property, "equals_1", "DistanceJointLength") && (v > 0.0))) {
                target.setLength_1(::jtofloat((scale != 0 ? v / scale : ::jfdiv(v, scale))));
            } else if ((::jcall(property, "equals_1", "DistanceJointFrequency") && (v >= 0.0))) {
                target.setFrequency_1(v);
            } else if ((::jcall(property, "equals_1", "DistanceJointDampingRatio") && (v >= 0.0))) {
                target.setDampingRatio_1(v);
            }
        } else if (::jinstanceof(joint, "RevoluteJoint")) {
            local target = joint;
            if ((::jcall(property, "equals_1", "RevoluteJointMaxMotorTorque") && (v >= 0.0))) {
                target.setMaxMotorTorque_1(v);
            } else if (::jcall(property, "equals_1", "RevoluteJointMotorSpeed")) {
                target.setMotorSpeed_1(::jtofloat(::Math.toRadians_1(value)));
            }
        } else if (::jinstanceof(joint, "PrismaticJoint")) {
            local target = joint;
            if ((::jcall(property, "equals_1", "PrismaticJointMaxMotorForce") && (v >= 0.0))) {
                target.setMaxMotorForce_1(v);
            } else if (::jcall(property, "equals_1", "PrismaticJointMotorSpeed")) {
                target.setMotorSpeed_1(::jtofloat((scale != 0 ? v / scale : ::jfdiv(v, scale))));
            }
        } else if (::jinstanceof(joint, "MouseJoint")) {
            local target = joint;
            if ((::jcall(property, "equals_1", "MouseJointFrequency") && (v >= 0.0))) {
                target.setFrequency_1(v);
            } else if ((::jcall(property, "equals_1", "MouseJointDampingRatio") && (v >= 0.0))) {
                target.setDampingRatio_1(v);
            } else if ((::jcall(property, "equals_1", "MouseJointMaxForce") && (v >= 0.0))) {
                target.setMaxForce_1(v);
            }
        } else if (::jinstanceof(joint, "WheelJoint")) {
            local target = joint;
            if ((::jcall(property, "equals_1", "WheelJointFrequency") && (v >= 0.0))) {
                target.setSpringFrequencyHz_1(v);
            } else if ((::jcall(property, "equals_1", "WheelJointDampingRatio") && (v >= 0.0))) {
                target.setSpringDampingRatio_1(v);
            } else if ((::jcall(property, "equals_1", "WheelJointMaxMotorTorque") && (v >= 0.0))) {
                target.setMaxMotorTorque_1(v);
            } else if (::jcall(property, "equals_1", "WheelJointMotorSpeed")) {
                target.setMotorSpeed_1(::jtofloat(::Math.toRadians_1(value)));
            }
        } else if (::jinstanceof(joint, "WeldJoint")) {
            local target = joint;
            if ((::jcall(property, "equals_1", "WeldJointFrequency") && (v >= 0.0))) {
                target.setFrequency_1(v);
            } else if ((::jcall(property, "equals_1", "WeldJointDampingRatio") && (v >= 0.0))) {
                target.setDampingRatio_1(v);
            }
        } else if (::jinstanceof(joint, "FrictionJoint")) {
            local target = joint;
            if ((::jcall(property, "equals_1", "FrictionJointMaxTorque") && (v >= 0.0))) {
                target.setMaxTorque_1(v);
            } else if ((::jcall(property, "equals_1", "FrictionJointMaxForce") && (v >= 0.0))) {
                target.setMaxForce_1(v);
            }
        } else if ((::jinstanceof(joint, "GearJoint") && ::jcall(property, "equals_1", "GearJointRatio"))) {
            (joint).setRatio_1(v);
        } else if (((::jinstanceof(joint, "RopeJoint") && ::jcall(property, "equals_1", "RopeJointMaxLength")) && (v > 0.0))) {
            (joint).setMaxLength_1(::jtofloat((scale != 0 ? v / scale : ::jfdiv(v, scale))));
        }
    }
}


