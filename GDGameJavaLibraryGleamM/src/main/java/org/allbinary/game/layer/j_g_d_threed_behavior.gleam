// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDThreedBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_gd_object] = jargs
        jr.call_super("GDTwodBehavior", this, "reset_2", [l_game_layer, l_gd_object])
        jr.set_field(this, "rotationRemainderZ", jr.as_f(jr.JFloat(0.0)))
    jr.JNull
}

fn c1_m5__updaterotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
        jr.call_super("GDTwodBehavior", this, "updateRotation_2", [l_game_layer, l_time_delta])
        let l_gd_object = jr.get_field(l_game_layer, "gdObject")
        let l_new_portion = jr.as_f(jr.div(jr.mul(jr.get_field(l_gd_object, "rotationZP"), jr.to_f(l_time_delta)), jr.JFloat(1000.0)))
        jr.set_field(this, "rotationRemainderZ", jr.as_f(jr.add(jr.get_field(this, "rotationRemainderZ"), l_new_portion)))
        let l_angle_adjustment = jr.as_s(jr.to_s(jr.get_field(this, "rotationRemainderZ")))
        case jr.truth(jr.ne(jr.to_i(l_angle_adjustment), jr.JInt(0))) {
            True -> {
            jr.set_field(l_gd_object, "angleP", jr.as_s(jr.to_s(jr.add(jr.get_field(l_gd_object, "angleP"), l_angle_adjustment))))
            jr.call(this, "setRotationZ_2", [l_gd_object, l_angle_adjustment])
            jr.compound(fn() { jr.get_field(this, "rotationRemainderZ") }, fn(jv) { jr.sub(jv, jr.to_f(l_angle_adjustment)) }, fn(jv) { jr.set_field(this, "rotationRemainderZ", jv) })
            Nil
        }
            False -> {
            Nil
        }
        }
    jr.JNull
}

fn c1_m6__setrotationz(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_angle_adjustment] = jargs
    let l_angle_adjustment = jr.as_s(l_angle_adjustment)
        let l_rotation_animation = jr.aget(jr.get_field(this, "rotationAnimationInterfaceArray"), jr.get_field(l_gd_object, "animation"))
        case jr.truth(jr.gt(jr.to_i(l_angle_adjustment), jr.JInt(0))) {
            True -> {
            let l_value = jr.cell(jr.as_s(l_angle_adjustment))
            jr.while_simple(fn() { jr.gt(jr.to_i(jr.get(l_value)), jr.JInt(0)) }, fn() {
                jr.call(l_rotation_animation, "nextRotationZ_0", [])
                jr.incr(fn() { jr.get(l_value) }, fn(jv) { jr.set(l_value, jv) }, -1, True)
                Nil
            })
            Nil
        }
            False -> {
            let l_value = jr.cell(jr.as_s(l_angle_adjustment))
            jr.while_simple(fn() { jr.lt(jr.to_i(jr.get(l_value)), jr.JInt(0)) }, fn() {
                jr.call(l_rotation_animation, "previousRotationZ_0", [])
                jr.incr(fn() { jr.get(l_value) }, fn(jv) { jr.set(l_value, jv) }, 1, True)
                Nil
            })
            Nil
        }
        }
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_behavior, l_rotation_animation_interface_array] = jargs
        jr.super_init("GDTwodBehavior", this, [l_animation_behavior])
        c1_jfields(this)
        jr.set_field(this, "rotationAnimationInterfaceArray", l_rotation_animation_interface_array)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDThreedBehavior",
        "org.allbinary.game.layer.GDThreedBehavior",
        "GDTwodBehavior",
        [],
        False,
        [#("rotationAnimationInterfaceArray", jr.JNull), #("rotationRemainderZ", jr.JFloat(0.0))],
        [],
        [
            jr.Method("reset_2", ["GDGameLayer", "GDObject"], False, c1_m4__reset), 
            jr.Method("updateRotation_2", ["GDGameLayer", "long"], False, c1_m5__updaterotation), 
            jr.Method("setRotationZ_2", ["GDObject", "short"], False, c1_m6__setrotationz), 
            jr.Method("jinit_2", ["GDAnimationBehaviorBase", "RotationAnimationArr"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

