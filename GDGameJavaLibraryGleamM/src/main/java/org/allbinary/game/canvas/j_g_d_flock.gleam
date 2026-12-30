// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDFlock

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "flock", jr.new("WeakHashMap", []))
    jr.set_field(this, "stepped", jr.new("IdentityHashMap", []))
    jr.set_field(this, "birds", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__bird(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "flock"), "containsKey_1", [l_layer]))) {
            True -> {
            let l_bird = jr.new("GDFlock$Bird", [])
            jr.set_field(l_bird, "x", jr.call(l_layer, "getXP_0", []))
            jr.set_field(l_bird, "y", jr.call(l_layer, "getYP_0", []))
            jr.call(jr.get_field(this, "flock"), "put_2", [l_layer, l_bird])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "flock"), "get_1", [l_layer])
}

fn c1_m6__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_key, l_value] = jargs
    let l_value = jr.as_d(l_value)
        let l_bird = jr.call(this, "bird_1", [l_layer])
        jr.compound(fn() { jr.get_field(l_bird, "changed") }, fn(jv) { jr.bor(jv, jr.call_static("GDFlock", "settingMask_1", [l_key])) }, fn(jv) { jr.set_field(l_bird, "changed", jv) })
        jr.call_static("GDFlock", "apply_3", [l_bird, l_key, l_value])
    jr.JNull
}

fn c1_m7__settingmask(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
    jr.method(fn() {
            {
        jr.switch(l_key, [
        #(False, [jr.JStr("MaxSpeed")], fn() {
                jr.ret(jr.as_i(jr.JInt(1)))
            Nil
        }),
        #(False, [jr.JStr("MaxAcceleration")], fn() {
                jr.ret(jr.as_i(jr.JInt(2)))
            Nil
        }),
        #(False, [jr.JStr("AlignmentWeight")], fn() {
                jr.ret(jr.as_i(jr.JInt(4)))
            Nil
        }),
        #(False, [jr.JStr("SeparationWeight")], fn() {
                jr.ret(jr.as_i(jr.JInt(8)))
            Nil
        }),
        #(False, [jr.JStr("CohesionWeight")], fn() {
                jr.ret(jr.as_i(jr.JInt(16)))
            Nil
        }),
        #(False, [jr.JStr("AlignmentRadius")], fn() {
                jr.ret(jr.as_i(jr.JInt(32)))
            Nil
        }),
        #(False, [jr.JStr("SeparationRadius")], fn() {
                jr.ret(jr.as_i(jr.JInt(64)))
            Nil
        }),
        #(False, [jr.JStr("CohesionRadius")], fn() {
                jr.ret(jr.as_i(jr.JInt(128)))
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m8__needsconfiguration(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.not(jr.get_field(jr.call(this, "bird_1", [l_layer]), "configured"))
}

