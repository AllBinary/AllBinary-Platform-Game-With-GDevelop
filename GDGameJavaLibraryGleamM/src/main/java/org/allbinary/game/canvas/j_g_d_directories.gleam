// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDDirectories

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDDirectories", "service", jr.new("GDDirectories", []))
    jr.JNull
}

fn c1_m4__install(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_service] = jargs
        jr.set_static("GDDirectories", "service", l_service)
    jr.JNull
}

fn c1_m5__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDDirectories", "service")
}

fn c1_m6__desktoppath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_static("FileSystem", "DesktopPath_0", [])
}

fn c1_m7__documentspath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JStr("")
}

fn c1_m8__makedirectory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path] = jargs
    jr.JBool(False)
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDDirectories",
        "org.allbinary.game.canvas.GDDirectories",
        "Object",
        [],
        False,
        [],
        [#("OK", jr.JStr("ok")), #("ERROR", jr.JStr("error")), #("service", jr.JNull)],
        [
            jr.Method("install_1", ["GDDirectories"], True, c1_m4__install), 
            jr.Method("getInstance_0", [], True, c1_m5__getinstance), 
            jr.Method("desktopPath_0", [], False, c1_m6__desktoppath), 
            jr.Method("documentsPath_0", [], False, c1_m7__documentspath), 
            jr.Method("makeDirectory_1", ["String"], False, c1_m8__makedirectory), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

