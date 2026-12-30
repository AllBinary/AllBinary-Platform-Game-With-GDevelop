// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDPanelControls

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "values", jr.new("WeakHashMap", []))
    jr.set_field(this, "pending", jr.new("WeakHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_sliders, l_min, l_max, l_step, l_initial] = jargs
    let l_min = jr.as_d(l_min)
    let l_max = jr.as_d(l_max)
    let l_step = jr.as_d(l_step)
    let l_initial = jr.as_d(l_initial)
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_sliders, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_slider = jr.call(l_sliders, "get_1", [jr.get(l_i)])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "values"), "containsKey_1", [l_slider]))) {
                True -> {
                let l_range = jr.new("GDPanelControls$Range", [l_min, l_max, l_step])
                jr.call(jr.get_field(this, "values"), "put_2", [l_slider, l_range])
                jr.call(l_range, "assign_2", [l_slider, case jr.truth(jr.call(jr.get_field(this, "pending"), "containsKey_1", [l_slider])) { True -> jr.call(jr.get_field(this, "pending"), "remove_1", [l_slider]) False -> l_initial }])
                Nil
            }
                False -> Nil
            }
            let l_range = jr.call(jr.get_field(this, "values"), "get_1", [l_slider])
            case jr.truth(jr.not(jr.call(l_state, "enabled_2", [l_slider, jr.JStr("PanelSpriteSlider")]))) {
                True -> {
                case jr.truth(jr.ne(jr.call(l_slider, "Value_0", []), jr.get_field(l_range, "percent"))) {
                    True -> {
                    jr.call(l_slider, "setValue_1", [jr.get_field(l_range, "percent")])
                    Nil
                }
                    False -> Nil
                }
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(l_state, "pressing_1", [l_slider])) {
                True -> {
                let l_x = jr.as_i(jr.call(l_state, "pressingX_1", [l_slider]))
                let l_width = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.sub(jr.call(l_slider, "getX2_0", []), jr.call(l_slider, "getXP_0", []))]))
                jr.call(l_range, "assign_2", [l_slider, jr.add(l_min, jr.div(jr.mul(jr.sub(l_max, l_min), jr.sub(l_x, jr.call(l_slider, "getXP_0", []))), l_width))])
                Nil
            }
                False -> case jr.truth(jr.ne(jr.call(l_slider, "Value_0", []), jr.get_field(l_range, "percent"))) {
                True -> {
                jr.call(l_range, "assign_2", [l_slider, jr.add(l_min, jr.div(jr.mul(jr.sub(l_max, l_min), jr.to_d(jr.call(l_slider, "Value_0", []))), jr.JDouble(100.0)))])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m5__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    let l_value = jr.as_d(l_value)
        case jr.truth(jr.call(jr.get_field(this, "values"), "containsKey_1", [l_layer])) {
            True -> {
            jr.call(jr.call(jr.get_field(this, "values"), "get_1", [l_layer]), "assign_2", [l_layer, l_value])
            Nil
        }
            False -> {
            jr.call(jr.get_field(this, "pending"), "put_2", [l_layer, l_value])
            Nil
        }
        }
    jr.JNull
}

fn c1_m6__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(case jr.truth(jr.call(jr.get_field(this, "values"), "containsKey_1", [l_layer])) { True -> jr.get_field(jr.call(jr.get_field(this, "values"), "get_1", [l_layer]), "value") False -> jr.call(l_layer, "Value_0", []) })
}

fn c1_m7__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "values"), "clear_0", [])
        jr.call(jr.get_field(this, "pending"), "clear_0", [])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPanelControls",
        "org.allbinary.game.canvas.GDPanelControls",
        "Object",
        [],
        False,
        [#("values", jr.JNull), #("pending", jr.JNull)],
        [],
        [
            jr.Method("update_6", ["GDInstructionState", "BasicArrayList", "double", "double", "double", "double"], False, c1_m4__update), 
            jr.Method("set_2", ["GDGameLayer", "double"], False, c1_m5__set), 
            jr.Method("get_1", ["GDGameLayer"], False, c1_m6__get), 
            jr.Method("reset_0", [], False, c1_m7__reset), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDPanelControls$Range

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m7__assign(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_input] = jargs
    let l_input = jr.as_d(l_input)
            let l_normalized = jr.as_d(case jr.truth(jr.gt(jr.get_field(this, "step"), jr.JDouble(0.0))) { True -> jr.add(jr.get_field(this, "min"), jr.mul(jr.call_static("Math", "round_1", [jr.div(jr.sub(l_input, jr.get_field(this, "min")), jr.get_field(this, "step"))]), jr.get_field(this, "step"))) False -> l_input })
            jr.set_field(this, "value", jr.as_d(jr.call_static("Math", "max_2", [jr.get_field(this, "min"), jr.call_static("Math", "min_2", [jr.get_field(this, "max"), l_normalized])])))
            jr.set_field(this, "percent", jr.as_i(case jr.truth(jr.gt(jr.get_field(this, "max"), jr.get_field(this, "min"))) { True -> jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.sub(jr.get_field(this, "value"), jr.get_field(this, "min")), jr.JDouble(100.0)), jr.sub(jr.get_field(this, "max"), jr.get_field(this, "min")))])) False -> jr.JInt(0) }))
            jr.call(l_layer, "setValue_1", [jr.get_field(this, "percent")])
    jr.JNull
}

fn c2_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_min, l_max, l_step] = jargs
    let l_min = jr.as_d(l_min)
    let l_max = jr.as_d(l_max)
    let l_step = jr.as_d(l_step)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "min", jr.as_d(l_min))
            jr.set_field(this, "max", jr.as_d(l_max))
            jr.set_field(this, "step", jr.as_d(l_step))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDPanelControls$Range",
        "org.allbinary.game.canvas.GDPanelControls$Range",
        "Object",
        [],
        False,
        [#("min", jr.JDouble(0.0)), #("max", jr.JDouble(0.0)), #("step", jr.JDouble(0.0)), #("value", jr.JDouble(0.0)), #("percent", jr.JInt(0))],
        [],
        [
            jr.Method("assign_2", ["GDGameLayer", "double"], False, c2_m7__assign), 
            jr.Method("jinit_3", ["double", "double", "double"], False, c2_jinit6)],
        c2_jfields,
        c2_jclinit,
    )
}

