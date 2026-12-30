// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDInstanceSelection

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "members", jr.new("IdentityHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "members"), "clear_0", [])
    jr.JNull
}

fn c1_m3__include(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.call(jr.get_field(this, "members"), "put_2", [l_layer, jr.JBool(True)])
    jr.JNull
}

fn c1_m4__includes(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.call(jr.JBool(True), "equals_1", [jr.call(jr.get_field(this, "members"), "get_1", [l_layer])])
}

fn c1_m5__consider(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "members"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "members"), "put_2", [l_layer, jr.JBool(False)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m6__restrict(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers] = jargs
        {
            let l_i = jr.cell(jr.as_i(jr.sub(jr.call(l_layers, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(jr.call(jr.JBool(False), "equals_1", [jr.call(jr.get_field(this, "members"), "get_1", [l_layer])])) {
                True -> {
                jr.call(l_layers, "remove_1", [jr.get(l_i)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m7__choose(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_random] = jargs
    jr.method(fn() {
            let l_live = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_each_simple(l_layers, fn(l_layer) { {
            jr.call(this, "consider_1", [l_layer])
            case jr.truth(jr.not(jr.call(l_layer, "isDestroyed_0", []))) {
                True -> {
                jr.incr(fn() { jr.get(l_live) }, fn(jv) { jr.set(l_live, jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            case jr.truth(jr.eq(jr.get(l_live), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_index = jr.cell(jr.as_i(jr.call(l_random, "nextInt_1", [jr.get(l_live)])))
            jr.for_each_simple(l_layers, fn(l_layer) { {
            case jr.truth(case jr.truth(jr.not(jr.call(l_layer, "isDestroyed_0", []))) { True -> jr.eq(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(this, "include_1", [l_layer])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m8__facing(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_subjects, l_targets, l_tolerance, l_inverted] = jargs
    let l_tolerance = jr.as_d(l_tolerance)
        let l_matched = jr.cell(jr.JBool(False))
        case jr.truth(jr.not(l_inverted)) {
            True -> {
            jr.for_each_simple(l_targets, fn(l_layer) { {
                jr.call(this, "consider_1", [l_layer])
                Nil
            } })
            Nil
        }
            False -> Nil
        }
        jr.for_each("", l_subjects, fn(l_first) { {
            jr.call(this, "consider_1", [l_first])
            case jr.truth(jr.call(l_first, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_subject = jr.get_field(l_first, "gdObject")
            let l_x = jr.as_d(jr.add(jr.to_d(jr.call(l_subject, "X_0", [])), jr.mul(jr.to_d(jr.get_field(l_subject, "width")), jr.JDouble(0.5))))
            let l_y = jr.as_d(jr.add(jr.to_d(jr.call(l_subject, "Y_0", [])), jr.mul(jr.to_d(jr.get_field(l_subject, "height")), jr.JDouble(0.5))))
            let l_any = jr.cell(jr.JBool(False))
            jr.for_each("", l_targets, fn(l_second) { {
                case jr.truth(case jr.truth(jr.eq(l_first, l_second)) { True -> jr.JBool(True) False -> jr.call(l_second, "isDestroyed_0", []) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_target = jr.get_field(l_second, "gdObject")
                let l_dx = jr.as_d(jr.sub(jr.add(jr.to_d(jr.call(l_target, "X_0", [])), jr.mul(jr.to_d(jr.get_field(l_target, "width")), jr.JDouble(0.5))), l_x))
                let l_dy = jr.as_d(jr.sub(jr.add(jr.to_d(jr.call(l_target, "Y_0", [])), jr.mul(jr.to_d(jr.get_field(l_target, "height")), jr.JDouble(0.5))), l_y))
                let l_angle = jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [l_dy, l_dx])]))
                let l_delta = jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(jr.to_d(jr.call(l_subject, "Angle_0", [])), l_angle), jr.JDouble(360.0)]))
                case jr.truth(jr.le(jr.call_static("Math", "abs_1", [l_delta]), jr.mul(l_tolerance, jr.JDouble(0.5)))) {
                    True -> {
                    jr.set(l_any, jr.JBool(True))
                    case jr.truth(jr.not(l_inverted)) {
                        True -> {
                        jr.call(this, "include_1", [l_second])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            case jr.truth(jr.ne(jr.get(l_any), l_inverted)) {
                True -> {
                jr.call(this, "include_1", [l_first])
                jr.set(l_matched, jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
    jr.get(l_matched)
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDInstanceSelection",
        "org.allbinary.game.canvas.GDInstanceSelection",
        "Object",
        [],
        False,
        [#("members", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c1_m2__reset), 
            jr.Method("include_1", ["GDGameLayer"], False, c1_m3__include), 
            jr.Method("includes_1", ["GDGameLayer"], False, c1_m4__includes), 
            jr.Method("consider_1", ["GDGameLayer"], False, c1_m5__consider), 
            jr.Method("restrict_1", ["ArrayList"], False, c1_m6__restrict), 
            jr.Method("choose_2", ["ArrayList", "Random"], False, c1_m7__choose), 
            jr.Method("facing_4", ["ArrayList", "ArrayList", "double", "boolean"], False, c1_m8__facing), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

