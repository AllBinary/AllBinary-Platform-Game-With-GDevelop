// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDSliderAnimationBehavior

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

fn c1_m4__setvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.JNull
}

fn c1_m5__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer] = jargs
    jr.JNull
}

fn c1_m6__itemstatechanged(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_as_item] = jargs
    jr.JNull
}

fn c1_m7__value(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDItemAnimationBehavior", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSliderAnimationBehavior",
        "org.allbinary.game.layer.form.GDSliderAnimationBehavior",
        "GDItemAnimationBehavior",
        ["GDGameLayerItemStateListener"],
        False,
        [],
        [],
        [
            jr.Method("init_2", ["GDObject", "AnimationInterfaceFactoryInterfaceArr"], False, c1_m2__init), 
            jr.Method("setAnimationArray_1", ["IndexedAnimationArr"], False, c1_m3__setanimationarray), 
            jr.Method("setValue_1", ["int"], False, c1_m4__setvalue), 
            jr.Method("add_1", ["GDGameLayer"], False, c1_m5__add), 
            jr.Method("itemStateChanged_1", ["GDGameLayer"], False, c1_m6__itemstatechanged), 
            jr.Method("Value_0", [], False, c1_m7__value), 
            jr.Method("jinit_0", [], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

