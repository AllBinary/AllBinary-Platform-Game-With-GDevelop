// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDJointConnector

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m15__configure(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_distance, l_frequency, l_damping, l_breaking_force, l_motor, l_speed, l_torque, l_limits, l_lower, l_upper] = jargs
    let l_distance = jr.as_d(l_distance)
    let l_frequency = jr.as_d(l_frequency)
    let l_damping = jr.as_d(l_damping)
    let l_breaking_force = jr.as_d(l_breaking_force)
    let l_speed = jr.as_d(l_speed)
    let l_torque = jr.as_d(l_torque)
    let l_lower = jr.as_d(l_lower)
    let l_upper = jr.as_d(l_upper)
        jr.set_field(this, "distance", jr.as_d(l_distance))
        jr.set_field(this, "frequency", jr.as_d(l_frequency))
        jr.set_field(this, "damping", jr.as_d(l_damping))
        jr.set_field(this, "breakingForce", jr.as_d(l_breaking_force))
        jr.set_field(this, "motor", l_motor)
        jr.set_field(this, "speed", jr.as_d(l_speed))
        jr.set_field(this, "torque", jr.as_d(l_torque))
        jr.set_field(this, "limits", l_limits)
        jr.set_field(this, "lower", jr.as_d(l_lower))
        jr.set_field(this, "upper", jr.as_d(l_upper))
    jr.JNull
}

fn c1_m16__contains(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_area, l_point] = jargs
        let l_angle = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(l_area, "Angle_0", [])]))
        let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [l_angle]))
        let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [l_angle]))
        let l_dx = jr.as_d(jr.to_d(jr.sub(jr.call(l_point, "CenterX_0", []), jr.call(l_area, "CenterX_0", []))))
        let l_dy = jr.as_d(jr.to_d(jr.sub(jr.call(l_point, "CenterY_0", []), jr.call(l_area, "CenterY_0", []))))
    case jr.truth(jr.le(jr.call_static("Math", "abs_1", [jr.add(jr.mul(l_dx, l_cos), jr.mul(l_dy, l_sin))]), jr.mul(jr.to_d(jr.get_field(l_area, "width")), jr.JDouble(0.5)))) { True -> jr.le(jr.call_static("Math", "abs_1", [jr.sub(jr.mul(l_dy, l_cos), jr.mul(l_dx, l_sin))]), jr.mul(jr.to_d(jr.get_field(l_area, "height")), jr.JDouble(0.5))) False -> jr.JBool(False) }
}

fn c1_m17__number(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.call_static("Double", "toString_1", [l_value])
}

