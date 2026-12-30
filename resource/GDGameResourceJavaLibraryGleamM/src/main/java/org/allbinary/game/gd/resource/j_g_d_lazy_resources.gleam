// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDLazyResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.set_field(this, "imageResourceWidthArray", jr.array_of("I", [jr.JInt(32), jr.JInt(5), jr.JInt(512), jr.JInt(512), jr.JInt(512), jr.JInt(2048), jr.JInt(64), jr.JInt(2048), jr.JInt(48), jr.JInt(8), jr.JInt(16), jr.JInt(48), jr.JInt(48), jr.JInt(48)]))
    jr.set_field(this, "imageResourceHeightArray", jr.array_of("I", [jr.JInt(32), jr.JInt(8), jr.JInt(512), jr.JInt(512), jr.JInt(512), jr.JInt(1365), jr.JInt(64), jr.JInt(1583), jr.JInt(48), jr.JInt(8), jr.JInt(16), jr.JInt(48), jr.JInt(48), jr.JInt(48)]))
    jr.set_field(this, "requiredResourcesBeforeLoadingArray", jr.array_of("L", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDLazyResources", "instance", jr.new("GDLazyResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDLazyResources", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDLazyResources",
        "org.allbinary.game.gd.resource.GDLazyResources",
        "Object",
        [],
        False,
        [#("gdResources", jr.JNull), #("imageResourceWidthArray", jr.JNull), #("imageResourceHeightArray", jr.JNull), #("requiredResourcesBeforeLoadingArray", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}


