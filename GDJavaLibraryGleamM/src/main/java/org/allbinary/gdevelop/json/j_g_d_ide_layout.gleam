// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDIdeLayout

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "editorSettings", jr.new("GDEditorSettings", [jr.call(l_json_object, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "EDITOR_SETTINGS")])]))
        jr.set_field(this, "objectsGroups", jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "OBJECT_GROUPS")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDIdeLayout",
        "org.allbinary.gdevelop.json.GDIdeLayout",
        "Object",
        [],
        False,
        [#("editorSettings", jr.JNull), #("objectsGroups", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

