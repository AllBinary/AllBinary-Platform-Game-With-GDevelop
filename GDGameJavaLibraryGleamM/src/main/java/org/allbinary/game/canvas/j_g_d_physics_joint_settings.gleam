// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPhysicsJointSettings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__axisangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_axis] = jargs
    jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get_field(l_axis, "y"), jr.get_field(l_axis, "x")])]))
}

fn c1_m2__id(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_joints, l_joint] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.call(l_joints, "keySet_0", []), fn(l_key) { {
            case jr.truth(jr.eq(l_joint, jr.call(l_joints, "get_1", [l_key]))) {
                True -> {
                jr.ret(jr.as_i(l_key))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.as_i(jr.JInt(0)))
        jr.JNull
    })
}

fn c1_m3__read(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_joints, l_joint, l_property, l_scale, l_inverse_dt] = jargs
    let l_scale = jr.as_f(l_scale)
    let l_inverse_dt = jr.as_f(l_inverse_dt)
    jr.method(fn() {
            case jr.truth(jr.instance_of(l_joint, "DistanceJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("DistanceJointDampingRatio")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getDampingRatio_0", [])))
                Nil
            }),
            #(False, [jr.JStr("DistanceJointFrequency")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getFrequency_0", [])))
                Nil
            }),
            #(False, [jr.JStr("DistanceJointLength")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getLength_0", []), l_scale)))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_joint, "RevoluteJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("RevoluteJointReferenceAngle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getReferenceAngle_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("RevoluteJointAngle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getJointAngle_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("RevoluteJointSpeed")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getJointSpeed_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("RevoluteJointMinAngle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getLowerLimit_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("RevoluteJointMaxAngle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getUpperLimit_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("RevoluteJointMaxMotorTorque")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getMaxMotorTorque_0", [])))
                Nil
            }),
            #(False, [jr.JStr("RevoluteJointMotorTorque")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getMotorTorque_1", [l_inverse_dt])))
                Nil
            }),
            #(False, [jr.JStr("RevoluteJointMotorSpeed")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getMotorSpeed_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("RevoluteJointMotorEnabled")], fn() {
                    jr.ret(jr.as_d(jr.to_d(case jr.truth(jr.call(l_current, "isMotorEnabled_0", [])) { True -> jr.JInt(1) False -> jr.JInt(0) })))
                Nil
            }),
            #(False, [jr.JStr("RevoluteJointLimitsEnabled")], fn() {
                    jr.ret(jr.as_d(jr.to_d(case jr.truth(jr.call(l_current, "isLimitEnabled_0", [])) { True -> jr.JInt(1) False -> jr.JInt(0) })))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_joint, "PrismaticJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("PrismaticJointAxisAngle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("GDPhysicsJointSettings", "axisAngle_1", [jr.call(l_current, "getLocalAxisA_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointSpeed")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getJointSpeed_0", []), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointTranslation")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getJointTranslation_0", []), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointReferenceAngle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getReferenceAngle_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointMinTranslation")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getLowerLimit_0", []), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointMaxTranslation")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getUpperLimit_0", []), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointMotorForce")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getMotorForce_1", [l_inverse_dt])))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointMotorSpeed")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getMotorSpeed_0", []), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointMaxMotorForce")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getMaxMotorForce_0", [])))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointMotorEnabled")], fn() {
                    jr.ret(jr.as_d(jr.to_d(case jr.truth(jr.call(l_current, "isMotorEnabled_0", [])) { True -> jr.JInt(1) False -> jr.JInt(0) })))
                Nil
            }),
            #(False, [jr.JStr("PrismaticJointLimitsEnabled")], fn() {
                    jr.ret(jr.as_d(jr.to_d(case jr.truth(jr.call(l_current, "isLimitEnabled_0", [])) { True -> jr.JInt(1) False -> jr.JInt(0) })))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_joint, "PulleyJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("PulleyJointFirstLength")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getLengthA_0", []), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PulleyJointSecondLength")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getLengthB_0", []), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PulleyJointFirstGroundAnchorX")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.call(l_current, "getGroundAnchorA_0", []), "x"), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PulleyJointFirstGroundAnchorY")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.call(l_current, "getGroundAnchorA_0", []), "y"), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PulleyJointSecondGroundAnchorX")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.call(l_current, "getGroundAnchorB_0", []), "x"), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PulleyJointSecondGroundAnchorY")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.call(l_current, "getGroundAnchorB_0", []), "y"), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("PulleyJointRatio")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getRatio_0", [])))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_joint, "GearJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("GearJointRatio")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getRatio_0", [])))
                Nil
            }),
            #(False, [jr.JStr("GearJointFirstJoint")], fn() {
                    jr.ret(jr.as_d(jr.call_static("GDPhysicsJointSettings", "id_2", [l_joints, jr.call(l_current, "getJoint1_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("GearJointSecondJoint")], fn() {
                    jr.ret(jr.as_d(jr.call_static("GDPhysicsJointSettings", "id_2", [l_joints, jr.call(l_current, "getJoint2_0", [])])))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_joint, "MouseJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("MouseJointTargetX")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.call(l_current, "getTarget_0", []), "x"), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("MouseJointTargetY")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.call(l_current, "getTarget_0", []), "y"), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("MouseJointMaxForce")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getMaxForce_0", [])))
                Nil
            }),
            #(False, [jr.JStr("MouseJointFrequency")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getFrequency_0", [])))
                Nil
            }),
            #(False, [jr.JStr("MouseJointDampingRatio")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getDampingRatio_0", [])))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_joint, "WheelJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("WheelJointAxisAngle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("GDPhysicsJointSettings", "axisAngle_1", [jr.call(l_current, "getLocalAxisA_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("WheelJointTranslation")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getJointTranslation_0", []), l_scale)))
                Nil
            }),
            #(False, [jr.JStr("WheelJointSpeed")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getJointSpeed_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("WheelJointMaxMotorTorque")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getMaxMotorTorque_0", [])))
                Nil
            }),
            #(False, [jr.JStr("WheelJointMotorTorque")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getMotorTorque_1", [l_inverse_dt])))
                Nil
            }),
            #(False, [jr.JStr("WheelJointMotorSpeed")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getMotorSpeed_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("WheelJointFrequency")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getSpringFrequencyHz_0", [])))
                Nil
            }),
            #(False, [jr.JStr("WheelJointDampingRatio")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getSpringDampingRatio_0", [])))
                Nil
            }),
            #(False, [jr.JStr("WheelJointMotorEnabled")], fn() {
                    jr.ret(jr.as_d(jr.to_d(case jr.truth(jr.call(l_current, "isMotorEnabled_0", [])) { True -> jr.JInt(1) False -> jr.JInt(0) })))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_joint, "FrictionJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("FrictionJointMaxForce")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getMaxForce_0", [])))
                Nil
            }),
            #(False, [jr.JStr("FrictionJointMaxTorque")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getMaxTorque_0", [])))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_joint, "RopeJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("RopeJointMaxLength")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.call(l_current, "getMaxLength_0", []), l_scale)))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_joint, "WeldJoint")) {
            True -> {
            let l_current = l_joint
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("WeldJointReferenceAngle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call(l_current, "getReferenceAngle_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("WeldJointFrequency")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getFrequency_0", [])))
                Nil
            }),
            #(False, [jr.JStr("WeldJointDampingRatio")], fn() {
                    jr.ret(jr.as_d(jr.call(l_current, "getDampingRatio_0", [])))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.JDouble(0.0)))
        jr.JNull
    })
}

