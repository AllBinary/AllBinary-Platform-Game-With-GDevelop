// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPhysicsJoints

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__enabled(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [l_value])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("1"), "equals_1", [l_value]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [l_value]) }
}

fn c1_m3__angle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_degrees] = jargs
    let l_degrees = jr.as_d(l_degrees)
    jr.as_f(jr.to_f(jr.call_static("Math", "toRadians_1", [l_degrees])))
}

fn c1_m4__axis(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_degrees] = jargs
    let l_degrees = jr.as_d(l_degrees)
        let l_angle = jr.as_d(jr.sub(jr.call_static("Math", "toRadians_1", [l_degrees]), jr.call(l_owner, "getAngle_0", [])))
    jr.new("Vec2", [jr.to_f(jr.call_static("Math", "cos_1", [l_angle])), jr.to_f(jr.call_static("Math", "sin_1", [l_angle]))])
}

fn c1_m5__position(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_action, l_index, l_scale] = jargs
    let l_index = jr.as_i(l_index)
    let l_scale = jr.as_f(l_scale)
    jr.new("Vec2", [jr.div(jr.to_f(jr.call(l_action, "n_1", [l_index])), l_scale), jr.div(jr.to_f(jr.call(l_action, "n_1", [jr.add(l_index, jr.JInt(1))])), l_scale)])
}

