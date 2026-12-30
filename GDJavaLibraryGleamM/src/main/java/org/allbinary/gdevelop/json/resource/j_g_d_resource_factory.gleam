// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDResourceFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "KIND", jr.JStr("kind"))
    jr.set_field(this, "IMAGE", jr.JStr("image"))
    jr.set_field(this, "AUDIO", jr.JStr("audio"))
    jr.set_field(this, "ATLAS", jr.JStr("atlas"))
    jr.set_field(this, "SPINE", jr.JStr("spine"))
    jr.set_field(this, "MODEL_3D", jr.JStr("model3D"))
    jr.set_field(this, "FONT", jr.JStr("font"))
    jr.set_field(this, "VIDEO", jr.JStr("video"))
    jr.set_field(this, "JSON", jr.JStr("json"))
    jr.set_field(this, "BITMAP_FONT", jr.JStr("bitmapFont"))
    jr.set_field(this, "TILE_MAP", jr.JStr("tilemap"))
    jr.set_field(this, "TILE_SET", jr.JStr("tileset"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDResourceFactory", "instance", jr.new("GDResourceFactory", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDResourceFactory", "instance")
}

fn c1_m16__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_kind] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "ATLAS"), "equals_1", [l_kind])) {
            True -> {
            jr.ret(jr.get_field(this, "ATLAS"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "SPINE"), "equals_1", [l_kind])) {
            True -> {
            jr.ret(jr.get_field(this, "SPINE"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "MODEL_3D"), "equals_1", [l_kind])) {
            True -> {
            jr.ret(jr.get_field(this, "MODEL_3D"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.call(l_kind, "compareTo_1", [jr.get_field(this, "IMAGE")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "IMAGE"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_kind, "compareTo_1", [jr.get_field(this, "AUDIO")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "AUDIO"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_kind, "compareTo_1", [jr.get_field(this, "FONT")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "FONT"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_kind, "compareTo_1", [jr.get_field(this, "VIDEO")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "VIDEO"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_kind, "compareTo_1", [jr.get_field(this, "JSON")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "JSON"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_kind, "compareTo_1", [jr.get_field(this, "TILE_MAP")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "TILE_MAP"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_kind, "compareTo_1", [jr.get_field(this, "TILE_SET")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "TILE_SET"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_kind, "compareTo_1", [jr.get_field(this, "BITMAP_FONT")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "BITMAP_FONT"))
            Nil
        }
            False -> {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [l_kind, this, jr.get_field(l_common_strings, "CONSTRUCTOR")])
            jr.throw(jr.new("RuntimeException", [l_kind]))
            Nil
        }
        }
        }
        }
        }
        }
        }
        }
        }
        jr.JNull
    })
}

fn c1_m17__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.method(fn() {
            let l_kind = jr.call(this, "get_1", [jr.call(l_json_object, "getString_1", [jr.get_field(this, "KIND")])])
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_kind, jr.get_field(this, "ATLAS"))) { True -> jr.JBool(True) False -> jr.eq(l_kind, jr.get_field(this, "SPINE")) }) { True -> jr.JBool(True) False -> jr.eq(l_kind, jr.get_field(this, "MODEL_3D")) }) {
            True -> {
            jr.ret(jr.new("GDResource", [l_kind, l_json_object]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(l_kind, jr.get_field(this, "IMAGE"))) {
            True -> {
            jr.ret(jr.new("GDImageResource", [l_kind, l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(l_kind, jr.get_field(this, "AUDIO"))) {
            True -> {
            jr.ret(jr.new("GDAudioResource", [l_kind, l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(l_kind, jr.get_field(this, "FONT"))) {
            True -> {
            jr.ret(jr.new("GDFontResource", [l_kind, l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(l_kind, jr.get_field(this, "VIDEO"))) {
            True -> {
            jr.ret(jr.new("GDVideoResource", [l_kind, l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(l_kind, jr.get_field(this, "JSON"))) {
            True -> {
            jr.ret(jr.new("GDJsonResource", [l_kind, l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(l_kind, jr.get_field(this, "TILE_MAP"))) {
            True -> {
            jr.ret(jr.new("GDJsonResource", [l_kind, l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(l_kind, jr.get_field(this, "TILE_SET"))) {
            True -> {
            jr.ret(jr.new("GDJsonResource", [l_kind, l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(l_kind, jr.get_field(this, "BITMAP_FONT"))) {
            True -> {
            jr.ret(jr.new("GDBitmapFontResource", [l_kind, l_json_object]))
            Nil
        }
            False -> {
            jr.throw(jr.new("RuntimeException", [l_kind]))
            Nil
        }
        }
        }
        }
        }
        }
        }
        }
        }
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDResourceFactory",
        "org.allbinary.gdevelop.json.resource.GDResourceFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("KIND", jr.JNull), #("IMAGE", jr.JNull), #("AUDIO", jr.JNull), #("ATLAS", jr.JNull), #("SPINE", jr.JNull), #("MODEL_3D", jr.JNull), #("FONT", jr.JNull), #("VIDEO", jr.JNull), #("JSON", jr.JNull), #("BITMAP_FONT", jr.JNull), #("TILE_MAP", jr.JNull), #("TILE_SET", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("get_1", ["String"], False, c1_m16__get), 
            jr.Method("create_1", ["JSONObject"], False, c1_m17__create), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