fn c1_m4__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_joint, l_property, l_value, l_scale] = jargs
    let l_value = jr.as_d(l_value)
    let l_scale = jr.as_f(l_scale)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call_static("Double", "isFinite_1", [l_value]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_v = jr.as_f(jr.to_f(l_value))
            case jr.truth(jr.instance_of(l_joint, "DistanceJoint")) {
            True -> {
            let l_target = l_joint
            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("DistanceJointLength")])) { True -> jr.gt(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setLength_1", [jr.div(l_v, l_scale)])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("DistanceJointFrequency")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setFrequency_1", [l_v])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("DistanceJointDampingRatio")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setDampingRatio_1", [l_v])
                Nil
            }
                False -> Nil
            }
            }
            }
            Nil
        }
            False -> case jr.truth(jr.instance_of(l_joint, "RevoluteJoint")) {
            True -> {
            let l_target = l_joint
            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("RevoluteJointMaxMotorTorque")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setMaxMotorTorque_1", [l_v])
                Nil
            }
                False -> case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("RevoluteJointMotorSpeed")])) {
                True -> {
                jr.call(l_target, "setMotorSpeed_1", [jr.to_f(jr.call_static("Math", "toRadians_1", [l_value]))])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.instance_of(l_joint, "PrismaticJoint")) {
            True -> {
            let l_target = l_joint
            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("PrismaticJointMaxMotorForce")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setMaxMotorForce_1", [l_v])
                Nil
            }
                False -> case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("PrismaticJointMotorSpeed")])) {
                True -> {
                jr.call(l_target, "setMotorSpeed_1", [jr.div(l_v, l_scale)])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.instance_of(l_joint, "MouseJoint")) {
            True -> {
            let l_target = l_joint
            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MouseJointFrequency")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setFrequency_1", [l_v])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MouseJointDampingRatio")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setDampingRatio_1", [l_v])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MouseJointMaxForce")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setMaxForce_1", [l_v])
                Nil
            }
                False -> Nil
            }
            }
            }
            Nil
        }
            False -> case jr.truth(jr.instance_of(l_joint, "WheelJoint")) {
            True -> {
            let l_target = l_joint
            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("WheelJointFrequency")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setSpringFrequencyHz_1", [l_v])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("WheelJointDampingRatio")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setSpringDampingRatio_1", [l_v])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("WheelJointMaxMotorTorque")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setMaxMotorTorque_1", [l_v])
                Nil
            }
                False -> case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("WheelJointMotorSpeed")])) {
                True -> {
                jr.call(l_target, "setMotorSpeed_1", [jr.to_f(jr.call_static("Math", "toRadians_1", [l_value]))])
                Nil
            }
                False -> Nil
            }
            }
            }
            }
            Nil
        }
            False -> case jr.truth(jr.instance_of(l_joint, "WeldJoint")) {
            True -> {
            let l_target = l_joint
            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("WeldJointFrequency")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setFrequency_1", [l_v])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("WeldJointDampingRatio")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setDampingRatio_1", [l_v])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.instance_of(l_joint, "FrictionJoint")) {
            True -> {
            let l_target = l_joint
            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("FrictionJointMaxTorque")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setMaxTorque_1", [l_v])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("FrictionJointMaxForce")])) { True -> jr.ge(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_target, "setMaxForce_1", [l_v])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.instance_of(l_joint, "GearJoint")) { True -> jr.call(l_property, "equals_1", [jr.JStr("GearJointRatio")]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_joint, "setRatio_1", [l_v])
            Nil
        }
            False -> case jr.truth(case jr.truth(case jr.truth(jr.instance_of(l_joint, "RopeJoint")) { True -> jr.call(l_property, "equals_1", [jr.JStr("RopeJointMaxLength")]) False -> jr.JBool(False) }) { True -> jr.gt(l_v, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_joint, "setMaxLength_1", [jr.div(l_v, l_scale)])
            Nil
        }
            False -> Nil
        }
        }
        }
        }
        }
        }
        }
        }
        }
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPhysicsJointSettings",
        "org.allbinary.game.canvas.GDPhysicsJointSettings",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("axisAngle_1", ["Vec2"], True, c1_m1__axisangle), 
            jr.Method("id_2", ["HashMap", "Joint"], True, c1_m2__id), 
            jr.Method("read_5", ["HashMap", "Joint", "String", "float", "float"], True, c1_m3__read), 
            jr.Method("update_4", ["Joint", "String", "double", "float"], True, c1_m4__update), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