fn c1_m9__initial(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_key, l_value] = jargs
    let l_value = jr.as_d(l_value)
        let l_bird = jr.call(this, "bird_1", [l_layer])
        case jr.truth(jr.eq(jr.band(jr.get_field(l_bird, "changed"), jr.call_static("GDFlock", "settingMask_1", [l_key])), jr.JInt(0))) {
            True -> {
            jr.call_static("GDFlock", "apply_3", [l_bird, l_key, l_value])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m10__apply(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_bird, l_key, l_value] = jargs
    let l_value = jr.as_d(l_value)
        {
        jr.switch(l_key, [
        #(False, [jr.JStr("MaxSpeed")], fn() {
                jr.set_field(l_bird, "speed", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MaxAcceleration")], fn() {
                jr.set_field(l_bird, "acceleration", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AlignmentWeight")], fn() {
                jr.set_field(l_bird, "alignment", l_value)
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SeparationWeight")], fn() {
                jr.set_field(l_bird, "separation", l_value)
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CohesionWeight")], fn() {
                jr.set_field(l_bird, "cohesion", l_value)
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AlignmentRadius")], fn() {
                jr.set_field(l_bird, "alignmentRadius", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SeparationRadius")], fn() {
                jr.set_field(l_bird, "separationRadius", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CohesionRadius")], fn() {
                jr.set_field(l_bird, "cohesionRadius", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
                jr.brk("")
            Nil
        })])
        Nil
        }
    jr.JNull
}

fn c1_m11__seek(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_target, l_weight] = jargs
    let l_weight = jr.as_d(l_weight)
        jr.call(this, "seek_4", [l_layer, jr.call(jr.get_field(l_target, "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_target, "gdObject"), "CenterY_0", []), l_weight])
    jr.JNull
}

fn c1_m12__seek(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y, l_weight] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_weight = jr.as_d(l_weight)
        jr.call(jr.call(this, "bird_1", [l_layer]), "point_3", [jr.sub(l_x, jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", []))), jr.sub(l_y, jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", []))), l_weight])
    jr.JNull
}

fn c1_m13__avoid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y, l_radius, l_weight] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_radius = jr.as_d(l_radius)
    let l_weight = jr.as_d(l_weight)
    jr.method(fn() {
            let l_bird = jr.call(this, "bird_1", [l_layer])
            let l_speed = jr.as_d(jr.call_static("Math", "hypot_2", [jr.get_field(l_bird, "vx"), jr.get_field(l_bird, "vy")]))
            case jr.truth(case jr.truth(jr.eq(l_speed, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.le(l_radius, jr.JDouble(0.0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_dx = jr.as_d(jr.sub(l_x, jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", []))))
            let l_dy = jr.as_d(jr.sub(l_y, jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", []))))
            let l_distance = jr.as_d(jr.div(jr.sub(jr.mul(jr.get_field(l_bird, "vy"), l_dx), jr.mul(jr.get_field(l_bird, "vx"), l_dy)), l_speed))
            case jr.truth(case jr.truth(jr.gt(l_distance, jr.JDouble(0.0))) { True -> jr.lt(l_distance, l_radius) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_bird, "point_3", [jr.neg(l_dy), l_dx, l_weight])
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.lt(l_distance, jr.JDouble(0.0))) { True -> jr.gt(l_distance, jr.neg(l_radius)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_bird, "point_3", [l_dy, jr.neg(l_dx), l_weight])
            Nil
        }
            False -> Nil
        }
        }
        jr.JNull
    })
}

fn c1_m14__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_frame, l_elapsed, l_rotate] = jargs
    let l_frame = jr.as_j(l_frame)
    let l_elapsed = jr.as_j(l_elapsed)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "stepped"), "containsKey_1", [l_layers])) { True -> jr.eq(jr.call(jr.get_field(this, "stepped"), "get_1", [l_layers]), jr.to_d(l_frame)) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(this, "stepped"), "put_2", [l_layers, l_frame])
            let l_size = jr.as_i(jr.call(l_layers, "size_0", []))
            case jr.truth(jr.lt(jr.alen(jr.get_field(this, "birds")), l_size)) {
            True -> {
            jr.set_field(this, "birds", jr.new_array("L", 1, [l_size]))
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_size) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            let l_bird = jr.call(this, "bird_1", [l_layer])
            case jr.truth(jr.ne(jr.call(l_layer, "getXP_0", []), jr.call_static("Math", "round_1", [jr.get_field(l_bird, "x")]))) {
                True -> {
                jr.set_field(l_bird, "x", jr.call(l_layer, "getXP_0", []))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.call(l_layer, "getYP_0", []), jr.call_static("Math", "round_1", [jr.get_field(l_bird, "y")]))) {
                True -> {
                jr.set_field(l_bird, "y", jr.call(l_layer, "getYP_0", []))
                Nil
            }
                False -> Nil
            }
            jr.set_field(l_bird, "rotate", l_rotate)
            jr.set_field(l_bird, "configured", jr.JBool(True))
            jr.aset(jr.get_field(this, "birds"), jr.get(l_i), l_bird)
            Nil
        })
            Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_size) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "birds"), jr.get(l_i)), "steer_2", [jr.get_field(this, "birds"), l_size])
            Nil
        })
            Nil
        }
            let l_seconds = jr.as_d(jr.mul(jr.call_static("Math", "max_2", [jr.JInt(0), l_elapsed]), jr.JDouble(0.001)))
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_size) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "birds"), jr.get(l_i)), "move_2", [jr.call(l_layers, "get_1", [jr.get(l_i)]), l_seconds])
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m15__remove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.call(jr.get_field(this, "flock"), "remove_1", [l_layer])
    jr.JNull
}

