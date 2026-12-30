// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDShadowClones

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "clones", jr.new("ArrayList", []))
    jr.set_field(this, "history", jr.new("ArrayList", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__trim(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
        jr.while_simple(fn() { jr.gt(jr.call(jr.get_field(this, "clones"), "size_0", []), l_count) }, fn() {
            let l_clone = jr.call(jr.get_field(this, "clones"), "remove_1", [jr.sub(jr.call(jr.get_field(this, "clones"), "size_0", []), jr.JInt(1))])
            jr.call(jr.get_field(jr.get_field(this, "owner"), "linkedGDGameLayerList"), "remove_1", [l_clone])
            jr.call(jr.get_field(l_clone, "linkedGDGameLayerList"), "remove_1", [jr.get_field(this, "owner")])
            case jr.truth(jr.not(jr.call(l_clone, "isDestroyed_0", []))) {
                True -> {
                jr.call(l_clone, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
    jr.JNull
}

fn c1_m8__expired(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "owner"), "isDestroyed_0", []))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call(this, "trim_1", [jr.JInt(0)])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m9__scale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value, l_end, l_ratio, l_copy_scale, l_copy_flip] = jargs
    let l_value = jr.as_f(l_value)
    let l_end = jr.as_d(l_end)
    let l_ratio = jr.as_d(l_ratio)
        let l_magnitude = jr.as_d(case jr.truth(jr.ne(l_end, jr.JDouble(1.0))) { True -> jr.add(jr.mul(jr.call_static("Math", "abs_1", [l_value]), jr.sub(jr.JDouble(1.0), l_ratio)), jr.mul(l_end, l_ratio)) False -> case jr.truth(l_copy_scale) { True -> jr.call_static("Math", "abs_1", [l_value]) False -> jr.JInt(1) } })
    jr.as_f(jr.to_f(case jr.truth(case jr.truth(l_copy_flip) { True -> jr.lt(l_value, jr.JFloat(0.0)) False -> jr.JBool(False) }) { True -> jr.neg(l_magnitude) False -> l_magnitude }))
}

fn c1_m10__animate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_factory, l_count, l_gap, l_start, l_end, l_target_scale, l_scale_x, l_scale_y, l_angle, l_animation, l_frame, l_horizontal, l_vertical] = jargs
    let l_count = jr.as_i(l_count)
    let l_gap = jr.as_i(l_gap)
    let l_start = jr.as_d(l_start)
    let l_end = jr.as_d(l_end)
    let l_target_scale = jr.as_d(l_target_scale)
        case jr.truth(case jr.truth(case jr.truth(jr.lt(l_count, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_gap, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(jr.mul(jr.to_j(l_count), jr.call_static("Math", "max_2", [l_gap, jr.JInt(1)])), jr.get_static("Integer", "MAX_VALUE")) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Invalid shadow history size")]))
            Nil
        }
            False -> Nil
        }
        let l_source = jr.get_field(jr.get_field(this, "owner"), "gdObject")
        let l_size = jr.as_i(jr.add(jr.mul(l_count, l_gap), jr.JInt(1)))
        case jr.truth(jr.ne(jr.call(jr.get_field(this, "history"), "size_0", []), l_size)) {
            True -> {
            jr.call(jr.get_field(this, "history"), "clear_0", [])
            jr.set_field(this, "head", jr.as_i(jr.JInt(0)))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), l_size) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_initial = jr.new("GDShadowClones$Pose", [])
                jr.call(l_initial, "read_1", [jr.get_field(this, "owner")])
                jr.call(jr.get_field(this, "history"), "add_1", [l_initial])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.call(jr.call(jr.get_field(this, "history"), "get_1", [jr.get_field(this, "head")]), "read_1", [jr.get_field(this, "owner")])
        jr.call(this, "trim_1", [l_count])
        let l_last_opacity = jr.as_d(jr.call_static("Math", "max_2", [l_end, jr.div(jr.sub(l_start, l_end), jr.to_d(jr.add(l_count, jr.JInt(1))))]))
        let l_last_scale = jr.as_d(jr.call_static("Math", "max_2", [l_target_scale, jr.div(jr.JDouble(1.0), jr.to_d(jr.add(l_count, jr.JInt(1))))]))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_count) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_pose = jr.call(jr.get_field(this, "history"), "get_1", [jr.rem(jr.sub(jr.add(jr.get_field(this, "head"), l_size), jr.mul(jr.add(jr.get(l_i), jr.JInt(1)), l_gap)), l_size)])
            case jr.truth(case jr.truth(jr.eq(jr.call(jr.get_field(this, "clones"), "size_0", []), jr.get(l_i))) { True -> jr.JBool(True) False -> jr.call(jr.call(jr.get_field(this, "clones"), "get_1", [jr.get(l_i)]), "isDestroyed_0", []) }) {
                True -> {
                let l_next = jr.call(l_factory, "create_4", [l_state, jr.get_field(l_pose, "x"), jr.get_field(l_pose, "y"), jr.get_field(l_source, "gdLayerName")])
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "clones"), "size_0", []), jr.get(l_i))) {
                    True -> {
                    jr.call(jr.get_field(this, "clones"), "add_1", [l_next])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(jr.get_field(this, "owner"), "linkedGDGameLayerList"), "remove_1", [jr.call(jr.get_field(this, "clones"), "set_2", [jr.get(l_i), l_next])])
                    Nil
                }
                }
                jr.call(jr.get_field(jr.get_field(this, "owner"), "linkedGDGameLayerList"), "add_1", [l_next])
                jr.call(jr.get_field(l_next, "linkedGDGameLayerList"), "add_1", [jr.get_field(this, "owner")])
                jr.set_field(jr.get_field(l_next, "gdObject"), "zOrder", jr.as_i(jr.sub(jr.get_field(l_source, "zOrder"), jr.JInt(1))))
                jr.call(l_next, "moveDXYZ_3", [jr.JInt(0), jr.JInt(0), jr.sub(jr.get_field(jr.get_field(l_next, "gdObject"), "zOrder"), jr.call(l_next, "getZP_0", []))])
                jr.call(l_state, "updateDepth_1", [l_next])
                Nil
            }
                False -> Nil
            }
            let l_clone = jr.call(jr.get_field(this, "clones"), "get_1", [jr.get(l_i)])
            let l_any_type = jr.get_field(l_clone, "gdObject")
            let l_ratio = jr.as_d(jr.div(jr.add(jr.to_d(jr.get(l_i)), jr.JDouble(1.0)), jr.to_d(l_count)))
            jr.call(l_clone, "setPosition_3", [jr.get_field(l_pose, "x"), jr.get_field(l_pose, "y"), jr.get_field(l_any_type, "zOrder")])
            jr.set_field(l_any_type, "opacity", jr.as_f(jr.to_f(jr.mul(jr.to_d(jr.get_field(l_source, "opacity")), jr.add(jr.mul(l_start, jr.sub(jr.JDouble(1.0), l_ratio)), jr.mul(l_last_opacity, l_ratio))))))
            jr.set_field(l_any_type, "scaleX", jr.as_f(jr.call_static("GDShadowClones", "scale_5", [jr.get_field(l_pose, "scaleX"), l_last_scale, l_ratio, l_scale_x, l_horizontal])))
            jr.set_field(l_any_type, "scaleY", jr.as_f(jr.call_static("GDShadowClones", "scale_5", [jr.get_field(l_pose, "scaleY"), l_last_scale, l_ratio, l_scale_y, l_vertical])))
            case jr.truth(l_angle) {
                True -> {
                jr.call(l_any_type, "setAngle_2", [jr.get_field(l_pose, "angle"), l_clone])
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(l_animation) { True -> jr.call(l_any_type, "setAnimationByIndex_1", [jr.get_field(l_pose, "animation")]) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_clone, "resetAnimation_0", [])
                Nil
            }
                False -> Nil
            }
            case jr.truth(l_frame) {
                True -> {
                jr.call(l_clone, "pauseAnimation_0", [])
                jr.call(l_clone, "changeFrame_1", [jr.get_field(l_pose, "frame")])
                Nil
            }
                False -> Nil
            }
            jr.call(l_clone, "updateGDObject_1", [jr.JInt(0)])
            Nil
        })
            Nil
        }
        jr.set_field(this, "head", jr.as_i(jr.rem(jr.add(jr.get_field(this, "head"), jr.JInt(1)), l_size)))
    jr.JNull
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "owner", l_owner)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDShadowClones",
        "org.allbinary.game.canvas.GDShadowClones",
        "Object",
        [],
        False,
        [#("owner", jr.JNull), #("clones", jr.JNull), #("history", jr.JNull), #("head", jr.JInt(0))],
        [],
        [
            jr.Method("trim_1", ["int"], False, c1_m7__trim), 
            jr.Method("expired_0", [], False, c1_m8__expired), 
            jr.Method("scale_5", ["float", "double", "double", "boolean", "boolean"], True, c1_m9__scale), 
            jr.Method("animate_14", ["GDInstructionState", "GDExtensionObjectList", "int", "int", "double", "double", "double", "boolean", "boolean", "boolean", "boolean", "boolean", "boolean", "boolean"], False, c1_m10__animate), 
            jr.Method("jinit_1", ["GDGameLayer"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDShadowClones$Pose

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m8__read(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner] = jargs
            let l_any_type = jr.get_field(l_owner, "gdObject")
            jr.set_field(this, "x", jr.as_i(jr.call(l_any_type, "X_0", [])))
            jr.set_field(this, "y", jr.as_i(jr.call(l_any_type, "Y_0", [])))
            jr.set_field(this, "angle", jr.as_s(jr.call(l_any_type, "Angle_0", [])))
            jr.set_field(this, "scaleX", jr.as_f(jr.get_field(l_any_type, "scaleX")))
            jr.set_field(this, "scaleY", jr.as_f(jr.get_field(l_any_type, "scaleY")))
            jr.set_field(this, "animation", jr.as_i(jr.get_field(l_any_type, "animation")))
            jr.set_field(this, "frame", jr.as_i(jr.call(jr.call(l_owner, "getIndexedAnimationInterface_0", []), "getFrame_0", [])))
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDShadowClones$Pose",
        "org.allbinary.game.canvas.GDShadowClones$Pose",
        "Object",
        [],
        False,
        [#("x", jr.JInt(0)), #("y", jr.JInt(0)), #("angle", jr.JShort(0)), #("scaleX", jr.JFloat(0.0)), #("scaleY", jr.JFloat(0.0)), #("animation", jr.JInt(0)), #("frame", jr.JInt(0))],
        [],
        [
            jr.Method("read_1", ["GDGameLayer"], False, c2_m8__read), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

