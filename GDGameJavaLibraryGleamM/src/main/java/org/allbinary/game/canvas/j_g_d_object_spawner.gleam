// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDObjectSpawner

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "children", jr.new("ArrayList", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m11__configure(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_period, l_capacity, l_maximum, l_offset_x, l_offset_y, l_unlimited] = jargs
    let l_period = jr.as_d(l_period)
    let l_capacity = jr.as_i(l_capacity)
    let l_maximum = jr.as_i(l_maximum)
    let l_offset_x = jr.as_i(l_offset_x)
    let l_offset_y = jr.as_i(l_offset_y)
        jr.set_field(this, "period", jr.as_d(l_period))
        jr.set_field(this, "capacity", jr.as_i(l_capacity))
        jr.set_field(this, "maximum", jr.as_i(l_maximum))
        jr.set_field(this, "offsetX", jr.as_i(l_offset_x))
        jr.set_field(this, "offsetY", jr.as_i(l_offset_y))
        jr.set_field(this, "unlimited", l_unlimited)
    jr.JNull
}

fn c1_m12__capacity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "capacity"))
}

fn c1_m13__period(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "period"))
}

fn c1_m14__active(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "children"), "size_0", []))
}

fn c1_m15__spawn(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_owner, l_target] = jargs
    jr.method(fn() {
            jr.set_field(this, "spawned", jr.JBool(False))
            let l_now = jr.as_j(jr.call(l_state, "sceneTime_0", []))
            {
            let l_i = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "children"), "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
            let l_child = jr.call(jr.get_field(this, "children"), "get_1", [jr.get(l_i)])
            case jr.truth(case jr.truth(jr.call(l_child, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(l_target, "instances"), "contains_1", [l_child])) }) {
                True -> {
                jr.call(jr.get_field(this, "children"), "remove_1", [jr.get(l_i)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "maximum"), jr.JInt(0))) { True -> jr.ge(jr.call(jr.get_field(this, "children"), "size_0", []), jr.get_field(this, "maximum")) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "full", jr.JBool(True))
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.get_field(this, "full")) { True -> jr.JBool(True) False -> jr.lt(l_now, jr.get_field(this, "last")) }) {
            True -> {
            jr.set_field(this, "last", jr.as_j(l_now))
            jr.set_field(this, "full", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "unlimited"))) { True -> jr.le(jr.get_field(this, "capacity"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> jr.le(jr.to_d(jr.sub(l_now, jr.get_field(this, "last"))), jr.mul(jr.JDouble(1000.0), jr.get_field(this, "period"))) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_child = jr.call(l_target, "create_4", [l_state, jr.add(jr.call(jr.get_field(l_owner, "gdObject"), "BoundingBoxCenterX_0", []), jr.get_field(this, "offsetX")), jr.add(jr.call(jr.get_field(l_owner, "gdObject"), "BoundingBoxCenterY_0", []), jr.get_field(this, "offsetY")), jr.get_field(jr.get_field(l_owner, "gdObject"), "gdLayerName")])
            jr.call(jr.get_field(l_child, "linkedGDGameLayerList"), "add_1", [l_owner])
            jr.call(jr.get_field(l_owner, "linkedGDGameLayerList"), "add_1", [l_child])
            jr.call(jr.get_field(this, "children"), "add_1", [l_child])
            case jr.truth(jr.not(jr.get_field(this, "unlimited"))) {
            True -> {
            jr.incr(fn() { jr.get_field(this, "capacity") }, fn(jv) { jr.set_field(this, "capacity", jv) }, -1, True)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "last", jr.as_j(l_now))
            jr.set_field(this, "spawned", jr.JBool(True))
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
        "GDObjectSpawner",
        "org.allbinary.game.canvas.GDObjectSpawner",
        "Object",
        [],
        False,
        [#("children", jr.JNull), #("maximum", jr.JInt(0)), #("offsetX", jr.JInt(0)), #("offsetY", jr.JInt(0)), #("last", jr.JLong(0)), #("full", jr.JBool(False)), #("unlimited", jr.JBool(False)), #("capacity", jr.JInt(0)), #("period", jr.JDouble(0.0)), #("spawned", jr.JBool(False))],
        [],
        [
            jr.Method("configure_6", ["double", "int", "int", "int", "int", "boolean"], False, c1_m11__configure), 
            jr.Method("capacity_0", [], False, c1_m12__capacity), 
            jr.Method("period_0", [], False, c1_m13__period), 
            jr.Method("active_0", [], False, c1_m14__active), 
            jr.Method("spawn_3", ["GDInstructionState", "GDGameLayer", "GDExtensionObjectList"], False, c1_m15__spawn), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

