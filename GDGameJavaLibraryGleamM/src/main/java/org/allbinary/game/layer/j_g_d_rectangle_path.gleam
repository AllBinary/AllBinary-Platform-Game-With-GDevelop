// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDRectanglePath

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "easing", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDRectanglePath", "EMPTY", jr.new("GDRectanglePath", []))
    jr.JNull
}

fn c1_m15__duration(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.mul(jr.JDouble(2.0), jr.add(jr.get_field(this, "horizontal"), jr.get_field(this, "vertical"))))
}

fn c1_m16__nearestcorner(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        let l_right_side = jr.lt(jr.call_static("Math", "abs_1", [jr.sub(jr.get_field(this, "right"), l_x)]), jr.call_static("Math", "abs_1", [jr.sub(jr.get_field(this, "left"), l_x)]))
        let l_bottom_side = jr.lt(jr.call_static("Math", "abs_1", [jr.sub(jr.get_field(this, "bottom"), l_y)]), jr.call_static("Math", "abs_1", [jr.sub(jr.get_field(this, "top"), l_y)]))
        case jr.truth(l_bottom_side) {
            True -> {
            jr.call(this, "corner_1", [case jr.truth(l_right_side) { True -> jr.JStr("Bottom-right corner") False -> jr.JStr("Bottom-left corner") }])
            Nil
        }
            False -> {
            jr.call(this, "corner_1", [case jr.truth(l_right_side) { True -> jr.JStr("Top-right corner") False -> jr.JStr("Top-left corner") }])
            Nil
        }
        }
    jr.JNull
}

fn c1_m17__corner(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_corner] = jargs
        {
        jr.switch(l_corner, [
        #(False, [jr.JStr("Top-right corner")], fn() {
                jr.set_field(this, "progress", jr.as_d(jr.div(jr.get_field(this, "horizontal"), jr.call(this, "duration_0", []))))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Bottom-right corner")], fn() {
                jr.set_field(this, "progress", jr.as_d(jr.JDouble(0.5)))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Bottom-left corner")], fn() {
                jr.set_field(this, "progress", jr.as_d(jr.add(jr.JDouble(0.5), jr.div(jr.get_field(this, "horizontal"), jr.call(this, "duration_0", [])))))
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.set_field(this, "progress", jr.as_d(jr.JDouble(0.0)))
            Nil
        })])
        Nil
        }
    jr.JNull
}

fn c1_m18__edge(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_t = jr.as_d(jr.mul(jr.get_field(this, "progress"), jr.call(this, "duration_0", [])))
            case jr.truth(jr.lt(l_t, jr.get_field(this, "horizontal"))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(l_t, jr.add(jr.get_field(this, "horizontal"), jr.get_field(this, "vertical")))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(1)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(l_t, jr.add(jr.mul(jr.JDouble(2.0), jr.get_field(this, "horizontal")), jr.get_field(this, "vertical")))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(2)))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.JInt(3)))
        jr.JNull
    })
}