fn c1_m16__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "flock"), "clear_0", [])
        jr.call(jr.get_field(this, "stepped"), "clear_0", [])
        jr.set_field(this, "birds", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDFlock",
        "org.allbinary.game.canvas.GDFlock",
        "Object",
        [],
        False,
        [#("flock", jr.JNull), #("stepped", jr.JNull), #("birds", jr.JNull)],
        [],
        [
            jr.Method("bird_1", ["GDGameLayer"], False, c1_m5__bird), 
            jr.Method("set_3", ["GDGameLayer", "String", "double"], False, c1_m6__set), 
            jr.Method("settingMask_1", ["String"], True, c1_m7__settingmask), 
            jr.Method("needsConfiguration_1", ["GDGameLayer"], False, c1_m8__needsconfiguration), 
            jr.Method("initial_3", ["GDGameLayer", "String", "double"], False, c1_m9__initial), 
            jr.Method("apply_3", ["GDFlock$Bird", "String", "double"], True, c1_m10__apply), 
            jr.Method("seek_3", ["GDGameLayer", "GDGameLayer", "double"], False, c1_m11__seek), 
            jr.Method("seek_4", ["GDGameLayer", "double", "double", "double"], False, c1_m12__seek), 
            jr.Method("avoid_5", ["GDGameLayer", "double", "double", "double", "double"], False, c1_m13__avoid), 
            jr.Method("step_4", ["BasicArrayList", "long", "long", "boolean"], False, c1_m14__step), 
            jr.Method("remove_1", ["GDGameLayer"], False, c1_m15__remove), 
            jr.Method("clear_0", [], False, c1_m16__clear), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDFlock$Bird

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "speed", jr.as_d(jr.JDouble(360.0)))
    jr.set_field(this, "acceleration", jr.as_d(jr.JDouble(360.0)))
    jr.set_field(this, "cohesion", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "separation", jr.as_d(jr.JDouble(10.0)))
    jr.set_field(this, "alignment", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "cohesionRadius", jr.as_d(jr.JDouble(64.0)))
    jr.set_field(this, "separationRadius", jr.as_d(jr.JDouble(32.0)))
    jr.set_field(this, "alignmentRadius", jr.as_d(jr.JDouble(48.0)))
    jr.set_field(this, "rotate", jr.JBool(True))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m20__point(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy, l_weight] = jargs
    let l_dx = jr.as_d(l_dx)
    let l_dy = jr.as_d(l_dy)
    let l_weight = jr.as_d(l_weight)
            let l_length = jr.as_d(jr.call_static("Math", "hypot_2", [l_dx, l_dy]))
            case jr.truth(jr.gt(l_length, jr.JDouble(0.0))) {
                True -> {
                jr.compound(fn() { jr.get_field(this, "requestX") }, fn(jv) { jr.add(jv, jr.div(jr.mul(l_weight, l_dx), l_length)) }, fn(jv) { jr.set_field(this, "requestX", jv) })
                jr.compound(fn() { jr.get_field(this, "requestY") }, fn(jv) { jr.add(jv, jr.div(jr.mul(l_weight, l_dy), l_length)) }, fn(jv) { jr.set_field(this, "requestY", jv) })
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c2_m21__steer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_neighbors, l_size] = jargs
    let l_size = jr.as_i(l_size)
            let l_separate_x = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_separate_y = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_align_x = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_align_y = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_gather_x = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_gather_y = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_close = jr.as_d(jr.mul(jr.get_field(this, "separationRadius"), jr.get_field(this, "separationRadius")))
            let l_parallel = jr.as_d(jr.mul(jr.get_field(this, "alignmentRadius"), jr.get_field(this, "alignmentRadius")))
            let l_gather = jr.as_d(jr.mul(jr.get_field(this, "cohesionRadius"), jr.get_field(this, "cohesionRadius")))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), l_size) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_other = jr.aget(l_neighbors, jr.get(l_i))
                case jr.truth(jr.eq(l_other, this)) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_dx = jr.as_d(jr.sub(jr.get_field(l_other, "x"), jr.get_field(this, "x")))
                let l_dy = jr.as_d(jr.sub(jr.get_field(l_other, "y"), jr.get_field(this, "y")))
                let l_distance = jr.as_d(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)))
                case jr.truth(case jr.truth(jr.lt(l_distance, l_close)) { True -> jr.gt(l_distance, jr.JDouble(0.0)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.compound(fn() { jr.get(l_separate_x) }, fn(jv) { jr.sub(jv, jr.div(l_dx, l_distance)) }, fn(jv) { jr.set(l_separate_x, jv) })
                    jr.compound(fn() { jr.get(l_separate_y) }, fn(jv) { jr.sub(jv, jr.div(l_dy, l_distance)) }, fn(jv) { jr.set(l_separate_y, jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.lt(l_distance, l_parallel)) {
                    True -> {
                    jr.compound(fn() { jr.get(l_align_x) }, fn(jv) { jr.add(jv, jr.get_field(l_other, "vx")) }, fn(jv) { jr.set(l_align_x, jv) })
                    jr.compound(fn() { jr.get(l_align_y) }, fn(jv) { jr.add(jv, jr.get_field(l_other, "vy")) }, fn(jv) { jr.set(l_align_y, jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.lt(l_distance, l_gather)) {
                    True -> {
                    jr.compound(fn() { jr.get(l_gather_x) }, fn(jv) { jr.add(jv, l_dx) }, fn(jv) { jr.set(l_gather_x, jv) })
                    jr.compound(fn() { jr.get(l_gather_y) }, fn(jv) { jr.add(jv, l_dy) }, fn(jv) { jr.set(l_gather_y, jv) })
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            jr.call(this, "point_3", [jr.get(l_separate_x), jr.get(l_separate_y), jr.get_field(this, "separation")])
            jr.call(this, "point_3", [jr.get(l_align_x), jr.get(l_align_y), jr.get_field(this, "alignment")])
            jr.call(this, "point_3", [jr.get(l_gather_x), jr.get(l_gather_y), jr.get_field(this, "cohesion")])
            let l_desired = jr.as_d(jr.call_static("Math", "hypot_2", [jr.get_field(this, "requestX"), jr.get_field(this, "requestY")]))
            let l_factor = jr.as_d(case jr.truth(jr.gt(l_desired, jr.JDouble(0.0))) { True -> jr.div(jr.get_field(this, "speed"), l_desired) False -> jr.JInt(0) })
            jr.set_field(this, "ax", jr.as_d(jr.sub(jr.mul(jr.get_field(this, "requestX"), l_factor), jr.get_field(this, "vx"))))
            jr.set_field(this, "ay", jr.as_d(jr.sub(jr.mul(jr.get_field(this, "requestY"), l_factor), jr.get_field(this, "vy"))))
            let l_length = jr.as_d(jr.call_static("Math", "hypot_2", [jr.get_field(this, "ax"), jr.get_field(this, "ay")]))
            case jr.truth(jr.gt(l_length, jr.get_field(this, "acceleration"))) {
                True -> {
                jr.compound(fn() { jr.get_field(this, "ax") }, fn(jv) { jr.mul(jv, jr.div(jr.get_field(this, "acceleration"), l_length)) }, fn(jv) { jr.set_field(this, "ax", jv) })
                jr.compound(fn() { jr.get_field(this, "ay") }, fn(jv) { jr.mul(jv, jr.div(jr.get_field(this, "acceleration"), l_length)) }, fn(jv) { jr.set_field(this, "ay", jv) })
                Nil
            }
                False -> Nil
            }
            jr.set_field(this, "requestX", jr.as_d(jr.JDouble(0.0)))
            jr.set_field(this, "requestY", jr.as_d(jr.JDouble(0.0)))
    jr.JNull
}

fn c2_m22__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_seconds] = jargs
    let l_seconds = jr.as_d(l_seconds)
            let l_old_x = jr.as_d(jr.get_field(this, "vx"))
            let l_old_y = jr.as_d(jr.get_field(this, "vy"))
            jr.compound(fn() { jr.get_field(this, "vx") }, fn(jv) { jr.add(jv, jr.mul(jr.get_field(this, "ax"), l_seconds)) }, fn(jv) { jr.set_field(this, "vx", jv) })
            jr.compound(fn() { jr.get_field(this, "vy") }, fn(jv) { jr.add(jv, jr.mul(jr.get_field(this, "ay"), l_seconds)) }, fn(jv) { jr.set_field(this, "vy", jv) })
            let l_length = jr.as_d(jr.call_static("Math", "hypot_2", [jr.get_field(this, "vx"), jr.get_field(this, "vy")]))
            case jr.truth(jr.gt(l_length, jr.get_field(this, "speed"))) {
                True -> {
                jr.compound(fn() { jr.get_field(this, "vx") }, fn(jv) { jr.mul(jv, jr.div(jr.get_field(this, "speed"), l_length)) }, fn(jv) { jr.set_field(this, "vx", jv) })
                jr.compound(fn() { jr.get_field(this, "vy") }, fn(jv) { jr.mul(jv, jr.div(jr.get_field(this, "speed"), l_length)) }, fn(jv) { jr.set_field(this, "vy", jv) })
                Nil
            }
                False -> Nil
            }
            jr.compound(fn() { jr.get_field(this, "x") }, fn(jv) { jr.add(jv, jr.mul(jr.mul(jr.add(l_old_x, jr.get_field(this, "vx")), l_seconds), jr.JDouble(0.5))) }, fn(jv) { jr.set_field(this, "x", jv) })
            jr.compound(fn() { jr.get_field(this, "y") }, fn(jv) { jr.add(jv, jr.mul(jr.mul(jr.add(l_old_y, jr.get_field(this, "vy")), l_seconds), jr.JDouble(0.5))) }, fn(jv) { jr.set_field(this, "y", jv) })
            let l_any_type = jr.get_field(l_layer, "gdObject")
            jr.call(l_any_type, "setX_1", [jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(this, "x")]))])
            jr.call(l_any_type, "setY_1", [jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(this, "y")]))])
            case jr.truth(case jr.truth(jr.get_field(this, "rotate")) { True -> jr.gt(l_length, jr.JDouble(0.0)) False -> jr.JBool(False) }) {
                True -> {
                let l_heading = jr.as_s(jr.to_s(jr.call_static("Math", "floorMod_2", [jr.to_i(jr.call_static("Math", "round_1", [jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get_field(this, "vy"), jr.get_field(this, "vx")])])])), jr.JInt(360)])))
                case jr.truth(jr.gt(jr.alen(jr.get_field(l_layer, "worldImage")), jr.JInt(0))) {
                    True -> {
                    jr.call(l_any_type, "setAngle_1", [l_heading])
                    Nil
                }
                    False -> {
                    jr.call(l_any_type, "setAngle_2", [l_heading, l_layer])
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            jr.call(l_layer, "updatePosition_0", [])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDFlock$Bird",
        "org.allbinary.game.canvas.GDFlock$Bird",
        "Object",
        [],
        False,
        [#("x", jr.JDouble(0.0)), #("y", jr.JDouble(0.0)), #("vx", jr.JDouble(0.0)), #("vy", jr.JDouble(0.0)), #("ax", jr.JDouble(0.0)), #("ay", jr.JDouble(0.0)), #("requestX", jr.JDouble(0.0)), #("requestY", jr.JDouble(0.0)), #("speed", jr.JDouble(0.0)), #("acceleration", jr.JDouble(0.0)), #("cohesion", jr.JDouble(0.0)), #("separation", jr.JDouble(0.0)), #("alignment", jr.JDouble(0.0)), #("cohesionRadius", jr.JDouble(0.0)), #("separationRadius", jr.JDouble(0.0)), #("alignmentRadius", jr.JDouble(0.0)), #("rotate", jr.JBool(False)), #("configured", jr.JBool(False)), #("changed", jr.JInt(0))],
        [],
        [
            jr.Method("point_3", ["double", "double", "double"], False, c2_m20__point), 
            jr.Method("steer_2", ["GDFlock$BirdArr", "int"], False, c2_m21__steer), 
            jr.Method("move_2", ["GDGameLayer", "double"], False, c2_m22__move), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

