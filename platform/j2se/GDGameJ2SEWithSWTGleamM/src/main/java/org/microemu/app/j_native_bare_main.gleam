// Generated Code Do Not Modify
// package org.microemu.app
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NativeBareMain

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__main(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_args] = jargs
        jr.call_static("BareMain", "main2_7", [l_args, jr.JStr("GDGameDesktopMIDlet"), jr.JStr("/gd_icon.ico"), jr.JInt(1280), jr.JInt(720), jr.JBool(False), jr.JBool(False)])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NativeBareMain",
        "org.microemu.app.NativeBareMain",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("main_1", ["StringArr"], True, c1_m1__main), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