fn c1_m19__matches(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_condition] = jargs
    jr.method(fn() {
            let l_edge = jr.as_i(jr.call(this, "edge_0", []))
            let l_moving = jr.as_i(jr.rem(jr.add(l_edge, case jr.truth(jr.get_field(this, "clockwise")) { True -> jr.JInt(0) False -> jr.JInt(2) }), jr.JInt(4)))
            {
        jr.switch(l_condition, [
        #(False, [jr.JStr("IsMovingClockwise")], fn() {
                jr.ret(jr.get_field(this, "clockwise"))
            Nil
        }),
        #(False, [jr.JStr("IsMovingRight")], fn() {
                jr.ret(jr.eq(l_moving, jr.JInt(0)))
            Nil
        }),
        #(False, [jr.JStr("IsMovingDown")], fn() {
                jr.ret(jr.eq(l_moving, jr.JInt(1)))
            Nil
        }),
        #(False, [jr.JStr("IsMovingLeft")], fn() {
                jr.ret(jr.eq(l_moving, jr.JInt(2)))
            Nil
        }),
        #(False, [jr.JStr("IsMovingUp")], fn() {
                jr.ret(jr.eq(l_moving, jr.JInt(3)))
            Nil
        }),
        #(False, [jr.JStr("IsOnTop")], fn() {
                jr.ret(jr.eq(l_edge, jr.JInt(0)))
            Nil
        }),
        #(False, [jr.JStr("IsOnRight")], fn() {
                jr.ret(jr.eq(l_edge, jr.JInt(1)))
            Nil
        }),
        #(False, [jr.JStr("IsOnBottom")], fn() {
                jr.ret(jr.eq(l_edge, jr.JInt(2)))
            Nil
        }),
        #(False, [jr.JStr("IsOnLeft")], fn() {
                jr.ret(jr.eq(l_edge, jr.JInt(3)))
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalArgumentException", [l_condition]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m20__value(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_property] = jargs
    jr.method(fn() {
            {
        jr.switch(l_property, [
        #(False, [jr.JStr("HorizontalEdgeDuration")], fn() {
                jr.ret(jr.as_d(jr.get_field(this, "horizontal")))
            Nil
        }),
        #(False, [jr.JStr("VerticalEdgeDuration")], fn() {
                jr.ret(jr.as_d(jr.get_field(this, "vertical")))
            Nil
        }),
        #(False, [jr.JStr("Left")], fn() {
                jr.ret(jr.as_d(jr.get_field(this, "left")))
            Nil
        }),
        #(False, [jr.JStr("Right")], fn() {
                jr.ret(jr.as_d(jr.get_field(this, "right")))
            Nil
        }),
        #(False, [jr.JStr("Top")], fn() {
                jr.ret(jr.as_d(jr.get_field(this, "top")))
            Nil
        }),
        #(False, [jr.JStr("Bottom")], fn() {
                jr.ret(jr.as_d(jr.get_field(this, "bottom")))
            Nil
        }),
        #(False, [jr.JStr("Width")], fn() {
                jr.ret(jr.as_d(jr.sub(jr.get_field(this, "right"), jr.get_field(this, "left"))))
            Nil
        }),
        #(False, [jr.JStr("Height")], fn() {
                jr.ret(jr.as_d(jr.sub(jr.get_field(this, "bottom"), jr.get_field(this, "top"))))
            Nil
        }),
        #(False, [jr.JStr("LoopDuration")], fn() {
                jr.ret(jr.as_d(jr.call(this, "duration_0", [])))
            Nil
        }),
        #(False, [jr.JStr("CurrentTime")], fn() {
                jr.ret(jr.as_d(jr.mul(jr.get_field(this, "progress"), jr.call(this, "duration_0", []))))
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalArgumentException", [l_property]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m21__toggle(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "clockwise", jr.not(jr.get_field(this, "clockwise")))
    jr.JNull
}

fn c1_m22__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_property, l_value] = jargs
    let l_value = jr.as_d(l_value)
        {
        jr.switch(l_property, [
        #(False, [jr.JStr("SetLeft")], fn() {
                jr.set_field(this, "left", jr.as_d(l_value))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetRight")], fn() {
                jr.set_field(this, "right", jr.as_d(l_value))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetTop")], fn() {
                jr.set_field(this, "top", jr.as_d(l_value))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetBottom")], fn() {
                jr.set_field(this, "bottom", jr.as_d(l_value))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetHorizontalEdgeDuration")], fn() {
                jr.set_field(this, "horizontal", jr.as_d(jr.call_static("Math", "max_2", [jr.JDouble(0.001), l_value])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetVerticalEdgeDuration")], fn() {
                jr.set_field(this, "vertical", jr.as_d(jr.call_static("Math", "max_2", [jr.JDouble(0.001), l_value])))
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalArgumentException", [l_property]))
            Nil
        })])
        Nil
        }
    jr.JNull
}

