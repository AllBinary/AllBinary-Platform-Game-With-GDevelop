// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDEventFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDEventFactory", "instance", jr.new("GDEventFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDEventFactory", "instance")
}

fn c1_m3__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.method(fn() {
            let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
            let l_event_type_factory = jr.call_static("GDEventTypeFactory", "getInstance_0", [])
            let l_type = jr.cell(jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "TYPE")]))
            case jr.truth(jr.call(jr.JStr("BuiltinCommonInstructions::JsCode"), "equals_1", [jr.get(l_type)])) {
            True -> {
            jr.ret(jr.new("GDEvent", [jr.get(l_type), l_json_object]))
            Nil
        }
            False -> Nil
        }
            jr.set(l_type, jr.call(l_event_type_factory, "get_1", [jr.get(l_type)]))
            case jr.truth(jr.eq(jr.get(l_type), jr.get_field(l_event_type_factory, "COMMENT"))) {
            True -> {
            jr.ret(jr.new("GDCommentEvent", [jr.get(l_type), l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get(l_type), jr.get_field(l_event_type_factory, "FOR_EACH"))) {
            True -> {
            jr.ret(jr.new("GDForEachEvent", [jr.get(l_type), l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get(l_type), jr.get_field(l_event_type_factory, "FOR_EACH_CHILD"))) {
            True -> {
            jr.ret(jr.new("GDForEachChildVariableEvent", [jr.get(l_type), l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get(l_type), jr.get_field(l_event_type_factory, "GROUP"))) {
            True -> {
            jr.ret(jr.new("GDGroupEvent", [jr.get(l_type), l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get(l_type), jr.get_field(l_event_type_factory, "LINK"))) {
            True -> {
            jr.ret(jr.new("GDLinkEvent", [jr.get(l_type), l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get(l_type), jr.get_field(l_event_type_factory, "REPEAT"))) {
            True -> {
            jr.ret(jr.new("GDRepeatEvent", [jr.get(l_type), l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get(l_type), jr.get_field(l_event_type_factory, "STANDARD"))) {
            True -> {
            jr.ret(jr.new("GDStandardEvent", [jr.get(l_type), l_json_object]))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get(l_type), jr.get_field(l_event_type_factory, "WHILE"))) {
            True -> {
            jr.ret(jr.new("GDWhileEvent", [jr.get(l_type), l_json_object]))
            Nil
        }
            False -> Nil
        }
        }
        }
        }
        }
        }
        }
        }
            jr.ret(jr.get_static("GDEvent", "NULL_GDEVENT"))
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
        "GDEventFactory",
        "org.allbinary.gdevelop.json.event.builtin.GDEventFactory",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("create_1", ["JSONObject"], False, c1_m3__create), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

