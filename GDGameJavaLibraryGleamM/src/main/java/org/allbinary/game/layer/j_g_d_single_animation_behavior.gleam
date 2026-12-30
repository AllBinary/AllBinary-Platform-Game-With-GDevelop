// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDSingleAnimationBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "elapsedTime", jr.as_j(jr.JLong(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDSingleAnimationBehavior", "instance", jr.new("GDSingleAnimationBehavior", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDSingleAnimationBehavior", "instance")
}

fn c1_m4__animate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_init_indexed_animation_interface_array, l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
        jr.try_catch(fn() {
            jr.compound(fn() { jr.get_field(this, "elapsedTime") }, fn(jv) { jr.add(jv, l_time_delta) }, fn(jv) { jr.set_field(this, "elapsedTime", jv) })
            case jr.truth(jr.gt(jr.get_field(this, "elapsedTime"), jr.JLong(200))) {
                True -> {
                jr.set_field(this, "elapsedTime", jr.as_j(jr.sub(jr.get_field(this, "elapsedTime"), jr.JLong(200))))
                jr.call(jr.aget(l_init_indexed_animation_interface_array, jr.get_field(l_gd_object, "animation")), "nextFrame_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_inherited(this, "GDSingleAnimationBehavior", "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("animate"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDAnimationBehaviorBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSingleAnimationBehavior",
        "org.allbinary.game.layer.GDSingleAnimationBehavior",
        "GDAnimationBehaviorBase",
        [],
        False,
        [#("elapsedTime", jr.JLong(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("animate_3", ["GDObject", "IndexedAnimationArr", "long"], False, c1_m4__animate), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

