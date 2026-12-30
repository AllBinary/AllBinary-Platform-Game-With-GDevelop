// Generated Code Do Not Modify
// package org.allbinary.game.layer.behavior
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class DestroyOutsideBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_list, l_index, l_graphics] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "process_4", [l_game_layer_list, l_index, l_graphics, jr.JInt(0)])
}

fn c1_m3__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_list, l_index, l_graphics, l_border] = jargs
    let l_index = jr.as_i(l_index)
    let l_border = jr.as_d(l_border)
    jr.call(this, "process_6", [l_game_layer_list, l_index, l_graphics, l_border, jr.call(this, "SceneWindowWidth_0", []), jr.call(this, "SceneWindowHeight_0", [])])
}

fn c1_m4__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_list, l_index, l_graphics, l_border, l_scene_width, l_scene_height] = jargs
    let l_index = jr.as_i(l_index)
    let l_border = jr.as_d(l_border)
    let l_scene_width = jr.as_i(l_scene_width)
    let l_scene_height = jr.as_i(l_scene_height)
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
            case jr.truth(jr.gt(jr.to_d(jr.get_field(l_gd_object, "xP")), jr.add(jr.to_d(jr.add(l_scene_width, jr.call(l_gd_object, "Width_1", [l_graphics]))), l_border))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.gt(jr.to_d(jr.get_field(l_gd_object, "yP")), jr.add(jr.to_d(jr.add(l_scene_height, jr.call(l_gd_object, "Height_1", [l_graphics]))), l_border))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(jr.to_d(jr.add(jr.get_field(l_gd_object, "yP"), jr.call(l_gd_object, "Height_1", [l_graphics]))), jr.neg(l_border))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(jr.to_d(jr.add(jr.get_field(l_gd_object, "xP"), jr.call(l_gd_object, "Width_1", [l_graphics]))), jr.neg(l_border))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m5__scenewindowwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []))
}

fn c1_m6__scenewindowheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []))
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDBehavior", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "DestroyOutsideBehavior",
        "org.allbinary.game.layer.behavior.DestroyOutsideBehavior",
        "GDBehavior",
        [],
        False,
        [#("gdUtil", jr.JNull)],
        [],
        [
            jr.Method("process_3", ["BasicArrayList", "int", "Graphics"], False, c1_m2__process), 
            jr.Method("process_4", ["BasicArrayList", "int", "Graphics", "double"], False, c1_m3__process), 
            jr.Method("process_6", ["BasicArrayList", "int", "Graphics", "double", "int", "int"], False, c1_m4__process), 
            jr.Method("SceneWindowWidth_0", [], False, c1_m5__scenewindowwidth), 
            jr.Method("SceneWindowHeight_0", [], False, c1_m6__scenewindowheight), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

