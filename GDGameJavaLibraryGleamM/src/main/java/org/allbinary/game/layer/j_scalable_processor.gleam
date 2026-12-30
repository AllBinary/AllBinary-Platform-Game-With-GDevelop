// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ScalableProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ScalableProcessor", "instance", jr.new("ScalableProcessor", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ScalableProcessor", "instance")
}

fn c1_m3__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_init_indexed_animation_interface] = jargs
        let l_gd_object = jr.get_field(l_game_layer, "gdObject")
        jr.call(l_init_indexed_animation_interface, "setScale_2", [jr.get_field(l_gd_object, "scaleX"), jr.get_field(l_gd_object, "scaleY")])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ScalableBaseProcessor", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ScalableProcessor",
        "org.allbinary.game.layer.ScalableProcessor",
        "ScalableBaseProcessor",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("process_2", ["GDGameLayer", "IndexedAnimation"], False, c1_m3__process), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

