// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDGlobalsGDObjectsFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGlobalsGDObjectsFactory", "instance", jr.new("GDGlobalsGDObjectsFactory", []))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGlobalsGDObjectsFactory", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGlobalsGDObjectsFactory", "instance")
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGlobalsGDObjectsFactory",
        "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("stringUtil", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit11)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDGlobalsGDObjectsFactory$Enemy

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_inherited(this, "GDGlobalsGDObjectsFactory$Enemy", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c2_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name, l_type] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, l_type])
            c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDGlobalsGDObjectsFactory$Enemy",
        "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory$Enemy",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c2_m4__reset), 
            jr.Method("jinit_4", ["int", "int", "String", "String"], False, c2_jinit3)],
        c2_jfields,
        c2_jclinit,
    )
}


