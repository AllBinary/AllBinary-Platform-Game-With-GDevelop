// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDTwodBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_rotation_animation] = jargs
    jr.JNull
}

fn c1_m5__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_gd_object] = jargs
        jr.set_field(this, "rotationRemainder", jr.as_f(jr.JFloat(0.0)))
        jr.call(jr.get_field(this, "animationBehavior"), "set_2", [l_game_layer, l_gd_object])
    jr.JNull
}

fn c1_m6__updaterotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
        let l_gd_object = jr.get_field(l_game_layer, "gdObject")
        let l_new_portion = jr.as_f(jr.div(jr.mul(jr.get_field(l_gd_object, "rotationP"), jr.to_f(l_time_delta)), jr.JFloat(1000.0)))
        jr.set_field(this, "rotationRemainder", jr.as_f(jr.add(jr.get_field(this, "rotationRemainder"), l_new_portion)))
        let l_angle_adjustment = jr.as_s(jr.to_s(jr.get_field(this, "rotationRemainder")))
        case jr.truth(jr.ne(jr.to_i(l_angle_adjustment), jr.JInt(0))) {
            True -> {
            let l_adjusted_angle2 = jr.cell(jr.as_i(jr.add(jr.get_field(l_gd_object, "angleP"), l_angle_adjustment)))
            jr.while_simple(fn() { jr.gt(jr.get(l_adjusted_angle2), jr.JInt(359)) }, fn() {
                jr.compound(fn() { jr.get(l_adjusted_angle2) }, fn(jv) { jr.sub(jv, jr.JInt(360)) }, fn(jv) { jr.set(l_adjusted_angle2, jv) })
                Nil
            })
            jr.while_simple(fn() { jr.lt(jr.get(l_adjusted_angle2), jr.JInt(0)) }, fn() {
                jr.compound(fn() { jr.get(l_adjusted_angle2) }, fn(jv) { jr.add(jv, jr.JInt(360)) }, fn(jv) { jr.set(l_adjusted_angle2, jv) })
                Nil
            })
            jr.call(l_gd_object, "setAngle_1", [jr.to_s(jr.get(l_adjusted_angle2))])
            jr.set_field(l_gd_object, "angleP", jr.as_s(jr.to_s(jr.get(l_adjusted_angle2))))
            jr.call(jr.call(this, "getAnimationBehavior_0", []), "setRotation_2", [l_game_layer, l_angle_adjustment])
            jr.compound(fn() { jr.get_field(this, "rotationRemainder") }, fn(jv) { jr.sub(jv, jr.to_f(l_angle_adjustment)) }, fn(jv) { jr.set_field(this, "rotationRemainder", jv) })
            Nil
        }
            False -> {
            Nil
        }
        }
    jr.JNull
}

fn c1_m7__getanimationbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "animationBehavior")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_behavior] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "animationBehavior", l_animation_behavior)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDTwodBehavior",
        "org.allbinary.game.layer.GDTwodBehavior",
        "Object",
        [],
        False,
        [#("animationBehavior", jr.JNull), #("rotationRemainder", jr.JFloat(0.0))],
        [],
        [
            jr.Method("process_2", ["GDObject", "RotationAnimation"], False, c1_m4__process), 
            jr.Method("reset_2", ["GDGameLayer", "GDObject"], False, c1_m5__reset), 
            jr.Method("updateRotation_2", ["GDGameLayer", "long"], False, c1_m6__updaterotation), 
            jr.Method("getAnimationBehavior_0", [], False, c1_m7__getanimationbehavior), 
            jr.Method("jinit_1", ["GDAnimationBehaviorBase"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