fn c1_m6__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_a, l_b, l_data, l_scale] = jargs
    let l_scale = jr.as_f(l_scale)
        let l_first = jr.call_static("GDPhysicsJoints", "position_3", [l_data, jr.JInt(2), l_scale])
        let l_second = jr.call_static("GDPhysicsJoints", "position_3", [l_data, jr.JInt(5), l_scale])
        let l_local_a = jr.call(l_a, "getLocalPoint_1", [l_first])
        let l_local_b = jr.call(l_b, "getLocalPoint_1", [l_second])
        let l_result = jr.cell(jr.JNull)
        {
                let l_distance = jr.cell(jr.JNull)
                let l_pivot = jr.cell(jr.JNull)
                let l_slider = jr.cell(jr.JNull)
                let l_pulley = jr.cell(jr.JNull)
                let l_ratio = jr.cell(jr.JFloat(0.0))
                let l_wheel = jr.cell(jr.JNull)
                let l_weld = jr.cell(jr.JNull)
                let l_rope = jr.cell(jr.JNull)
                let l_friction = jr.cell(jr.JNull)
        jr.switch(l_type, [
        #(False, [jr.JStr("Physics2::AddDistanceJoint")], fn() {
                jr.set(l_distance, jr.new("DistanceJointDef", []))
                jr.call(jr.get(l_distance), "initialize_4", [l_a, l_b, l_first, l_second])
                case jr.truth(jr.gt(jr.call(l_data, "n_1", [jr.JInt(7)]), jr.JDouble(0.0))) {
                    True -> {
                    jr.set_field(jr.get(l_distance), "length", jr.as_i(jr.to_i(jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(7)])), l_scale))))
                    Nil
                }
                    False -> Nil
                }
                jr.set_field(jr.get(l_distance), "frequencyHz", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(8)])])))
                jr.set_field(jr.get(l_distance), "dampingRatio", case jr.truth(jr.call(jr.call(l_data, "p_1", [jr.JInt(9)]), "isEmpty_0", [])) { True -> jr.JInt(1) False -> jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(9)])])) })
                jr.set(l_result, jr.get(l_distance))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddRevoluteJointBetweenTwoBodies")], fn() {
                jr.set(l_pivot, jr.new("RevoluteJointDef", []))
                jr.call(jr.get_field(jr.get(l_pivot), "localAnchorA"), "set_1", [l_local_a])
                jr.call(jr.get_field(jr.get(l_pivot), "localAnchorB"), "set_1", [l_local_b])
                jr.set_field(jr.get(l_pivot), "enableLimit", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(7)])]))
                jr.set_field(jr.get(l_pivot), "referenceAngle", jr.call_static("GDPhysicsJoints", "angle_1", [jr.call(l_data, "n_1", [jr.JInt(8)])]))
                jr.set_field(jr.get(l_pivot), "lowerAngle", jr.call_static("GDPhysicsJoints", "angle_1", [jr.call(l_data, "n_1", [jr.JInt(9)])]))
                jr.set_field(jr.get(l_pivot), "upperAngle", jr.call_static("GDPhysicsJoints", "angle_1", [jr.call(l_data, "n_1", [jr.JInt(10)])]))
                jr.set_field(jr.get(l_pivot), "enableMotor", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(11)])]))
                jr.set_field(jr.get(l_pivot), "motorSpeed", jr.call_static("GDPhysicsJoints", "angle_1", [jr.call(l_data, "n_1", [jr.JInt(12)])]))
                jr.set_field(jr.get(l_pivot), "maxMotorTorque", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(13)])])))
                jr.set(l_result, jr.get(l_pivot))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddPrismaticJoint")], fn() {
                jr.set(l_slider, jr.new("PrismaticJointDef", []))
                jr.call(jr.get_field(jr.get(l_slider), "localAnchorA"), "set_1", [l_local_a])
                jr.call(jr.get_field(jr.get(l_slider), "localAnchorB"), "set_1", [l_local_b])
                jr.call(jr.get_field(jr.get(l_slider), "localAxisA"), "set_1", [jr.call_static("GDPhysicsJoints", "axis_2", [l_a, jr.call(l_data, "n_1", [jr.JInt(7)])])])
                jr.set_field(jr.get(l_slider), "referenceAngle", jr.call_static("GDPhysicsJoints", "angle_1", [jr.call(l_data, "n_1", [jr.JInt(8)])]))
                jr.set_field(jr.get(l_slider), "enableLimit", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(9)])]))
                jr.set_field(jr.get(l_slider), "lowerTranslation", jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(10)])), l_scale))
                jr.set_field(jr.get(l_slider), "upperTranslation", jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(11)])), l_scale))
                jr.set_field(jr.get(l_slider), "enableMotor", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(12)])]))
                jr.set_field(jr.get(l_slider), "motorSpeed", jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(13)])), l_scale))
                jr.set_field(jr.get(l_slider), "maxMotorForce", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(14)])])))
                jr.set(l_result, jr.get(l_slider))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddPulleyJoint")], fn() {
                jr.set(l_pulley, jr.new("PulleyJointDef", []))
                jr.set(l_ratio, jr.as_f(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(13)]))))
                jr.call(jr.get(l_pulley), "initialize_7", [l_a, l_b, jr.call_static("GDPhysicsJoints", "position_3", [l_data, jr.JInt(7), l_scale]), jr.call_static("GDPhysicsJoints", "position_3", [l_data, jr.JInt(9), l_scale]), l_first, l_second, case jr.truth(jr.gt(jr.get(l_ratio), jr.JFloat(0.0))) { True -> jr.get(l_ratio) False -> jr.JInt(1) }])
                case jr.truth(jr.gt(jr.call(l_data, "n_1", [jr.JInt(11)]), jr.JDouble(0.0))) {
                    True -> {
                    jr.set_field(jr.get(l_pulley), "lengthA", jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(11)])), l_scale))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.gt(jr.call(l_data, "n_1", [jr.JInt(12)]), jr.JDouble(0.0))) {
                    True -> {
                    jr.set_field(jr.get(l_pulley), "lengthB", jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(12)])), l_scale))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_result, jr.get(l_pulley))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddWheelJoint")], fn() {
                jr.set(l_wheel, jr.new("WheelJointDef", []))
                jr.call(jr.get_field(jr.get(l_wheel), "localAnchorA"), "set_1", [l_local_a])
                jr.call(jr.get_field(jr.get(l_wheel), "localAnchorB"), "set_1", [l_local_b])
                jr.call(jr.get_field(jr.get(l_wheel), "localAxisA"), "set_1", [jr.call_static("GDPhysicsJoints", "axis_2", [l_a, jr.call(l_data, "n_1", [jr.JInt(7)])])])
                jr.set_field(jr.get(l_wheel), "frequencyHz", case jr.truth(jr.gt(jr.call(l_data, "n_1", [jr.JInt(8)]), jr.JDouble(0.0))) { True -> jr.to_f(jr.call(l_data, "n_1", [jr.JInt(8)])) False -> jr.JInt(1) })
                jr.set_field(jr.get(l_wheel), "dampingRatio", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(9)])])))
                jr.set_field(jr.get(l_wheel), "enableMotor", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(10)])]))
                jr.set_field(jr.get(l_wheel), "motorSpeed", jr.call_static("GDPhysicsJoints", "angle_1", [jr.call(l_data, "n_1", [jr.JInt(11)])]))
                jr.set_field(jr.get(l_wheel), "maxMotorTorque", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(12)])])))
                jr.set(l_result, jr.get(l_wheel))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddWeldJoint")], fn() {
                jr.set(l_weld, jr.new("WeldJointDef", []))
                jr.call(jr.get_field(jr.get(l_weld), "localAnchorA"), "set_1", [l_local_a])
                jr.call(jr.get_field(jr.get(l_weld), "localAnchorB"), "set_1", [l_local_b])
                jr.set_field(jr.get(l_weld), "referenceAngle", jr.call_static("GDPhysicsJoints", "angle_1", [jr.call(l_data, "n_1", [jr.JInt(7)])]))
                jr.set_field(jr.get(l_weld), "frequencyHz", case jr.truth(jr.gt(jr.call(l_data, "n_1", [jr.JInt(8)]), jr.JDouble(0.0))) { True -> jr.to_f(jr.call(l_data, "n_1", [jr.JInt(8)])) False -> jr.JInt(1) })
                jr.set_field(jr.get(l_weld), "dampingRatio", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(9)])])))
                jr.set(l_result, jr.get(l_weld))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddRopeJoint")], fn() {
                jr.set(l_rope, jr.new("RopeJointDef", []))
                jr.call(jr.get_field(jr.get(l_rope), "localAnchorA"), "set_1", [l_local_a])
                jr.call(jr.get_field(jr.get(l_rope), "localAnchorB"), "set_1", [l_local_b])
                jr.set_field(jr.get(l_rope), "maxLength", case jr.truth(jr.gt(jr.call(l_data, "n_1", [jr.JInt(7)]), jr.JDouble(0.0))) { True -> jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(7)])), l_scale) False -> jr.call(jr.call(l_second, "sub_1", [l_first]), "length_0", []) })
                jr.set(l_result, jr.get(l_rope))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddFrictionJoint")], fn() {
                jr.set(l_friction, jr.new("FrictionJointDef", []))
                jr.call(jr.get_field(jr.get(l_friction), "localAnchorA"), "set_1", [l_local_a])
                jr.call(jr.get_field(jr.get(l_friction), "localAnchorB"), "set_1", [l_local_b])
                jr.set_field(jr.get(l_friction), "maxForce", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(7)])])))
                jr.set_field(jr.get(l_friction), "maxTorque", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(8)])])))
                jr.set(l_result, jr.get(l_friction))
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalArgumentException", [l_type]))
            Nil
        })])
        Nil
        }
        jr.set_field(jr.get(l_result), "bodyA", l_a)
        jr.set_field(jr.get(l_result), "bodyB", l_b)
        jr.set_field(jr.get(l_result), "collideConnected", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.sub(jr.call(l_data, "parameterCount_0", []), jr.JInt(2))])]))
    jr.get(l_result)
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPhysicsJoints",
        "org.allbinary.game.canvas.GDPhysicsJoints",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("enabled_1", ["String"], True, c1_m2__enabled), 
            jr.Method("angle_1", ["double"], True, c1_m3__angle), 
            jr.Method("axis_2", ["Body", "double"], True, c1_m4__axis), 
            jr.Method("position_3", ["GDInstruction", "int", "float"], True, c1_m5__position), 
            jr.Method("create_5", ["String", "Body", "Body", "GDInstruction", "float"], True, c1_m6__create), 
            jr.Method("jinit_0", [], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