fn c1_m18__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_operation, l_marker, l_first, l_second, l_common_anchor] = jargs
    jr.method(fn() {
            let l_a = case jr.truth(l_common_anchor) { True -> jr.get_field(l_marker, "gdObject") False -> jr.get_field(l_first, "gdObject") }
            let l_b = case jr.truth(l_common_anchor) { True -> jr.get_field(l_marker, "gdObject") False -> jr.get_field(l_second, "gdObject") }
            let l_x1 = jr.call_static("Integer", "toString_1", [jr.call(l_a, "CenterX_0", [])])
            let l_y1 = jr.call_static("Integer", "toString_1", [jr.call(l_a, "CenterY_0", [])])
            let l_x2 = jr.call_static("Integer", "toString_1", [jr.call(l_b, "CenterX_0", [])])
            let l_y2 = jr.call_static("Integer", "toString_1", [jr.call(l_b, "CenterY_0", [])])
            let l_angle = jr.call_static("Integer", "toString_1", [jr.sub(jr.call(jr.get_field(l_second, "gdObject"), "Angle_0", []), jr.call(jr.get_field(l_first, "gdObject"), "Angle_0", []))])
            let l_args = jr.cell(jr.JNull)
            let l_type = jr.cell(jr.JNull)
            {
        jr.switch(l_operation, [
        #(False, [jr.JStr("CreateRevoluteJoints")], fn() {
                jr.set(l_type, jr.JStr("Physics2::AddRevoluteJointBetweenTwoBodies"))
                jr.set(l_args, jr.array_of("L", [jr.JStr(""), jr.JStr(""), l_x1, l_y1, jr.JStr(""), l_x2, l_y2, jr.call_static("Boolean", "toString_1", [jr.get_field(this, "limits")]), l_angle, jr.call_static("GDJointConnector", "number_1", [jr.get_field(this, "lower")]), jr.call_static("GDJointConnector", "number_1", [jr.get_field(this, "upper")]), jr.call_static("Boolean", "toString_1", [jr.get_field(this, "motor")]), jr.call_static("GDJointConnector", "number_1", [jr.get_field(this, "speed")]), jr.call_static("GDJointConnector", "number_1", [jr.get_field(this, "torque")]), jr.JStr("no"), jr.JStr("")]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CreateWeldJoints")], fn() {
                jr.set(l_type, jr.JStr("Physics2::AddWeldJoint"))
                jr.set(l_args, jr.array_of("L", [jr.JStr(""), jr.JStr(""), l_x1, l_y1, jr.JStr(""), l_x2, l_y2, l_angle, jr.call_static("GDJointConnector", "number_1", [jr.get_static("GDJointConnector", "WELD_FREQUENCY")]), jr.call_static("GDJointConnector", "number_1", [jr.get_static("GDJointConnector", "WELD_DAMPING")]), jr.JStr("no"), jr.JStr("")]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CreateDistanceJoints")], fn() {
                jr.set(l_type, jr.JStr("Physics2::AddDistanceJoint"))
                jr.set(l_args, jr.array_of("L", [jr.JStr(""), jr.JStr(""), l_x1, l_y1, jr.JStr(""), l_x2, l_y2, jr.call_static("GDJointConnector", "number_1", [jr.get_field(this, "distance")]), jr.call_static("GDJointConnector", "number_1", [jr.get_field(this, "frequency")]), jr.call_static("GDJointConnector", "number_1", [jr.get_field(this, "damping")]), jr.JStr("no"), jr.JStr("")]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CreateRopeJoints")], fn() {
                jr.set(l_type, jr.JStr("Physics2::AddRopeJoint"))
                jr.set(l_args, jr.array_of("L", [jr.JStr(""), jr.JStr(""), l_x1, l_y1, jr.JStr(""), l_x2, l_y2, jr.call_static("GDJointConnector", "number_1", [jr.get_field(this, "distance")]), jr.JStr("no"), jr.JStr("")]))
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        })])
        Nil
        }
            let l_action = jr.new("GDInstruction", [jr.get_field(l_data, "scene"), jr.get_field(l_data, "game"), jr.new_array("L", 1, [jr.JInt(0)]), jr.get(l_type), jr.JBool(False), jr.get(l_args)])
            jr.ret(jr.as_i(jr.call(jr.call(jr.get_field(l_data, "state"), "physics_0", []), "connect_4", [jr.get(l_type), l_first, l_second, l_action])))
        jr.JNull
    })
}

fn c1_m19__connect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_operation, l_marker, l_bodies] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "joint"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.call(l_marker, "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_common = case jr.truth(jr.call(l_operation, "equals_1", [jr.JStr("CreateWeldJoints")])) { True -> jr.JBool(True) False -> jr.call(l_operation, "equals_1", [jr.JStr("CreateRevoluteJoints")]) }
            let l_first = jr.cell(l_marker)
            jr.for_each("", l_bodies, fn(l_candidate) { {
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_candidate, jr.get(l_first))) { True -> jr.JBool(True) False -> jr.eq(l_candidate, l_marker) }) { True -> jr.JBool(True) False -> jr.call(l_candidate, "isDestroyed_0", []) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(case jr.truth(l_common) { True -> jr.call_static("GDJointConnector", "contains_2", [jr.get_field(l_candidate, "gdObject"), jr.get_field(l_marker, "gdObject")]) False -> jr.call_static("GDJointConnector", "contains_2", [jr.get_field(l_marker, "gdObject"), jr.get_field(l_candidate, "gdObject")]) })) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.get(l_first), l_marker)) {
                True -> {
                jr.set(l_first, l_candidate)
                jr.call_static("GDInstruction", "link_2", [jr.get(l_first), l_marker])
                Nil
            }
                False -> {
                jr.set_field(this, "joint", jr.as_i(jr.call(this, "create_6", [l_data, l_operation, l_marker, jr.get(l_first), l_candidate, l_common])))
                case jr.truth(jr.ne(jr.get_field(this, "joint"), jr.JInt(0))) {
                    True -> {
                    jr.call_static("GDInstruction", "link_2", [l_candidate, l_marker])
                    jr.call(jr.get_field(l_data, "variables"), "set_3", [jr.get_field(l_marker, "gdObject"), jr.get_static("GDJointConnector", "ID"), jr.get_field(this, "joint")])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
                Nil
            }
            }
            Nil
        } })
        jr.JNull
    })
}

