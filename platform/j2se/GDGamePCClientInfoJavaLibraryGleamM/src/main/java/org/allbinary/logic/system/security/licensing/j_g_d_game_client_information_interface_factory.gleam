// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameClientInformationInterfaceFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameClientInformationInterfaceFactory", "instance", jr.new("GDGameClientInformationInterfaceFactory", []))
    jr.JNull
}

fn c1_m2__getfactoryinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGameClientInformationInterfaceFactory", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGamePCClientInformation", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ClientInformationFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameClientInformationInterfaceFactory",
        "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory",
        "ClientInformationFactory",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getFactoryInstance_0", [], True, c1_m2__getfactoryinstance), 
            jr.Method("getInstance_0", [], False, c1_m3__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

