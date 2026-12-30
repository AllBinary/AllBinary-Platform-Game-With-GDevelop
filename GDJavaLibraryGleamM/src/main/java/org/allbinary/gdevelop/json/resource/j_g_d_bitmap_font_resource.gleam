// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDBitmapFontResource

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_kind, l_json_object] = jargs
        jr.super_init("GDResource", this, [l_kind, l_json_object])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDBitmapFontResource",
        "org.allbinary.gdevelop.json.resource.GDBitmapFontResource",
        "GDResource",
        [],
        False,
        [],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

