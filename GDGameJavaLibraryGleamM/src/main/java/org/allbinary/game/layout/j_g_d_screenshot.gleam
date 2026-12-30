// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDScreenshot

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDScreenshot", "backend", jr.new("GDScreenshot", []))
    jr.JNull
}

fn c1_m2__install(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_service] = jargs
        jr.set_static("GDScreenshot", "backend", l_service)
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDScreenshot", "backend")
}

fn c1_m4__desktoppath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.new("File", [jr.call_static("System", "getProperty_1", [jr.JStr("user.home")]), jr.JStr("Desktop")]), "getPath_0", [])
}

fn c1_m5__save(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_filename] = jargs
        jr.throw(jr.new("UnsupportedOperationException", [jr.JStr("No screenshot backend installed")]))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDScreenshot",
        "org.allbinary.game.layout.GDScreenshot",
        "Object",
        [],
        False,
        [],
        [#("backend", jr.JNull)],
        [
            jr.Method("install_1", ["GDScreenshot"], True, c1_m2__install), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("desktopPath_0", [], False, c1_m4__desktoppath), 
            jr.Method("save_1", ["String"], False, c1_m5__save), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

