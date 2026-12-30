// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDEventTypeFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "COMMENT", jr.JStr("BuiltinCommonInstructions::Comment"))
    jr.set_field(this, "FOR_EACH", jr.JStr("BuiltinCommonInstructions::ForEach"))
    jr.set_field(this, "FOR_EACH_CHILD", jr.JStr("BuiltinCommonInstructions::ForEachChild"))
    jr.set_field(this, "GROUP", jr.JStr("BuiltinCommonInstructions::Group"))
    jr.set_field(this, "LINK", jr.JStr("BuiltinCommonInstructions::Link"))
    jr.set_field(this, "REPEAT", jr.JStr("BuiltinCommonInstructions::Repeat"))
    jr.set_field(this, "STANDARD", jr.JStr("BuiltinCommonInstructions::Standard"))
    jr.set_field(this, "WHILE", jr.JStr("BuiltinCommonInstructions::While"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDEventTypeFactory", "instance", jr.new("GDEventTypeFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDEventTypeFactory", "instance")
}

fn c1_m11__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "COMMENT")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "COMMENT"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "FOR_EACH")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "FOR_EACH"))
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.call(jr.get_field(this, "FOR_EACH_CHILD"), "equals_1", [l_type])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("BuiltinCommonInstructions::ForEachChildVariable"), "equals_1", [l_type]) }) {
            True -> {
            jr.ret(jr.get_field(this, "FOR_EACH_CHILD"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "GROUP")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "GROUP"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "LINK")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "LINK"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "REPEAT")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "REPEAT"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "STANDARD")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "STANDARD"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_type, "compareTo_1", [jr.get_field(this, "WHILE")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "WHILE"))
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
            jr.ret(jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"))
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
        "GDEventTypeFactory",
        "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory",
        "Object",
        [],
        False,
        [#("COMMENT", jr.JNull), #("FOR_EACH", jr.JNull), #("FOR_EACH_CHILD", jr.JNull), #("GROUP", jr.JNull), #("LINK", jr.JNull), #("REPEAT", jr.JNull), #("STANDARD", jr.JNull), #("WHILE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("get_1", ["String"], False, c1_m11__get), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

