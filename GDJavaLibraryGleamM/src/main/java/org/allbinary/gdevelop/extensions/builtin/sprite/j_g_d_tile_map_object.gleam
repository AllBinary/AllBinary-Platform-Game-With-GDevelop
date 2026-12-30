// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDTileMapObject

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
        jr.super_init("GDObject", this, [l_type, l_json_object])
        c1_jfields(this)
        let l_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        let l_content_j_s_o_n_object = jr.call(l_json_object, "getJSONObject_1", [jr.get_field(l_project_strings, "CONTENT")])
        jr.set_field(this, "content", jr.new("GDContent", [l_content_j_s_o_n_object]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDTileMapObject",
        "org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject",
        "GDObject",
        [],
        False,
        [#("content", jr.JNull)],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

