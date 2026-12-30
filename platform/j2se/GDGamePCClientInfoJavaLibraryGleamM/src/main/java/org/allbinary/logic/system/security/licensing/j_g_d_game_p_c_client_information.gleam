// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGamePCClientInformation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGamePCClientInformation", "instance", jr.new("GDGamePCClientInformation", []))
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("AbeClientInformation", this, [jr.concat(jr.call(jr.call_static("GDGameSoftwareInfo", "getInstance_0", []), "getName_0", []), jr.get_static("GDGamePCClientInformation", "PC_DESC")), jr.call(jr.call_static("GDGameSoftwareInfo", "getInstance_0", []), "getVersion_0", []), jr.concat(jr.concat(jr.concat(jr.call(jr.call_static("GDGameSoftwareInfo", "getInstance_0", []), "getName_0", []), jr.get_static("GDGamePCClientInformation", "PC_DESC")), jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "SPACE")), jr.call(jr.call_static("GDGameSoftwareInfo", "getInstance_0", []), "getVersion_0", [])), jr.call(jr.call_static("GDGameSoftwareInfo", "getInstance_0", []), "toShortString_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGamePCClientInformation",
        "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation",
        "AbeClientInformation",
        [],
        False,
        [],
        [#("instance", jr.JNull), #("PC_DESC", jr.JStr("PC"))],
        [
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

