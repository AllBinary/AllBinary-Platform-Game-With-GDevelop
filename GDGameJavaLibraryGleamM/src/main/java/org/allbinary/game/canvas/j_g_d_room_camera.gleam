// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDRoomCamera

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "active", jr.new("ArrayList", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "active"), "clear_0", [])
        jr.set_field(this, "changed", jr.JBool(False))
        jr.set_field(this, "moving", jr.JBool(False))
        jr.set_field(this, "zooming", jr.JBool(False))
    jr.JNull
}

fn c1_m8__target(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position, l_start, l_size, l_view, l_margin] = jargs
    let l_position = jr.as_d(l_position)
    let l_start = jr.as_i(l_start)
    let l_size = jr.as_i(l_size)
    let l_view = jr.as_i(l_view)
    let l_margin = jr.as_d(l_margin)
    jr.method(fn() {
            case jr.truth(jr.le(jr.add(jr.to_d(l_size), jr.mul(jr.JDouble(2.0), l_margin)), jr.to_d(l_view))) {
            True -> {
            jr.ret(jr.as_d(jr.add(jr.to_d(l_start), jr.mul(jr.to_d(l_size), jr.JDouble(0.5)))))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call_static("Math", "max_2", [jr.add(jr.sub(jr.to_d(l_start), l_margin), jr.mul(jr.to_d(l_view), jr.JDouble(0.5))), jr.call_static("Math", "min_2", [l_position, jr.sub(jr.add(jr.to_d(jr.add(l_start, l_size)), l_margin), jr.mul(jr.to_d(l_view), jr.JDouble(0.5)))])])))
        jr.JNull
    })
}

