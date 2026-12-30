// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDTypeFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "STRING", jr.JStr("String"))
    jr.set_field(this, "NUMBER", jr.JStr("Number"))
    jr.set_field(this, "BOOLEAN", jr.JStr("Boolean"))
    jr.set_field(this, "STRUCTURE", jr.JStr("Structure"))
    jr.set_field(this, "ARRAY", jr.JStr("Array"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDTypeFactory", "instance", jr.new("GDTypeFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDTypeFactory", "instance")
}

fn c1_m8__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(jr.get_field(this, "STRING"), "compareTo_1", [l_type]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "STRING"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "NUMBER"), "compareTo_1", [l_type]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "NUMBER"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "BOOLEAN"), "compareTo_1", [l_type]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "BOOLEAN"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "STRUCTURE"), "compareTo_1", [l_type]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "STRUCTURE"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "ARRAY"), "compareTo_1", [l_type]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "ARRAY"))
            Nil
        }
            False -> Nil
        }
        }
        }
        }
        }
            jr.ret(jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"))
        jr.JNull
    })
}

fn c1_m9__isprimitive(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "STRING"), l_type)) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get_field(this, "NUMBER"), l_type)) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get_field(this, "BOOLEAN"), l_type)) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        }
        }
            jr.ret(jr.JBool(False))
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
        "GDTypeFactory",
        "org.allbinary.gdevelop.json.GDTypeFactory",
        "Object",
        [],
        False,
        [#("STRING", jr.JNull), #("NUMBER", jr.JNull), #("BOOLEAN", jr.JNull), #("STRUCTURE", jr.JNull), #("ARRAY", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("get_1", ["String"], False, c1_m8__get), 
            jr.Method("isPrimitive_1", ["String"], False, c1_m9__isprimitive), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

