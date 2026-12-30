// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CallCountGDNodeStats

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "TOTAL_CALLS", jr.JStr("total calls: "))
    jr.set_field(this, "SIZE", jr.as_i(jr.JInt(16)))
    jr.set_field(this, "totalCalls", jr.new_array("J", 2, [jr.get_field(this, "SIZE"), jr.JInt(15000)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.get_field(this, "SIZE")) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(15000)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(jr.get_field(this, "totalCalls"), jr.get(l_index2)), jr.get(l_index), jr.JInt(0))
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m6__push(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_name] = jargs
    let l_index = jr.as_i(l_index)
    let l_name = jr.as_i(l_name)
        jr.incr(fn() { jr.aget(jr.aget(jr.get_field(this, "totalCalls"), l_index), l_name) }, fn(jv) { jr.aset(jr.aget(jr.get_field(this, "totalCalls"), l_index), l_name, jv) }, 1, True)
    jr.JNull
}

fn c1_m7__log(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string_builder] = jargs
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
        jr.call(l_string_builder, "delete_2", [jr.JInt(0), jr.call(l_string_builder, "length_0", [])])
        jr.call(l_string_builder, "append_1", [jr.get_field(this, "TOTAL_CALLS")])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get_field(this, "SIZE")) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            {
                let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(15000)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.gt(jr.aget(jr.aget(jr.get_field(this, "totalCalls"), jr.get(l_index)), jr.get(l_index2)), jr.JInt(20))) {
                    True -> {
                    jr.call(l_string_builder, "appendint_1", [jr.get(l_index)])
                    jr.call(l_string_builder, "append_1", [jr.get_field(l_common_seps, "COLON")])
                    jr.call(l_string_builder, "appendint_1", [jr.get(l_index2)])
                    jr.call(l_string_builder, "append_1", [jr.get_field(l_common_seps, "COLON")])
                    jr.call(l_string_builder, "appendlong_1", [jr.to_j(jr.aget(jr.aget(jr.get_field(this, "totalCalls"), jr.get(l_index)), jr.get(l_index2)))])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call(l_string_builder, "append_1", [jr.get_field(l_common_seps, "NEW_LINE")])
        case jr.truth(jr.gt(jr.call(l_string_builder, "length_0", []), jr.add(jr.call(jr.get_field(this, "TOTAL_CALLS"), "length_0", []), jr.JInt(1)))) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_builder, "toString_0", []), this, jr.get_field(l_common_strings, "PROCESS")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CallCountGDNodeStats",
        "org.allbinary.game.layout.CallCountGDNodeStats",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("TOTAL_CALLS", jr.JNull), #("SIZE", jr.JInt(0)), #("totalCalls", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c1_m5__reset), 
            jr.Method("push_2", ["int", "int"], False, c1_m6__push), 
            jr.Method("log_1", ["StringMaker"], False, c1_m7__log), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

