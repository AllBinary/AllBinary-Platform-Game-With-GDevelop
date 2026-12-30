// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDAbsorbus

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__selected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_candidates, l_picked, l_slot, l_newest] = jargs
    let l_slot = jr.as_i(l_slot)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.ge(l_slot, jr.JInt(0))) { True -> jr.lt(l_slot, jr.alen(l_picked)) False -> jr.JBool(False) }) { True -> jr.call(l_candidates, "contains_1", [jr.aget(l_picked, l_slot)]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.aget(l_picked, l_slot))
            Nil
        }
            False -> Nil
        }
            jr.for_each_simple(l_picked, fn(l_candidate) { {
            case jr.truth(case jr.truth(jr.ne(l_candidate, jr.JNull)) { True -> jr.call(l_candidates, "contains_1", [l_candidate]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(l_candidate)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.call(l_candidates, "get_1", [case jr.truth(l_newest) { True -> jr.sub(jr.call(l_candidates, "size_0", []), jr.JInt(1)) False -> jr.JInt(0) }]))
        jr.JNull
    })
}

fn c1_m4__execute(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_action, l_picked, l_source_slot, l_target_slot] = jargs
    let l_source_slot = jr.as_i(l_source_slot)
    let l_target_slot = jr.as_i(l_target_slot)
    jr.method(fn() {
            let l_place = jr.call(l_action, "equals_1", [jr.JStr("Absorbus::PlaceImage")])
            let l_remove = jr.call(l_action, "equals_1", [jr.JStr("Absorbus::RemoveWithImage")])
            let l_sources = jr.new("ArrayList", [])
            let l_targets = jr.new("ArrayList", [])
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(1)]), l_sources])
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [case jr.truth(case jr.truth(l_place) { True -> jr.JBool(True) False -> l_remove }) { True -> jr.JInt(2) False -> jr.JInt(3) }]), l_targets])
            case jr.truth(case jr.truth(jr.call(l_sources, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(l_targets, "isEmpty_0", []) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_first = jr.call_static("GDAbsorbus", "selected_4", [l_sources, l_picked, l_source_slot, l_place])
            case jr.truth(jr.call(l_first, "isDestroyed_0", [])) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(l_remove) {
            True -> {
            let l_attached = jr.cell(jr.JBool(False))
            jr.for_each_simple(l_targets, fn(l_image) { {
                case jr.truth(case jr.truth(jr.not(jr.call(l_image, "isDestroyed_0", []))) { True -> jr.call(jr.get_field(l_data, "state"), "attached_2", [l_image, l_first]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_image, "setDestroyed_1", [jr.JBool(True)])
                    jr.set(l_attached, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            case jr.truth(jr.get(l_attached)) {
                True -> {
                jr.call(l_first, "setDestroyed_1", [jr.JBool(True)])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.get(l_attached))
            Nil
        }
            False -> Nil
        }
            let l_second = jr.call_static("GDAbsorbus", "selected_4", [l_targets, l_picked, l_target_slot, l_place])
            case jr.truth(case jr.truth(jr.eq(l_second, l_first)) { True -> jr.JBool(True) False -> jr.call(l_second, "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(l_place) {
            True -> {
            let l_scale = jr.as_f(jr.div(jr.get_field(jr.get_field(l_first, "gdObject"), "width"), jr.get_static("GDAbsorbus", "REFERENCE_DIAMETER")))
            jr.set_field(jr.get_field(l_second, "gdObject"), "scaleX", l_scale)
            jr.set_field(jr.get_field(l_second, "gdObject"), "scaleY", l_scale)
            jr.call(l_second, "setScalable_0", [])
            jr.call_static("GDAbsorbus", "center_3", [l_second, jr.call(jr.get_field(l_first, "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_first, "gdObject"), "CenterY_0", [])])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            let l_physics = jr.call(jr.get_field(l_data, "state"), "physics_0", [])
            case jr.truth(jr.not(jr.call(l_physics, "ready_0", []))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_dx = jr.as_d(jr.to_d(jr.sub(jr.call(jr.get_field(l_second, "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_first, "gdObject"), "CenterX_0", []))))
            let l_dy = jr.as_d(jr.to_d(jr.sub(jr.call(jr.get_field(l_second, "gdObject"), "CenterY_0", []), jr.call(jr.get_field(l_first, "gdObject"), "CenterY_0", []))))
            let l_vx = jr.as_d(jr.call(l_physics, "velocity_2", [l_first, jr.JBool(True)]))
            let l_vy = jr.as_d(jr.call(l_physics, "velocity_2", [l_first, jr.JBool(False)]))
            let l_other_x = jr.as_d(jr.call(l_physics, "velocity_2", [l_second, jr.JBool(True)]))
            let l_other_y = jr.as_d(jr.call(l_physics, "velocity_2", [l_second, jr.JBool(False)]))
            case jr.truth(jr.call(l_action, "equals_1", [jr.JStr("Absorbus::AreGoingNearer")])) {
            True -> {
            jr.ret(jr.gt(jr.add(jr.mul(l_dx, jr.sub(l_vx, l_other_x)), jr.mul(l_dy, jr.sub(l_vy, l_other_y))), jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_diameter = jr.as_d(jr.get_field(jr.get_field(l_first, "gdObject"), "width"))
            let l_other = jr.as_d(jr.get_field(jr.get_field(l_second, "gdObject"), "width"))
            let l_reduced = jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.mul(jr.JDouble(2.0), jr.call_static("Math", "hypot_2", [l_dx, l_dy])), l_diameter)]))
            case jr.truth(case jr.truth(jr.ge(l_reduced, l_other)) { True -> jr.JBool(True) False -> jr.le(l_diameter, jr.JDouble(0.0)) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_original = jr.as_d(jr.mul(l_diameter, l_diameter))
            let l_transferred = jr.as_d(jr.sub(jr.mul(l_other, l_other), jr.mul(l_reduced, l_reduced)))
            let l_total = jr.as_d(jr.add(l_original, l_transferred))
            jr.call_static("GDAbsorbus", "resize_3", [l_physics, l_first, jr.to_i(jr.call_static("Math", "round_1", [jr.call_static("Math", "sqrt_1", [l_total])]))])
            jr.call_static("GDAbsorbus", "resize_3", [l_physics, l_second, jr.to_i(jr.call_static("Math", "round_1", [l_reduced]))])
            jr.call(l_physics, "velocity_3", [l_first, jr.div(jr.add(jr.mul(l_vx, l_original), jr.mul(l_other_x, l_transferred)), l_total), jr.div(jr.add(jr.mul(l_vy, l_original), jr.mul(l_other_y, l_transferred)), l_total)])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m5__center(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(l_layer, "setPosition_3", [jr.sub(jr.add(jr.call(l_layer, "getXP_0", []), l_x), jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", [])), jr.sub(jr.add(jr.call(l_layer, "getYP_0", []), l_y), jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", [])), jr.call(l_layer, "getZP_0", [])])
        jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
    jr.JNull
}

fn c1_m6__resize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_physics, l_layer, l_size] = jargs
    let l_size = jr.as_i(l_size)
        let l_any_type = jr.get_field(l_layer, "gdObject")
        let l_x = jr.as_i(jr.call(l_any_type, "CenterX_0", []))
        let l_y = jr.as_i(jr.call(l_any_type, "CenterY_0", []))
        jr.compound(fn() { jr.get_field(l_any_type, "scaleX") }, fn(jv) { jr.mul(jv, jr.div(jr.to_f(l_size), jr.call_static("Math", "max_2", [jr.JInt(1), jr.get_field(l_any_type, "width")]))) }, fn(jv) { jr.set_field(l_any_type, "scaleX", jv) })
        jr.compound(fn() { jr.get_field(l_any_type, "scaleY") }, fn(jv) { jr.mul(jv, jr.div(jr.to_f(l_size), jr.call_static("Math", "max_2", [jr.JInt(1), jr.get_field(l_any_type, "height")]))) }, fn(jv) { jr.set_field(l_any_type, "scaleY", jv) })
        jr.call(l_any_type, "updateSize_2", [l_size, l_size])
        jr.call(l_layer, "updateSize_0", [])
        jr.call(l_layer, "setScalable_0", [])
        jr.call_static("GDAbsorbus", "center_3", [l_layer, l_x, l_y])
        jr.call(l_physics, "resizeCircle_2", [l_layer, l_size])
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDAbsorbus",
        "org.allbinary.game.canvas.GDAbsorbus",
        "Object",
        [],
        False,
        [],
        [#("REFERENCE_DIAMETER", jr.as_f(jr.JFloat(124.0)))],
        [
            jr.Method("selected_4", ["ArrayList", "GDGameLayerArr", "int", "boolean"], True, c1_m3__selected), 
            jr.Method("execute_5", ["GDInstruction", "String", "GDGameLayerArr", "int", "int"], True, c1_m4__execute), 
            jr.Method("center_3", ["GDGameLayer", "int", "int"], True, c1_m5__center), 
            jr.Method("resize_3", ["GDPhysicsWorld", "GDGameLayer", "int"], True, c1_m6__resize), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

