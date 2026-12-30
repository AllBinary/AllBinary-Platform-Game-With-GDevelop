// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDTextInputAnimationBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_animation_interface_factory_interface_array] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m3__setanimationarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_array] = jargs
    jr.JNull
}

fn c1_m4__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer] = jargs
    jr.JNull
}

fn c1_m5__itemstatechanged(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_as_item] = jargs
    jr.JNull
}

fn c1_m6__onmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.JNull
}

fn c1_m7__keypressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key_code] = jargs
    let l_key_code = jr.as_i(l_key_code)
    jr.JNull
}

fn c1_m8__setfocus(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_has_focus] = jargs
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDItemAnimationBehavior", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDTextInputAnimationBehavior",
        "org.allbinary.game.layer.form.GDTextInputAnimationBehavior",
        "GDItemAnimationBehavior",
        ["GDGameLayerItemStateListener"],
        False,
        [],
        [],
        [
            jr.Method("init_2", ["GDObject", "AnimationInterfaceFactoryInterfaceArr"], False, c1_m2__init), 
            jr.Method("setAnimationArray_1", ["IndexedAnimationArr"], False, c1_m3__setanimationarray), 
            jr.Method("add_1", ["GDGameLayer"], False, c1_m4__add), 
            jr.Method("itemStateChanged_1", ["GDGameLayer"], False, c1_m5__itemstatechanged), 
            jr.Method("onMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m6__onmotiongestureevent), 
            jr.Method("keyPressed_1", ["int"], False, c1_m7__keypressed), 
            jr.Method("setFocus_1", ["boolean"], False, c1_m8__setfocus), 
            jr.Method("jinit_0", [], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