fn c1_m23__ease(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_t] = jargs
    let l_t = jr.as_d(l_t)
    jr.method(fn() {
            case jr.truth(jr.call(jr.JStr("easeInOutSine"), "equals_1", [jr.get_field(this, "easing")])) {
            True -> {
            jr.ret(jr.as_d(jr.mul(jr.sub(jr.JDouble(1.0), jr.call_static("Math", "cos_1", [jr.mul(jr.get_static("Math", "PI"), l_t)])), jr.JDouble(0.5))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("easeInOutBack"), "equals_1", [jr.get_field(this, "easing")])) {
            True -> {
            let l_s = jr.as_d(jr.mul(jr.JDouble(1.70158), jr.JDouble(1.525)))
            let l_x = jr.as_d(case jr.truth(jr.lt(l_t, jr.JDouble(0.5))) { True -> jr.mul(jr.JDouble(2.0), l_t) False -> jr.sub(jr.mul(jr.JDouble(2.0), l_t), jr.JDouble(2.0)) })
            jr.ret(jr.as_d(case jr.truth(jr.lt(l_t, jr.JDouble(0.5))) { True -> jr.div(jr.mul(jr.mul(l_x, l_x), jr.sub(jr.mul(jr.add(l_s, jr.JDouble(1.0)), l_x), l_s)), jr.JDouble(2.0)) False -> jr.div(jr.add(jr.mul(jr.mul(l_x, l_x), jr.add(jr.mul(jr.add(l_s, jr.JDouble(1.0)), l_x), l_s)), jr.JDouble(2.0)), jr.JDouble(2.0)) }))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("easeInOutQuad"), "equals_1", [jr.get_field(this, "easing")])) {
            True -> {
            jr.ret(jr.as_d(case jr.truth(jr.lt(l_t, jr.JDouble(0.5))) { True -> jr.mul(jr.mul(jr.JDouble(2.0), l_t), l_t) False -> jr.sub(jr.JDouble(1.0), jr.mul(jr.mul(jr.JDouble(2.0), jr.sub(jr.JDouble(1.0), l_t)), jr.sub(jr.JDouble(1.0), l_t))) }))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(l_t))
        jr.JNull
    })
}

fn c1_m24__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_millis] = jargs
    let l_millis = jr.as_j(l_millis)
    jr.method(fn() {
            case jr.truth(jr.eq(this, jr.get_static("GDRectanglePath", "EMPTY"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_dx = jr.as_i(jr.sub(jr.call(l_layer, "getXP_0", []), jr.get_field(this, "previousX")))
            let l_dy = jr.as_i(jr.sub(jr.call(l_layer, "getYP_0", []), jr.get_field(this, "previousY")))
            jr.compound(fn() { jr.get_field(this, "left") }, fn(jv) { jr.add(jv, jr.to_d(l_dx)) }, fn(jv) { jr.set_field(this, "left", jv) })
            jr.compound(fn() { jr.get_field(this, "right") }, fn(jv) { jr.add(jv, jr.to_d(l_dx)) }, fn(jv) { jr.set_field(this, "right", jv) })
            jr.compound(fn() { jr.get_field(this, "top") }, fn(jv) { jr.add(jv, jr.to_d(l_dy)) }, fn(jv) { jr.set_field(this, "top", jv) })
            jr.compound(fn() { jr.get_field(this, "bottom") }, fn(jv) { jr.add(jv, jr.to_d(l_dy)) }, fn(jv) { jr.set_field(this, "bottom", jv) })
            let l_time = jr.as_d(jr.mul(jr.call(this, "duration_0", []), jr.get_field(this, "progress")))
            let l_edge = jr.as_i(jr.call(this, "edge_0", []))
            let l_x = jr.cell(jr.as_d(jr.get_field(this, "left")))
            let l_y = jr.cell(jr.as_d(jr.get_field(this, "top")))
            let l_width = jr.as_d(jr.sub(jr.get_field(this, "right"), jr.get_field(this, "left")))
            let l_height = jr.as_d(jr.sub(jr.get_field(this, "bottom"), jr.get_field(this, "top")))
            {
        jr.switch(l_edge, [
        #(False, [jr.JInt(0)], fn() {
                jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, jr.mul(l_width, jr.call(this, "ease_1", [jr.div(l_time, jr.get_field(this, "horizontal"))]))) }, fn(jv) { jr.set(l_x, jv) })
                jr.brk("")
            Nil
        }),
        #(False, [jr.JInt(1)], fn() {
                jr.set(l_x, jr.as_d(jr.get_field(this, "right")))
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.mul(l_height, jr.call(this, "ease_1", [jr.div(jr.sub(l_time, jr.get_field(this, "horizontal")), jr.get_field(this, "vertical"))]))) }, fn(jv) { jr.set(l_y, jv) })
                jr.brk("")
            Nil
        }),
        #(False, [jr.JInt(2)], fn() {
                jr.set(l_y, jr.as_d(jr.get_field(this, "bottom")))
                jr.set(l_x, jr.as_d(jr.sub(jr.get_field(this, "right"), jr.mul(l_width, jr.call(this, "ease_1", [jr.div(jr.sub(jr.sub(l_time, jr.get_field(this, "horizontal")), jr.get_field(this, "vertical")), jr.get_field(this, "horizontal"))])))))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JInt(3)], fn() {
                jr.set(l_y, jr.as_d(jr.sub(jr.get_field(this, "bottom"), jr.mul(l_height, jr.call(this, "ease_1", [jr.div(jr.sub(jr.sub(l_time, jr.mul(jr.JDouble(2.0), jr.get_field(this, "horizontal"))), jr.get_field(this, "vertical")), jr.get_field(this, "vertical"))])))))
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalStateException", []))
            Nil
        })])
        Nil
        }
            jr.set_field(this, "previousX", jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get(l_x)]))))
            jr.set_field(this, "previousY", jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get(l_y)]))))
            jr.call(jr.get_field(l_layer, "gdObject"), "setX_1", [jr.get_field(this, "previousX")])
            jr.call(jr.get_field(l_layer, "gdObject"), "setY_1", [jr.get_field(this, "previousY")])
            jr.call(l_layer, "updatePosition_0", [])
            jr.compound(fn() { jr.get_field(this, "progress") }, fn(jv) { jr.add(jv, jr.div(jr.to_d(jr.mul(jr.to_j(case jr.truth(jr.get_field(this, "clockwise")) { True -> jr.JInt(1) False -> jr.JInt(-1) }), l_millis)), jr.mul(jr.JDouble(1000.0), jr.call(this, "duration_0", [])))) }, fn(jv) { jr.set_field(this, "progress", jv) })
            jr.compound(fn() { jr.get_field(this, "progress") }, fn(jv) { jr.sub(jv, jr.call_static("Math", "floor_1", [jr.get_field(this, "progress")])) }, fn(jv) { jr.set_field(this, "progress", jv) })
        jr.JNull
    })
}