fn c1_m20__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_operation] = jargs
    jr.method(fn() {
            {
        jr.switch(l_operation, [
        #(False, [jr.JStr("SetBreakingForce")], fn() {
                jr.set_field(this, "breakingForce", jr.as_d(jr.call(l_data, "n_1", [jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetEnableMotor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetMotorEnabled")], fn() {
                jr.set_field(this, "motor", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(2)])]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetMotorStrength")], fn() {
                jr.set_field(this, "torque", jr.as_d(jr.call(l_data, "n_1", [jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetMotorSpeed")], fn() {
                jr.set_field(this, "speed", jr.as_d(jr.call(l_data, "n_1", [jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetEnableAngleLimits")], fn() {
                jr.set_field(this, "limits", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(2)])]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetClockwiseAngleLimit")], fn() {
                jr.set_field(this, "upper", jr.as_d(jr.call(l_data, "n_1", [jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetCounterClockwiseAngleLimit")], fn() {
                jr.set_field(this, "lower", jr.as_d(jr.call(l_data, "n_1", [jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetFrequency")], fn() {
                jr.set_field(this, "frequency", jr.as_d(jr.call(l_data, "n_1", [jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetDampingRatio")], fn() {
                jr.set_field(this, "damping", jr.as_d(jr.call(l_data, "n_1", [jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetMaxDistance")], fn() {
                jr.set_field(this, "distance", jr.as_d(jr.call(l_data, "n_1", [jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("BreakJointIfNeeded")], fn() {
                case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "joint"), jr.JInt(0))) { True -> jr.ge(jr.call(jr.call(jr.get_field(l_data, "state"), "physics_0", []), "reactionForce_1", [jr.get_field(this, "joint")]), jr.get_field(this, "breakingForce")) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.call(jr.get_field(l_data, "state"), "physics_0", []), "remove_1", [jr.get_field(this, "joint")])
                    jr.set_field(this, "joint", jr.as_i(jr.JInt(-1)))
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.JBool(False))
            Nil
        })])
        Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m21__execute(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_type, l_picked, l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_operation = jr.call(l_type, "substring_1", [jr.add(jr.call(l_type, "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])
            case jr.truth(jr.call(l_operation, "startsWith_1", [jr.JStr("Create")])) {
            True -> {
            let l_bodies = jr.new("ArrayList", [])
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(1)]), l_bodies])
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(3)]), jr.get_field(l_data, "selection")])
            jr.for_each_simple(jr.get_field(l_data, "selection"), fn(l_marker) { {
                jr.call(jr.call(jr.get_field(l_data, "state"), "jointConnector_1", [l_marker]), "connect_4", [l_data, l_operation, l_marker, l_bodies])
                Nil
            } })
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(0)]), jr.get_field(l_data, "selection")])
            case jr.truth(jr.ge(l_index, jr.JInt(0))) {
            True -> {
            jr.ret(case jr.truth(jr.lt(l_index, jr.call(jr.get_field(l_data, "selection"), "size_0", []))) { True -> jr.call(jr.call(jr.get_field(l_data, "state"), "jointConnector_1", [jr.call(jr.get_field(l_data, "selection"), "get_1", [l_index])]), "update_2", [l_data, l_operation]) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            jr.for_each_simple(l_picked, fn(l_marker) { {
            case jr.truth(case jr.truth(jr.ne(l_marker, jr.JNull)) { True -> jr.call(jr.get_field(l_data, "selection"), "contains_1", [l_marker]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call(jr.call(jr.get_field(l_data, "state"), "jointConnector_1", [l_marker]), "update_2", [l_data, l_operation]))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.for_each_simple(jr.get_field(l_data, "selection"), fn(l_marker) { {
            case jr.truth(jr.not(jr.call(jr.call(jr.get_field(l_data, "state"), "jointConnector_1", [l_marker]), "update_2", [l_data, l_operation]))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(True))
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
        "GDJointConnector",
        "org.allbinary.game.canvas.GDJointConnector",
        "Object",
        [],
        False,
        [#("joint", jr.JInt(0)), #("distance", jr.JDouble(0.0)), #("frequency", jr.JDouble(0.0)), #("damping", jr.JDouble(0.0)), #("breakingForce", jr.JDouble(0.0)), #("motor", jr.JBool(False)), #("speed", jr.JDouble(0.0)), #("torque", jr.JDouble(0.0)), #("limits", jr.JBool(False)), #("lower", jr.JDouble(0.0)), #("upper", jr.JDouble(0.0))],
        [#("ID", jr.JStr("JointID")), #("WELD_FREQUENCY", jr.as_d(jr.JDouble(30.0))), #("WELD_DAMPING", jr.as_d(jr.JDouble(1.0)))],
        [
            jr.Method("configure_10", ["double", "double", "double", "double", "boolean", "double", "double", "boolean", "double", "double"], False, c1_m15__configure), 
            jr.Method("contains_2", ["GDObject", "GDObject"], True, c1_m16__contains), 
            jr.Method("number_1", ["double"], True, c1_m17__number), 
            jr.Method("create_6", ["GDInstruction", "String", "GDGameLayer", "GDGameLayer", "GDGameLayer", "boolean"], False, c1_m18__create), 
            jr.Method("connect_4", ["GDInstruction", "String", "GDGameLayer", "ArrayList"], False, c1_m19__connect), 
            jr.Method("update_2", ["GDInstruction", "String"], False, c1_m20__update), 
            jr.Method("execute_4", ["GDInstruction", "String", "GDGameLayerArr", "int"], True, c1_m21__execute), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

