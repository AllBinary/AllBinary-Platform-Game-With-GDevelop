// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameSoftwareInfo

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.set_static("GDGameSoftwareInfo", "SINGLETON", jr.new("SoftwareInformation", [jr.JStr("com.zat.invaders.GDGame"), jr.JStr("1.2.0"), jr.JStr("invaders")]))
    jr.JNull
}

fn c1_m3__settempclientinformation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_client_information] = jargs
        jr.set_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION", l_client_information)
    jr.JNull
}

fn c1_m5__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGameSoftwareInfo", "SINGLETON")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameSoftwareInfo",
        "org.allbinary.game.canvas.GDGameSoftwareInfo",
        "Object",
        [],
        False,
        [],
        [#("USES_RIGHT_MOUSE_BUTTON", jr.JBool(False)), #("TEMP_HACK_CLIENT_INFORMATION", jr.JNull), #("SINGLETON", jr.JNull)],
        [
            jr.Method("setTempClientInformation_1", ["ClientInformation"], True, c1_m3__settempclientinformation), 
            jr.Method("getInstance_0", [], True, c1_m5__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}