fn c1_jinit13(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_jinit14(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_width, l_height, l_horizontal, l_vertical, l_clockwise, l_corner, l_easing] = jargs
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
    let l_horizontal = jr.as_d(l_horizontal)
    let l_vertical = jr.as_d(l_vertical)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "previousX", jr.as_i(jr.call(l_layer, "getXP_0", [])))
        jr.set_field(this, "previousY", jr.as_i(jr.call(l_layer, "getYP_0", [])))
        jr.set_field(this, "left", jr.as_d(jr.sub(jr.get_field(this, "previousX"), case jr.truth(jr.call(l_corner, "contains_1", [jr.JStr("right")])) { True -> l_width False -> jr.JInt(0) })))
        jr.set_field(this, "top", jr.as_d(jr.sub(jr.get_field(this, "previousY"), case jr.truth(jr.call(l_corner, "startsWith_1", [jr.JStr("Bottom")])) { True -> l_height False -> jr.JInt(0) })))
        jr.set_field(this, "right", jr.as_d(jr.add(jr.get_field(this, "left"), l_width)))
        jr.set_field(this, "bottom", jr.as_d(jr.add(jr.get_field(this, "top"), l_height)))
        jr.set_field(this, "horizontal", jr.as_d(jr.call_static("Math", "max_2", [jr.JDouble(0.001), l_horizontal])))
        jr.set_field(this, "vertical", jr.as_d(jr.call_static("Math", "max_2", [jr.JDouble(0.001), l_vertical])))
        jr.set_field(this, "clockwise", l_clockwise)
        jr.set_field(this, "easing", l_easing)
        jr.call(this, "corner_1", [l_corner])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDRectanglePath",
        "org.allbinary.game.layer.GDRectanglePath",
        "Object",
        [],
        False,
        [#("left", jr.JDouble(0.0)), #("right", jr.JDouble(0.0)), #("top", jr.JDouble(0.0)), #("bottom", jr.JDouble(0.0)), #("horizontal", jr.JDouble(0.0)), #("vertical", jr.JDouble(0.0)), #("progress", jr.JDouble(0.0)), #("easing", jr.JNull), #("previousX", jr.JInt(0)), #("previousY", jr.JInt(0)), #("clockwise", jr.JBool(False))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("duration_0", [], False, c1_m15__duration), 
            jr.Method("nearestCorner_2", ["double", "double"], False, c1_m16__nearestcorner), 
            jr.Method("corner_1", ["String"], False, c1_m17__corner), 
            jr.Method("edge_0", [], False, c1_m18__edge), 
            jr.Method("matches_1", ["String"], False, c1_m19__matches), 
            jr.Method("value_1", ["String"], False, c1_m20__value), 
            jr.Method("toggle_0", [], False, c1_m21__toggle), 
            jr.Method("set_2", ["String", "double"], False, c1_m22__set), 
            jr.Method("ease_1", ["double"], False, c1_m23__ease), 
            jr.Method("step_2", ["GDGameLayer", "long"], False, c1_m24__step), 
            jr.Method("jinit_0", [], False, c1_jinit13), 
            jr.Method("jinit_8", ["GDGameLayer", "double", "double", "double", "double", "boolean", "String", "String"], False, c1_jinit14)],
        c1_jfields,
        c1_jclinit,
    )
}

