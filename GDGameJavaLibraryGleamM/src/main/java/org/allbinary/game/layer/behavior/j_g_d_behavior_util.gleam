// Generated Code Do Not Modify
// package org.allbinary.game.layer.behavior
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDBehaviorUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "PATHFINDING_BEHAVIOR_INDEX", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "DRAGGABLE_BEHAVIOR_INDEX", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "PHYSICS2_BEHAVIOR_INDEX", jr.as_i(jr.JInt(2)))
    jr.set_field(this, "TOPDOWNMOVEMENT_BEHAVIOR_INDEX", jr.as_i(jr.add(jr.get_field(this, "PHYSICS2_BEHAVIOR_INDEX"), jr.JInt(1))))
    jr.set_field(this, "SPRITEPROJECTION_BEHAVIOR_INDEX", jr.as_i(jr.add(jr.get_field(this, "TOPDOWNMOVEMENT_BEHAVIOR_INDEX"), jr.JInt(1))))
    jr.set_field(this, "MAX", jr.as_i(jr.add(jr.get_field(this, "SPRITEPROJECTION_BEHAVIOR_INDEX"), jr.JInt(1))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDBehaviorUtil", "instance", jr.new("GDBehaviorUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDBehaviorUtil", "instance")
}

fn c1_m9__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            case jr.truth(jr.eq(l_index, jr.get_field(this, "PATHFINDING_BEHAVIOR_INDEX"))) {
            True -> {
            jr.ret(jr.call_static("PathFindingBehavior", "getInstance_0", []))
            Nil
        }
            False -> case jr.truth(jr.eq(l_index, jr.get_field(this, "DRAGGABLE_BEHAVIOR_INDEX"))) {
            True -> {
            jr.ret(jr.call_static("DraggableBehavior", "getInstance_0", []))
            Nil
        }
            False -> {
            jr.throw(jr.new("RuntimeException", []))
            Nil
        }
        }
        }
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
        "GDBehaviorUtil",
        "org.allbinary.game.layer.behavior.GDBehaviorUtil",
        "Object",
        [],
        False,
        [#("PATHFINDING_BEHAVIOR_INDEX", jr.JInt(0)), #("DRAGGABLE_BEHAVIOR_INDEX", jr.JInt(0)), #("PHYSICS2_BEHAVIOR_INDEX", jr.JInt(0)), #("TOPDOWNMOVEMENT_BEHAVIOR_INDEX", jr.JInt(0)), #("SPRITEPROJECTION_BEHAVIOR_INDEX", jr.JInt(0)), #("MAX", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getInstance_1", ["int"], False, c1_m9__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

