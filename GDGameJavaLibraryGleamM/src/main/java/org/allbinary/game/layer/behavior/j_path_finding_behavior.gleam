// Generated Code Do Not Modify
// package org.allbinary.game.layer.behavior
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PathFindingBehavior", "instance", jr.new("PathFindingBehavior", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PathFindingBehavior", "instance")
}

fn c1_m4__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_list, l_index, l_graphics] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_game_layer = jr.call(l_game_layer_list, "get_1", [l_index])
            let l_gd_object = jr.get_field(l_game_layer, "gdObject")
            case jr.truth(jr.eq(l_gd_object, jr.JNull)) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m5__settarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source_game_layer, l_target_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(l_target_game_layer, "setAllBinaryGameLayerManager_1", [jr.get_field(l_source_game_layer, "allBinaryGameLayerManagerP")])
        let l_path_finding_layer_interface = l_source_game_layer
        jr.call(l_path_finding_layer_interface, "setTarget_1", [l_target_game_layer])
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDBehavior", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingBehavior",
        "org.allbinary.game.layer.behavior.PathFindingBehavior",
        "GDBehavior",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("process_3", ["BasicArrayList", "int", "Graphics"], False, c1_m4__process), 
            jr.Method("setTarget_4", ["GDGameLayer", "GDGameLayer", "int", "int"], False, c1_m5__settarget), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

