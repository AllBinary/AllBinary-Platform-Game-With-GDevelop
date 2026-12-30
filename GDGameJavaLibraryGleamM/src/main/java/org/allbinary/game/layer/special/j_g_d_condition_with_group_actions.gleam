// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDConditionWithGroupActions

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "groupWithActionsList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "actionForGroupsList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS", jr.new("GDConditionWithGroupActions", []))
    jr.JNull
}

fn c1_m5__append(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string_builder] = jargs
        jr.call(l_string_builder, "append_1", [jr.JStr("GDConditionWithGroupActions: ")])
        let l_size = jr.as_i(jr.call(jr.get_field(this, "groupWithActionsList"), "size_0", []))
        jr.call(l_string_builder, "appendint_1", [l_size])
        jr.call(l_string_builder, "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "SPACE")])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_string_builder, "append_1", [jr.call(jr.call(jr.get_field(this, "groupWithActionsList"), "get_1", [jr.get(l_index)]), "toString_0", [])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDConditionWithGroupActions",
        "org.allbinary.game.layer.special.GDConditionWithGroupActions",
        "Object",
        [],
        False,
        [#("groupWithActionsList", jr.JNull), #("actionForGroupsList", jr.JNull)],
        [#("NULL_GD_CONDITION_WITH_GROUP_ACTIONS", jr.JNull)],
        [
            jr.Method("append_1", ["StringMaker"], False, c1_m5__append), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

