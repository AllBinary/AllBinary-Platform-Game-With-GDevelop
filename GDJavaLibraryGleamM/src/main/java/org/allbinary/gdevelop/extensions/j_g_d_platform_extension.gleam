// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPlatformExtension

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "NAMESPACE_SEP", jr.JStr("::"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDPlatformExtension", "instance", jr.new("GDPlatformExtension", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDPlatformExtension", "instance")
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("GDBehaviorMetadata", this, [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_static("GDProjectBehavior", "NULL_GDBEHAVIOR"), jr.get_static("GDProjectBehaviorsSharedData", "NULL_GDBEHAVIORSHAREDDATA")])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPlatformExtension",
        "org.allbinary.gdevelop.extensions.GDPlatformExtension",
        "GDBehaviorMetadata",
        [],
        False,
        [#("NAMESPACE_SEP", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