fn c1_m9__follow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_rooms, l_trigger, l_camera, l_speed, l_max_zoom, l_min_zoom, l_margin, l_width, l_height] = jargs
    let l_speed = jr.as_d(l_speed)
    let l_max_zoom = jr.as_d(l_max_zoom)
    let l_min_zoom = jr.as_d(l_min_zoom)
    let l_margin = jr.as_d(l_margin)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            jr.set_field(this, "changed", jr.JBool(False))
            jr.set_field(this, "moving", jr.JBool(False))
            jr.set_field(this, "zooming", jr.JBool(False))
            let l_x = jr.as_i(jr.call(l_trigger, "CenterX_0", []))
            let l_y = jr.as_i(jr.call(l_trigger, "CenterY_0", []))
            jr.for_each("", l_rooms, fn(l_layer) { {
            let l_room = jr.get_field(l_layer, "gdObject")
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.lt(l_x, jr.call(l_room, "X_0", [])) }) { True -> jr.JBool(True) False -> jr.ge(l_x, jr.add(jr.call(l_room, "X_0", []), jr.get_field(l_room, "width"))) }) { True -> jr.JBool(True) False -> jr.lt(l_y, jr.call(l_room, "Y_0", [])) }) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.add(jr.call(l_room, "Y_0", []), jr.get_field(l_room, "height"))) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.get_field(this, "active"), "isEmpty_0", [])) {
                True -> {
                jr.set_field(this, "centerX", jr.as_d(jr.add(jr.to_d(jr.call(l_state, "cameraLeft_1", [l_camera])), jr.mul(jr.to_d(l_width), jr.JDouble(0.5)))))
                jr.set_field(this, "centerY", jr.as_d(jr.add(jr.to_d(jr.call(l_state, "cameraTop_1", [l_camera])), jr.mul(jr.to_d(l_height), jr.JDouble(0.5)))))
                Nil
            }
                False -> case jr.truth(jr.ne(jr.call(jr.get_field(this, "active"), "get_1", [jr.JInt(0)]), l_layer)) {
                True -> {
                jr.set_field(this, "changed", jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            }
            jr.call(jr.get_field(this, "active"), "clear_0", [])
            jr.call(jr.get_field(this, "active"), "add_1", [l_layer])
            let l_goal_x = jr.as_d(jr.call_static("GDRoomCamera", "target_5", [l_x, jr.call(l_room, "X_0", []), jr.get_field(l_room, "width"), l_width, l_margin]))
            let l_goal_y = jr.as_d(jr.call_static("GDRoomCamera", "target_5", [l_y, jr.call(l_room, "Y_0", []), jr.get_field(l_room, "height"), l_height, l_margin]))
            let l_fit = jr.as_d(jr.call_static("Math", "min_2", [jr.div(jr.to_d(l_width), jr.add(jr.to_d(jr.get_field(l_room, "width")), jr.mul(jr.JDouble(2.0), l_margin))), jr.div(jr.to_d(l_height), jr.add(jr.to_d(jr.get_field(l_room, "height")), jr.mul(jr.JDouble(2.0), l_margin)))]))
            let l_goal_zoom = jr.as_d(jr.call_static("Math", "max_2", [l_min_zoom, jr.call_static("Math", "min_2", [case jr.truth(jr.gt(l_max_zoom, jr.JDouble(0.0))) { True -> l_max_zoom False -> jr.JInt(1) }, l_fit])]))
            let l_ratio = jr.as_d(case jr.truth(jr.gt(l_speed, jr.JDouble(0.0))) { True -> l_speed False -> jr.JDouble(0.1) })
            let l_zoom = jr.as_d(jr.call(l_state, "cameraZoom_1", [l_camera]))
            let l_next_zoom = jr.as_d(jr.div(jr.call_static("Math", "ceil_1", [jr.mul(jr.add(l_zoom, jr.mul(jr.sub(l_goal_zoom, l_zoom), l_ratio)), jr.JDouble(1000.0))]), jr.JDouble(1000.0)))
            let l_next_x = jr.as_d(jr.div(jr.call_static("Math", "ceil_1", [jr.mul(jr.add(jr.get_field(this, "centerX"), jr.mul(jr.sub(l_goal_x, jr.get_field(this, "centerX")), l_ratio)), jr.JDouble(100.0))]), jr.JDouble(100.0)))
            let l_next_y = jr.as_d(jr.div(jr.call_static("Math", "ceil_1", [jr.mul(jr.add(jr.get_field(this, "centerY"), jr.mul(jr.sub(l_goal_y, jr.get_field(this, "centerY")), l_ratio)), jr.JDouble(100.0))]), jr.JDouble(100.0)))
            jr.set_field(this, "moving", case jr.truth(jr.ne(l_next_x, jr.get_field(this, "centerX"))) { True -> jr.JBool(True) False -> jr.ne(l_next_y, jr.get_field(this, "centerY")) })
            jr.set_field(this, "zooming", jr.ne(l_next_zoom, l_zoom))
            jr.set_field(this, "centerX", jr.as_d(l_next_x))
            jr.set_field(this, "centerY", jr.as_d(l_next_y))
            jr.call(l_state, "easeView_5", [l_camera, jr.sub(l_next_x, jr.mul(jr.to_d(l_width), jr.JDouble(0.5))), jr.sub(l_next_y, jr.mul(jr.to_d(l_height), jr.JDouble(0.5))), l_next_zoom, jr.JInt(1)])
            jr.ret(jr.JNull)
            Nil
        } })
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
        "GDRoomCamera",
        "org.allbinary.game.canvas.GDRoomCamera",
        "Object",
        [],
        False,
        [#("active", jr.JNull), #("centerX", jr.JDouble(0.0)), #("centerY", jr.JDouble(0.0)), #("changed", jr.JBool(False)), #("moving", jr.JBool(False)), #("zooming", jr.JBool(False))],
        [],
        [
            jr.Method("reset_0", [], False, c1_m7__reset), 
            jr.Method("target_5", ["double", "int", "int", "int", "double"], True, c1_m8__target), 
            jr.Method("follow_10", ["GDInstructionState", "ArrayList", "GDObject", "String", "double", "double", "double", "double", "int", "int"], False, c1_m9__follow), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

